import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:bastion/generated/meshtastic/mesh.pb.dart' show ToRadio;
import 'package:bastion/services/meshtastic_ble_discovery.dart';
import 'package:bastion/services/meshtastic_websocket_transport.dart';
import 'package:flutter_test/flutter_test.dart';

/// A stand-in radio: a local web server that upgrades /api/v1/ws.
class _FakeRadio {
  late HttpServer server;
  final received = <List<int>>[];
  final paths = <String>[];
  WebSocket? socket;
  final _connected = Completer<void>();

  Future<void> start() async {
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((request) async {
      paths.add(request.uri.path);
      if (request.uri.path != MeshtasticWebSocketTransport.path) {
        request.response.statusCode = 404;
        await request.response.close();
        return;
      }
      final ws = await WebSocketTransformer.upgrade(request);
      socket = ws;
      if (!_connected.isCompleted) _connected.complete();
      ws.listen((m) {
        if (m is List<int>) received.add(m);
      });
    });
  }

  Future<void> get connected => _connected.future;
  int get port => server.port;
  Future<void> stop() => server.close(force: true);
}

Future<void> _until(bool Function() done) async {
  for (var i = 0; i < 200 && !done(); i++) {
    await Future<void>.delayed(const Duration(milliseconds: 10));
  }
}

void main() {
  group('WebSocket link', () {
    late _FakeRadio radio;

    setUp(() async {
      radio = _FakeRadio();
      await radio.start();
    });
    tearDown(() => radio.stop());

    test('sends and receives one protobuf per binary message', () async {
      final link = MeshtasticWebSocketTransport(host: '127.0.0.1', port: radio.port);
      expect(link.url.toString(), 'ws://127.0.0.1:${radio.port}/api/v1/ws');
      final got = <Uint8List>[];
      link.fromRadio.listen(got.add);

      await link.connect();
      await radio.connected;
      expect(link.isConnected, isTrue);
      expect(radio.paths, [MeshtasticWebSocketTransport.path]);

      await link.sendToRadio(Uint8List.fromList([1, 2, 3]));
      await _until(() => radio.received.isNotEmpty);
      expect(radio.received.single, [1, 2, 3], reason: 'no stream header added');

      radio.socket!.add(Uint8List.fromList([9, 8]));
      radio.socket!.add('text is ignored');
      await _until(() => got.isNotEmpty);
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(got.map((b) => b.toList()), [
        [9, 8],
      ]);

      await link.disconnect();
      expect(link.isConnected, isFalse);
    });

    test('reports a lost link and the close code', () async {
      final link = MeshtasticWebSocketTransport(host: '127.0.0.1', port: radio.port);
      var lost = 0;
      link.linkLost.listen((_) => lost++);
      await link.connect();
      await radio.connected;

      await radio.socket!.close(MeshtasticWebSocketTransport.replacedCode, 'replaced');
      await _until(() => lost > 0);
      expect(lost, 1);
      expect(link.isConnected, isFalse);
      expect(link.closeCode, MeshtasticWebSocketTransport.replacedCode);
    });

    test('a disconnect the app asked for is not a lost link', () async {
      final link = MeshtasticWebSocketTransport(host: '127.0.0.1', port: radio.port);
      var lost = 0;
      link.linkLost.listen((_) => lost++);
      await link.connect();
      await radio.connected;
      await link.disconnect();
      await Future<void>.delayed(const Duration(milliseconds: 100));
      expect(lost, 0);
    });

    test('sends a heartbeat so the radio keeps the link', () async {
      final link = MeshtasticWebSocketTransport(
        host: '127.0.0.1',
        port: radio.port,
        heartbeatEvery: const Duration(milliseconds: 30),
      );
      await link.connect();
      await radio.connected;
      await _until(() => radio.received.isNotEmpty);
      expect(ToRadio.fromBuffer(radio.received.first).hasHeartbeat(), isTrue);
      await link.disconnect();
    });

    test('a refused connection is an error, not a hang', () async {
      final port = radio.port;
      await radio.stop();
      final link = MeshtasticWebSocketTransport(host: '127.0.0.1', port: port);
      await expectLater(link.connect(), throwsStateError);
      expect(link.isConnected, isFalse);
      await expectLater(link.sendToRadio(Uint8List(1)), throwsStateError);
    });
  });

  group('WebSocket radio address', () {
    test('ws and wss ids carry host and port', () {
      final plain = MeshtasticBleDevice.webSocket('192.168.1.42');
      expect(plain.id, 'ws:192.168.1.42:80');
      expect(plain.isNetwork, isTrue);
      expect(plain.isWebSocket, isTrue);
      expect(plain.isSecureWebSocket, isFalse);
      expect(plain.networkAddress, (host: '192.168.1.42', port: 80));

      final secure = MeshtasticBleDevice.webSocket('radio.local', port: 443, secure: true);
      expect(secure.id, 'wss:radio.local:443');
      expect(secure.isSecureWebSocket, isTrue);
      expect(secure.networkAddress, (host: 'radio.local', port: 443));
    });

    test('TCP radios are unchanged', () {
      final tcp = MeshtasticBleDevice.network('10.0.0.5');
      expect(tcp.isNetwork, isTrue);
      expect(tcp.isWebSocket, isFalse);
      expect(tcp.networkAddress, (host: '10.0.0.5', port: 4403));
    });
  });
}
