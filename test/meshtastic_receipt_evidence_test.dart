import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:bastion/generated/meshtastic/mesh.pb.dart' as pb;
import 'package:bastion/generated/meshtastic/portnums.pbenum.dart';
import 'package:bastion/services/bastion_send_failure.dart';
import 'package:bastion/services/meshtastic_connection_controller.dart';
import 'package:bastion/services/meshtastic_messaging_service.dart';
import 'package:bastion/services/meshtastic_radio_session.dart';
import 'package:bastion/services/meshtastic_radio_transport.dart';
import 'package:bastion/services/meshtastic_text_codec.dart';
import 'package:flutter_test/flutter_test.dart';

pb.MeshPacket _ack(int from, int requestId,
        {pb.MeshPacket_AckProofStatus? proof, int error = 0}) =>
    pb.MeshPacket(
      from: from,
      to: 0x1,
      id: 5,
      decoded: pb.Data(
        portnum: PortNum.ROUTING_APP,
        requestId: requestId,
        payload: pb.Routing(errorReason: pb.Routing_Error.valueOf(error)).writeToBuffer(),
      ),
    )..ackProofStatus = proof ?? pb.MeshPacket_AckProofStatus.ACK_PROOF_ABSENT;

class _Transport implements MeshtasticRadioTransport {
  final controller = StreamController<Uint8List>.broadcast();
  @override
  Stream<Uint8List> get fromRadio => controller.stream;
  @override
  bool get isConnected => true;
  @override
  Future<void> connect() async {}
  @override
  Future<void> disconnect() async {}
  List<Uint8List>? sent;
  @override
  Future<void> sendToRadio(Uint8List envelope) async => sent?.add(envelope);
}

void main() {
  group('codec', () {
    test('reads each firmware verdict on a receipt', () {
      for (final (status, expected) in [
        (pb.MeshPacket_AckProofStatus.ACK_PROOF_VALID, BastionAckProof.proven),
        (pb.MeshPacket_AckProofStatus.ACK_PROOF_INVALID, BastionAckProof.forged),
        (pb.MeshPacket_AckProofStatus.ACK_PROOF_NO_KEY, BastionAckProof.noKey),
        (pb.MeshPacket_AckProofStatus.ACK_PROOF_ABSENT, BastionAckProof.unproven),
      ]) {
        final ack = MeshtasticTextCodec.decodeRoutingAck(
            _ack(0x55, 42, proof: status).writeToBuffer())!;
        expect(ack.proof, expected, reason: '$status');
      }
    });

    test('older firmware without the field reads as not proven', () {
      final bytes = _ack(0x55, 42).writeToBuffer();
      expect(MeshtasticTextCodec.decodeRoutingAck(bytes)!.proof, BastionAckProof.unproven);
    });

    test('a value from newer firmware reads as not proven', () {
      // Field 23 = 9, a value this build doesn't know.
      final bytes = Uint8List.fromList([..._ack(0x55, 42).writeToBuffer(), 0xb8, 0x01, 0x09]);
      expect(MeshtasticTextCodec.decodeRoutingAck(bytes)!.proof, BastionAckProof.unproven);
    });

    test('reads signed and PKI flags on a text message', () {
      final p = pb.MeshPacket(
        from: 0x55,
        to: 0x1,
        id: 9,
        pkiEncrypted: true,
        xeddsaSigned: true,
        decoded: pb.Data(portnum: PortNum.TEXT_MESSAGE_APP, payload: utf8.encode('hi')),
      );
      final m = MeshtasticTextCodec.decodeMeshPacket(p.writeToBuffer())!;
      expect(m.pkiEncrypted, isTrue);
      expect(m.signed, isTrue);
      final plain = MeshtasticTextCodec.decodeMeshPacket((p
            ..pkiEncrypted = false
            ..xeddsaSigned = false)
          .writeToBuffer())!;
      expect(plain.pkiEncrypted, isFalse);
      expect(plain.signed, isFalse);
    });
  });

  group('messaging', () {
    late _Transport transport;
    late MeshtasticConnectionController connection;
    late MeshtasticRadioSession session;
    late MeshtasticMessagingService messaging;

    setUp(() async {
      transport = _Transport();
      connection = MeshtasticConnectionController();
      session = MeshtasticRadioSession(transport: transport, connection: connection);
      await session.connect(deviceName: 'Field Radio');
      connection.markReady();
      messaging = MeshtasticMessagingService(
        session: session,
        connection: connection,
        packetIdFactory: () => 42,
      )..localNodeNum = 0x1;
      await messaging.start();
    });

    Future<void> receive(pb.MeshPacket p) async {
      transport.controller.add(pb.FromRadio(packet: p).writeToBuffer());
      await Future<void>.delayed(Duration.zero);
    }

    test('a proven receipt is delivered and proven', () async {
      await messaging.sendText(text: 'hi', destination: 0x55);
      await receive(_ack(0x55, 42, proof: pb.MeshPacket_AckProofStatus.ACK_PROOF_VALID));
      final m = messaging.messages.single;
      expect(m.deliveryState, BastionDeliveryState.delivered);
      expect(m.ackProof, BastionAckProof.proven);
    });

    test('a forged receipt is not a delivery; a real one still counts', () async {
      await messaging.sendText(text: 'hi', destination: 0x55);
      await receive(_ack(0x55, 42, proof: pb.MeshPacket_AckProofStatus.ACK_PROOF_INVALID));
      expect(messaging.messages.single.deliveryState, BastionDeliveryState.sent);
      expect(messaging.messages.single.ackProof, BastionAckProof.forged);
      await receive(_ack(0x55, 42, proof: pb.MeshPacket_AckProofStatus.ACK_PROOF_VALID));
      expect(messaging.messages.single.deliveryState, BastionDeliveryState.delivered);
      expect(messaging.messages.single.ackProof, BastionAckProof.proven);
    });

    test('an unproven receipt is delivered but says so', () async {
      await messaging.sendText(text: 'hi', destination: 0x55);
      await receive(_ack(0x55, 42));
      expect(messaging.messages.single.deliveryState, BastionDeliveryState.delivered);
      expect(messaging.messages.single.ackProof, BastionAckProof.unproven);
    });

    test('a receipt from the wrong node is ignored', () async {
      await messaging.sendText(text: 'hi', destination: 0x55);
      await receive(_ack(0x66, 42, proof: pb.MeshPacket_AckProofStatus.ACK_PROOF_VALID));
      expect(messaging.messages.single.deliveryState, BastionDeliveryState.sent);
      expect(messaging.messages.single.ackProof, isNull);
    });

    test('a failure from our own radio fails the message and keeps why', () async {
      await messaging.sendText(text: 'hi', destination: 0x55);
      // 0x1 is our radio; 39 = PKI_SEND_FAIL_PUBLIC_KEY.
      await receive(_ack(0x1, 42, error: 39));
      final m = messaging.messages.single;
      expect(m.deliveryState, BastionDeliveryState.failed);
      expect(m.failureCode, 39);
      expect(BastionSendFailure.fromCode(m.failureCode!), BastionSendFailure.noKey);
    });

    test('our own radio hearing it repeated is heard by the mesh, not a delivery', () async {
      await messaging.sendText(text: 'hi', destination: 0x55);
      await receive(_ack(0x1, 42));
      final m = messaging.messages.single;
      expect(m.deliveryState, BastionDeliveryState.sent);
      expect(m.heardByMesh, isTrue);
      expect(m.failureCode, isNull);
      await receive(_ack(0x55, 42, proof: pb.MeshPacket_AckProofStatus.ACK_PROOF_VALID));
      expect(messaging.messages.single.deliveryState, BastionDeliveryState.delivered);
    });

    test('a channel message is heard by the mesh when a radio repeats it', () async {
      await messaging.sendText(text: 'hi', destination: MeshtasticTextCodec.broadcastNode);
      await receive(_ack(0x1, 42));
      final m = messaging.messages.single;
      expect(m.deliveryState, BastionDeliveryState.sent);
      expect(m.heardByMesh, isTrue);
    });

    test('a channel message nobody repeated fails with why', () async {
      await messaging.sendText(text: 'hi', destination: MeshtasticTextCodec.broadcastNode);
      await receive(_ack(0x1, 42, error: 5)); // MAX_RETRANSMIT
      final m = messaging.messages.single;
      expect(m.deliveryState, BastionDeliveryState.failed);
      expect(BastionSendFailure.fromCode(m.failureCode!), BastionSendFailure.noReply);
    });

    test('another node cannot mark a channel message heard or failed', () async {
      await messaging.sendText(text: 'hi', destination: MeshtasticTextCodec.broadcastNode);
      await receive(_ack(0x66, 42));
      await receive(_ack(0x66, 42, error: 5));
      final m = messaging.messages.single;
      expect(m.deliveryState, BastionDeliveryState.sent);
      expect(m.heardByMesh, isFalse);
    });

    test('heard by the mesh survives saving; older saves read as not heard', () async {
      await messaging.sendText(text: 'hi', destination: 0x55);
      await receive(_ack(0x1, 42));
      final json = messaging.messages.single.toJson();
      expect(BastionChatMessage.fromJson(json).heardByMesh, isTrue);
      expect(BastionChatMessage.fromJson({...json}..remove('heard')).heardByMesh, isFalse);
    });

    group('missing key', () {
      late List<int> asked;
      late List<Uint8List> sent;
      var nextId = 42;

      setUp(() {
        asked = [];
        sent = [];
        nextId = 42;
        transport.sent = sent;
        messaging = MeshtasticMessagingService(
          session: session,
          connection: connection,
          packetIdFactory: () => nextId++,
        )
          ..localNodeNum = 0x1
          ..keyRetryDelay = const Duration(milliseconds: 20)
          ..requestKey = (node) async => asked.add(node);
        return messaging.start();
      });

      test('asks for their key, then sends once more in the same place', () async {
        await messaging.sendText(text: 'hi', destination: 0x55);
        sent.clear();
        await receive(_ack(0x1, 42, error: 39));
        expect(asked, [0x55]);
        expect(messaging.isFetchingKey(42), isTrue);
        expect(messaging.messages.single.deliveryState, BastionDeliveryState.failed);
        await Future<void>.delayed(const Duration(milliseconds: 60));
        final m = messaging.messages.single;
        expect(m.packetId, 43);
        expect(m.deliveryState, BastionDeliveryState.sent);
        expect(m.failureCode, isNull);
        expect(messaging.isFetchingKey(42), isFalse);
        expect(sent, hasLength(1));
      });

      test('the retry is never retried', () async {
        await messaging.sendText(text: 'hi', destination: 0x55);
        await receive(_ack(0x1, 42, error: 39));
        await Future<void>.delayed(const Duration(milliseconds: 60));
        await receive(_ack(0x1, 43, error: 39));
        await Future<void>.delayed(const Duration(milliseconds: 60));
        expect(asked, [0x55]);
        expect(messaging.messages.single.packetId, 43);
        expect(messaging.messages.single.deliveryState, BastionDeliveryState.failed);
      });

      test('other failures and a recipient reply do not trigger it', () async {
        await messaging.sendText(text: 'hi', destination: 0x55);
        await receive(_ack(0x1, 42, error: 5));
        await receive(_ack(0x55, 42, error: 39));
        await Future<void>.delayed(const Duration(milliseconds: 60));
        expect(asked, isEmpty);
        expect(messaging.messages.single.packetId, 42);
      });

      test('a receipt that arrives while waiting cancels the resend', () async {
        await messaging.sendText(text: 'hi', destination: 0x55);
        await receive(_ack(0x1, 42, error: 39));
        await receive(_ack(0x55, 42, proof: pb.MeshPacket_AckProofStatus.ACK_PROOF_VALID));
        await Future<void>.delayed(const Duration(milliseconds: 60));
        expect(messaging.messages.single.packetId, 42);
        expect(messaging.messages.single.deliveryState, BastionDeliveryState.delivered);
      });
    });

    group('radio disconnects', () {
      test('a direct message still waiting is not confirmed, with why', () async {
        await messaging.sendText(text: 'hi', destination: 0x55);
        await messaging.sendText(text: 'all', destination: MeshtasticTextCodec.broadcastNode);
        connection.disconnect();
        final dm = messaging.messages.first;
        expect(dm.deliveryState, BastionDeliveryState.failed);
        expect(BastionSendFailure.fromCode(dm.failureCode!), BastionSendFailure.disconnected);
        expect(messaging.messages.last.deliveryState, BastionDeliveryState.sent,
            reason: 'a channel message has no receipt to wait for');
      });

      test('a delivered message is left alone', () async {
        await messaging.sendText(text: 'hi', destination: 0x55);
        await receive(_ack(0x55, 42));
        messaging.markUnconfirmed();
        expect(messaging.messages.single.deliveryState, BastionDeliveryState.delivered);
      });

      test('a receipt that turns up later still counts', () async {
        await messaging.sendText(text: 'hi', destination: 0x55);
        messaging.markUnconfirmed();
        await receive(_ack(0x55, 42, proof: pb.MeshPacket_AckProofStatus.ACK_PROOF_VALID));
        expect(messaging.messages.single.deliveryState, BastionDeliveryState.delivered);
        expect(messaging.messages.single.failureCode, isNull);
      });
    });

    test('a failure from the recipient keeps its reason', () async {
      await messaging.sendText(text: 'hi', destination: 0x55);
      await receive(_ack(0x55, 42, error: 35)); // PKI_UNKNOWN_PUBKEY
      expect(messaging.messages.single.deliveryState, BastionDeliveryState.failed);
      expect(BastionSendFailure.fromCode(messaging.messages.single.failureCode!),
          BastionSendFailure.theyLackYourKey);
    });

    test('a failure from a third node is ignored', () async {
      await messaging.sendText(text: 'hi', destination: 0x55);
      await receive(_ack(0x66, 42, error: 5));
      expect(messaging.messages.single.deliveryState, BastionDeliveryState.sent);
    });

    test('a real receipt after a give-up still counts and clears the reason', () async {
      await messaging.sendText(text: 'hi', destination: 0x55);
      await receive(_ack(0x1, 42, error: 5)); // MAX_RETRANSMIT
      expect(messaging.messages.single.deliveryState, BastionDeliveryState.failed);
      await receive(_ack(0x55, 42, proof: pb.MeshPacket_AckProofStatus.ACK_PROOF_VALID));
      expect(messaging.messages.single.deliveryState, BastionDeliveryState.delivered);
      expect(messaging.messages.single.failureCode, isNull);
    });

    test('a forged receipt does not undo a failure', () async {
      await messaging.sendText(text: 'hi', destination: 0x55);
      await receive(_ack(0x1, 42, error: 5));
      await receive(_ack(0x55, 42, proof: pb.MeshPacket_AckProofStatus.ACK_PROOF_INVALID));
      expect(messaging.messages.single.deliveryState, BastionDeliveryState.failed);
    });

    test('the failure reason survives saving', () async {
      await messaging.sendText(text: 'hi', destination: 0x55);
      await receive(_ack(0x1, 42, error: 9));
      final restored = BastionChatMessage.fromJson(messaging.messages.single.toJson());
      expect(restored.failureCode, 9);
      expect(BastionChatMessage.fromJson({...restored.toJson()}..remove('failure')).failureCode, isNull);
    });

    test('a broadcast never gets a recipient receipt', () async {
      await messaging.sendText(text: 'all', destination: MeshtasticTextCodec.broadcastNode);
      await receive(_ack(0x55, 42, proof: pb.MeshPacket_AckProofStatus.ACK_PROOF_VALID));
      expect(messaging.messages.single.deliveryState, BastionDeliveryState.sent);
      expect(messaging.messages.single.ackProof, isNull);
    });

    test('verdicts and flags survive saving', () async {
      await messaging.sendText(text: 'hi', destination: 0x55);
      await receive(_ack(0x55, 42, proof: pb.MeshPacket_AckProofStatus.ACK_PROOF_NO_KEY));
      await receive(pb.MeshPacket(
        from: 0x55, to: 0x1, id: 77, xeddsaSigned: true, pkiEncrypted: true,
        decoded: pb.Data(portnum: PortNum.TEXT_MESSAGE_APP, payload: utf8.encode('yo')),
      ));
      final restored = [
        for (final m in messaging.messages) BastionChatMessage.fromJson(m.toJson()),
      ];
      expect(restored.first.ackProof, BastionAckProof.noKey);
      expect(restored.last.signed, isTrue);
      expect(restored.last.pkiEncrypted, isTrue);
      final future = {...restored.first.toJson(), 'ackProof': 'somethingNew'};
      expect(BastionChatMessage.fromJson(future).ackProof, BastionAckProof.unproven);
    });
  });
}
