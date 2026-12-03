import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import '../generated/meshtastic/mesh.pb.dart' show Heartbeat, ToRadio;
import 'meshtastic_radio_transport.dart';

/// Meshtastic PhoneAPI over a WebSocket at `/api/v1/ws`, served by the web
/// server of ESP32 radios and Linux nodes on firmware 2.8.3 or newer.
///
/// Each binary message carries exactly one protobuf: a ToRadio from the
/// app, a FromRadio from the radio. There is no stream header, and the
/// radio pushes FromRadio as it is queued, so nothing is polled. Text
/// messages are ignored.
///
/// The radio closes a link that has sent nothing for 15 minutes, so a
/// heartbeat goes out every [heartbeatEvery]. It serves one app at a time
/// and closes the older link (code 4001) when another app connects.
class MeshtasticWebSocketTransport implements MeshtasticLinkTransport {
  MeshtasticWebSocketTransport({
    required this.host,
    this.port = defaultPort,
    this.secure = false,
    this.heartbeatEvery = const Duration(minutes: 5),
    Future<WebSocket> Function(Uri url)? connector,
  }) : _connector = connector ?? _defaultConnector;

  static const defaultPort = 80;
  static const path = '/api/v1/ws';

  /// Close code the radio uses when another app took the link.
  static const replacedCode = 4001;

  final String host;
  final int port;

  /// wss:// instead of ws://. Radios use a self-signed certificate, which
  /// the phone does not trust, so plain ws:// is the default.
  final bool secure;
  final Duration heartbeatEvery;
  final Future<WebSocket> Function(Uri url) _connector;

  static Future<WebSocket> _defaultConnector(Uri url) =>
      WebSocket.connect(url.toString()).timeout(const Duration(seconds: 10));

  final StreamController<Uint8List> _incoming = StreamController<Uint8List>.broadcast();
  final StreamController<void> _linkLost = StreamController<void>.broadcast();
  WebSocket? _socket;
  StreamSubscription<dynamic>? _subscription;
  Timer? _heartbeat;
  bool _closing = false;

  /// Why the radio closed the link, when it said; null otherwise.
  int? get closeCode => _closeCode;
  int? _closeCode;

  Uri get url => Uri(scheme: secure ? 'wss' : 'ws', host: host, port: port, path: path);

  @override
  Stream<Uint8List> get fromRadio => _incoming.stream;

  @override
  Stream<void> get linkLost => _linkLost.stream;

  @override
  bool get isConnected => _socket != null;

  @override
  Future<void> connect() async {
    if (_socket != null) return;
    _closing = false;
    _closeCode = null;
    final WebSocket socket;
    try {
      socket = await _connector(url);
    } catch (error) {
      throw StateError('Could not open a WebSocket to $url: $error');
    }
    _socket = socket;
    _subscription = socket.listen(
      (message) {
        if (message is List<int>) _incoming.add(Uint8List.fromList(message));
      },
      onError: (Object _) => _dropped(),
      onDone: () {
        _closeCode = socket.closeCode;
        _dropped();
      },
      cancelOnError: true,
    );
    _heartbeat = Timer.periodic(heartbeatEvery, (_) {
      try {
        _socket?.add(ToRadio(heartbeat: Heartbeat()).writeToBuffer());
      } catch (_) {
        _dropped();
      }
    });
  }

  void _dropped() {
    final wasOpen = _socket != null;
    _socket = null;
    _heartbeat?.cancel();
    _heartbeat = null;
    unawaited(_subscription?.cancel());
    _subscription = null;
    if (wasOpen && !_closing) _linkLost.add(null);
  }

  @override
  Future<void> sendToRadio(Uint8List envelope) async {
    final socket = _socket;
    if (socket == null) throw StateError('WebSocket link to $host is not open.');
    socket.add(envelope);
  }

  @override
  Future<void> disconnect() async {
    _closing = true;
    final socket = _socket;
    _socket = null;
    _heartbeat?.cancel();
    _heartbeat = null;
    await _subscription?.cancel();
    _subscription = null;
    if (socket != null) {
      try {
        await socket.close(WebSocketStatus.normalClosure).timeout(const Duration(seconds: 3));
      } catch (_) {}
    }
  }
}
