import 'package:bastion/generated/meshtastic/mesh.pb.dart';
import 'package:bastion/services/bastion_network_stats.dart';
import 'package:flutter_test/flutter_test.dart';

const _local = 0x11111111;

MeshPacket _packet(int from, {double snr = 0, int hopStart = 0, int hopLimit = 0, bool viaMqtt = false}) =>
    MeshPacket(from: from, rxSnr: snr, hopStart: hopStart, hopLimit: hopLimit, viaMqtt: viaMqtt);

void main() {
  late List<Map<String, Object?>> sent;
  late bool on;
  late bool online;
  late DateTime now;
  late BastionNetworkStats stats;

  void hear(MeshPacket packet) => stats.onPacket(packet, local: _local);

  setUp(() {
    sent = [];
    on = true;
    online = true;
    now = DateTime.utc(2026, 11, 28, 12);
    stats = BastionNetworkStats(
      enabled: () => on,
      post: (body) async {
        if (online) sent.add(body);
        return online;
      },
      clock: () => now,
    );
  });

  tearDown(() => stats.dispose());

  test('a node hash is 8 hex characters of SHA-256 over the node ID', () {
    // printf '!a1b2c3d4' | shasum -a 256
    expect(networkNodeHash(0xa1b2c3d4), 'c3f7b35d');
    expect(networkNodeHash(0xa1b2c3d4), isNot(networkNodeHash(0xa1b2c3d5)));
  });

  test('sends nothing while switched off', () async {
    on = false;
    hear(_packet(0xa1));
    await stats.flush();
    expect(sent, isEmpty);
  });

  test('sends one summary of what was heard', () async {
    hear(_packet(0xa1, snr: 4, hopStart: 3, hopLimit: 1));
    hear(_packet(0xa2, snr: 11.5, hopStart: 7, hopLimit: 2));
    hear(_packet(0xa1, snr: -3));
    await stats.flush();
    expect(sent, [
      {
        'network': 'meshtastic',
        'packets': 3,
        'bestSnrDb': 11.5,
        'maxHops': 5,
        'nodes': [networkNodeHash(0xa1), networkNodeHash(0xa2)],
      },
    ]);
  });

  test("leaves out this radio's own packets, MQTT packets and unknown senders", () async {
    hear(_packet(_local, snr: 5));
    hear(_packet(0xa1, snr: 5, viaMqtt: true));
    hear(_packet(0, snr: 5));
    await stats.flush();
    expect(sent, isEmpty);
  });

  test('leaves out signal and hops the packet does not carry', () async {
    hear(_packet(0xa1, hopStart: 0, hopLimit: 3));
    await stats.flush();
    expect(sent.single.containsKey('bestSnrDb'), isFalse);
    expect(sent.single.containsKey('maxHops'), isFalse);
  });

  test('reports a node once, then again after the resend time', () async {
    hear(_packet(0xa1));
    await stats.flush();
    hear(_packet(0xa1));
    await stats.flush();
    expect(sent[1]['nodes'], isEmpty);

    now = now.add(BastionNetworkStats.nodeResend);
    hear(_packet(0xa1));
    await stats.flush();
    expect(sent[2]['nodes'], [networkNodeHash(0xa1)]);
  });

  test('keeps nodes for the next summary when a send fails', () async {
    online = false;
    hear(_packet(0xa1));
    await stats.flush();
    expect(sent, isEmpty);

    online = true;
    hear(_packet(0xa1));
    await stats.flush();
    expect(sent.single['packets'], 1);
    expect(sent.single['nodes'], [networkNodeHash(0xa1)]);
  });

  test('switching off drops what was waiting', () async {
    hear(_packet(0xa1));
    on = false;
    hear(_packet(0xa2));
    on = true;
    hear(_packet(0xa3));
    await stats.flush();
    expect(sent.single['packets'], 1);
    expect(sent.single['nodes'], [networkNodeHash(0xa3)]);
  });

  test('caps the nodes in one summary and carries the rest over', () async {
    for (var i = 1; i <= networkStatsMaxNodes + 5; i++) {
      hear(_packet(0xb000 + i));
    }
    await stats.flush();
    expect(sent[0]['nodes'], hasLength(networkStatsMaxNodes));
    hear(_packet(0xb001));
    await stats.flush();
    expect(sent[1]['nodes'], hasLength(5));
  });

  test('sends by itself after the interval', () async {
    final timed = BastionNetworkStats(
      enabled: () => true,
      post: (body) async {
        sent.add(body);
        return true;
      },
      interval: const Duration(milliseconds: 20),
    );
    addTearDown(timed.dispose);
    timed.onPacket(_packet(0xa1), local: _local);
    await Future<void>.delayed(const Duration(milliseconds: 80));
    expect(sent, hasLength(1));
  });
}
