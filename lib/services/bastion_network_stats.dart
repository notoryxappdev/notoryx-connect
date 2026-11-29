import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:cryptography/dart.dart';
import 'package:flutter/foundation.dart';

import '../generated/meshtastic/mesh.pb.dart' show MeshPacket;
import 'bastion_preferences.dart';
import 'bastion_sentinel.dart' show sentinelNetwork, sentinelNodeId;

/// Where opt-in network summaries go.
const networkStatsUrl = 'https://sentinel.meshmayhem.org/_api/public/telemetry';

/// Limits the server enforces on one summary.
const networkStatsMaxPackets = 5000;
const networkStatsMaxNodes = 200;

/// The short scrambled ID a node is counted under: the first 8 hex
/// characters of SHA-256 over its node ID, e.g. `!a1b2c3d4`.
String networkNodeHash(int nodeNum) {
  final digest = const DartSha256().hashSync(utf8.encode(sentinelNodeId(nodeNum)));
  return digest.bytes.take(4).map((b) => b.toRadixString(16).padLeft(2, '0')).join();
}

/// Sends one summary. True when the server took it.
typedef NetworkStatsPost = Future<bool> Function(Map<String, Object?> body);

Future<bool> _ioPost(Map<String, Object?> body) async {
  final client = HttpClient()..connectionTimeout = const Duration(seconds: 10);
  try {
    final req = await client.postUrl(Uri.parse(networkStatsUrl));
    req.headers.contentType = ContentType.json;
    req.add(utf8.encode(jsonEncode(body)));
    final res = await req.close().timeout(const Duration(seconds: 10));
    await res.drain<void>();
    return res.statusCode == 204;
  } catch (_) {
    return false;
  } finally {
    client.close(force: true);
  }
}

/// Opt-in: while switched on, adds up what the radio hears and sends a small
/// summary every [interval] for the live network numbers on the site. Sends
/// counts, best signal, most hops and short node hashes; never message
/// text, names or locations. Nothing is kept or sent while it is off.
class BastionNetworkStats {
  BastionNetworkStats({
    bool Function()? enabled,
    NetworkStatsPost? post,
    DateTime Function()? clock,
    this.interval = const Duration(minutes: 5),
  })  : _enabled = enabled ?? (() => BastionPreferences.instance.shareNetworkStats),
        _post = post ?? _ioPost,
        _now = clock ?? DateTime.now;

  static final instance = BastionNetworkStats();

  /// A node already reported is left out until this long has passed, so a
  /// busy mesh doesn't resend every node in every summary.
  static const nodeResend = Duration(hours: 6);

  /// Most unsent node hashes kept while there is no internet.
  static const maxPendingNodes = 2000;

  final Duration interval;
  final bool Function() _enabled;
  final NetworkStatsPost _post;
  final DateTime Function() _now;

  int _packets = 0;
  double? _bestSnr;
  int? _maxHops;
  final Set<String> _pendingNodes = {};
  final Map<String, DateTime> _sentAt = {};
  Timer? _timer;

  /// Counts one packet from the radio. [local] is the connected radio's own
  /// node number. Packets that came in over MQTT weren't heard on air.
  void onPacket(MeshPacket packet, {required int local}) {
    if (!_enabled()) {
      _clear();
      return;
    }
    if (packet.from == 0 || packet.from == local || packet.viaMqtt) return;
    _packets++;
    final snr = packet.rxSnr;
    if (snr != 0 && snr.isFinite && (_bestSnr == null || snr > _bestSnr!)) _bestSnr = snr;
    if (packet.hopStart > 0 && packet.hopStart >= packet.hopLimit) {
      final hops = packet.hopStart - packet.hopLimit;
      if (_maxHops == null || hops > _maxHops!) _maxHops = hops;
    }
    if (_pendingNodes.length < maxPendingNodes) {
      final hash = networkNodeHash(packet.from);
      final sent = _sentAt[hash];
      if (sent == null || _now().difference(sent) >= nodeResend) _pendingNodes.add(hash);
    }
    _timer ??= Timer(interval, flush);
  }

  /// Sends what has been heard since the last summary, if anything.
  Future<void> flush() async {
    _timer?.cancel();
    _timer = null;
    if (!_enabled()) {
      _clear();
      return;
    }
    if (_packets == 0) return;
    final nodes = _pendingNodes.take(networkStatsMaxNodes).toList();
    _pendingNodes.removeAll(nodes);
    final body = <String, Object?>{
      'network': sentinelNetwork,
      'packets': _packets.clamp(1, networkStatsMaxPackets),
      if (_bestSnr != null) 'bestSnrDb': _bestSnr!.clamp(-60, 60),
      if (_maxHops != null) 'maxHops': _maxHops!.clamp(0, 64),
      'nodes': nodes,
    };
    _packets = 0;
    _bestSnr = null;
    _maxHops = null;
    final ok = await _post(body);
    final now = _now();
    _sentAt.removeWhere((_, at) => now.difference(at) >= nodeResend);
    if (ok) {
      for (final hash in nodes) {
        _sentAt[hash] = now;
      }
    } else if (_enabled()) {
      // Counts from a failed send are dropped; nodes wait for the next one.
      _pendingNodes.addAll(nodes);
    }
  }

  void _clear() {
    _timer?.cancel();
    _timer = null;
    _packets = 0;
    _bestSnr = null;
    _maxHops = null;
    _pendingNodes.clear();
    _sentAt.clear();
  }

  @visibleForTesting
  void dispose() => _clear();
}
