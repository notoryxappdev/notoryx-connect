import 'bastion_local_names.dart';
import 'dart:async';
import 'dart:typed_data';

import 'package:protobuf/protobuf.dart';

import '../generated/meshtastic/mesh.pb.dart' as pb;
import '../generated/meshtastic/portnums.pbenum.dart';
import 'meshtastic_radio_session.dart';
import 'bastion_channel_precision.dart';
import 'bastion_radio_policy.dart';

class MeshtasticNode {
  const MeshtasticNode({
    required this.num,
    this.id,
    this.longName,
    this.shortName,
    this.hardwareModel,
    this.latitude,
    this.longitude,
    this.altitudeMeters,
    this.positionTime,
    this.positionPrecisionBits,
    this.lastHeard,
    this.snr,
    this.hopsAway,
    this.batteryLevel,
    this.publicKey,
    this.viaMqtt = false,
    this.keyVerified = false,
  });

  final int num;
  final String? id;
  final String? longName;
  final String? shortName;
  final int? hardwareModel;

  /// Degrees, WGS84. Both null when the node has not reported a position.
  final double? latitude;
  final double? longitude;
  final int? altitudeMeters;

  /// When the position was taken, as reported by the node.
  final DateTime? positionTime;

  /// How many leading bits of each coordinate the node kept before sending
  /// its position (Meshtastic position precision). 32 is exact; fewer means
  /// the position was rounded to the middle of a box. 0 or null: not said.
  final int? positionPrecisionBits;

  /// Roughly how far the shared position may be from where the node really
  /// is, in metres, or null when it was sent exactly (or nobody said).
  double? get positionUncertaintyMeters =>
      BastionChannelPrecision.uncertaintyMeters(positionPrecisionBits);

  /// When the radio last heard any packet from this node.
  final DateTime? lastHeard;

  /// SNR in dB of the last packet heard directly.
  final double? snr;
  final int? hopsAway;

  /// 0–100, or 101 when the node is powered externally.
  final int? batteryLevel;

  /// The node's 32-byte public key for encrypted direct messages
  /// (firmware 2.5+), or null when it hasn't shared one.
  final Uint8List? publicKey;

  /// Whether the node was last heard over MQTT rather than radio.
  final bool viaMqtt;

  /// Whether this node's key was checked by hand with its owner (the
  /// radio's record of a finished key verification).
  final bool keyVerified;

  /// Why there is no SNR to show, or null when there is one. Relayed and
  /// MQTT packets carry no signal reading for the node itself, so the app
  /// says so instead of showing 0 dB.
  String? get noRfReason => snr != null
      ? null
      : viaMqtt
          ? 'No RF data: heard over MQTT'
          : (hopsAway ?? 0) > 0
              ? 'No RF data: heard through relays'
              : 'No RF data yet';

  bool get hasPosition => latitude != null && longitude != null;

  MeshtasticNode _withoutBattery() => MeshtasticNode(
    num: num,
    id: id,
    longName: longName,
    shortName: shortName,
    hardwareModel: hardwareModel,
    latitude: latitude,
    longitude: longitude,
    altitudeMeters: altitudeMeters,
    positionTime: positionTime,
    positionPrecisionBits: positionPrecisionBits,
    lastHeard: lastHeard,
    snr: snr,
    hopsAway: hopsAway,
    publicKey: publicKey,
    viaMqtt: viaMqtt,
    keyVerified: keyVerified,
  );

  /// The name to show: your local name for the node when you gave it one,
  /// otherwise [radioName].
  String get displayName => BastionLocalNames.instance.nameFor(num) ?? radioName;

  /// The node's own long name (or its id), ignoring any local name.
  String get radioName => (longName?.isNotEmpty ?? false)
      ? longName!
      : (id ?? '!${num.toRadixString(16).padLeft(8, '0')}');

  MeshtasticNode _copy({
    String? id,
    String? longName,
    String? shortName,
    int? hardwareModel,
    double? latitude,
    double? longitude,
    int? altitudeMeters,
    DateTime? positionTime,
    int? positionPrecisionBits,
    DateTime? lastHeard,
    double? snr,
    Uint8List? publicKey,
    bool? viaMqtt,
    bool? keyVerified,
  }) => MeshtasticNode(
    num: num,
    id: id ?? this.id,
    longName: longName ?? this.longName,
    shortName: shortName ?? this.shortName,
    hardwareModel: hardwareModel ?? this.hardwareModel,
    latitude: latitude ?? this.latitude,
    longitude: longitude ?? this.longitude,
    altitudeMeters: altitudeMeters ?? this.altitudeMeters,
    positionTime: positionTime ?? this.positionTime,
    positionPrecisionBits: positionPrecisionBits ?? this.positionPrecisionBits,
    lastHeard: lastHeard ?? this.lastHeard,
    snr: snr ?? this.snr,
    hopsAway: hopsAway,
    batteryLevel: batteryLevel,
    publicKey: publicKey ?? this.publicKey,
    viaMqtt: viaMqtt ?? this.viaMqtt,
    keyVerified: keyVerified ?? this.keyVerified,
  );
}

/// Which nodes one node hears directly, from its NEIGHBORINFO_APP broadcast.
class MeshNeighborReport {
  const MeshNeighborReport({
    required this.nodeNum,
    required this.receivedAt,
    required this.neighbors,
  });

  final int nodeNum;
  final DateTime receivedAt;

  /// Directly heard nodes with the SNR (dB) of their last packet.
  final List<({int nodeNum, double snr})> neighbors;
}

/// Tracks every node the radio reports, plus live updates from the mesh.
///
/// The initial node list comes from NodeInfo during the handshake. After
/// that, position and node-info packets update nodes in place. [nodeUpdates]
/// fires only for identity updates, not for every packet heard.
class MeshtasticNodeDatabase {
  MeshtasticNodeDatabase(this.session, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  final MeshtasticRadioSession session;
  final DateTime Function() _clock;
  final Map<int, MeshtasticNode> _nodes = {};
  final Map<int, MeshNeighborReport> _neighborReports = {};
  final StreamController<List<MeshtasticNode>> _changes =
      StreamController<List<MeshtasticNode>>.broadcast();
  final StreamController<MeshtasticNode> _nodeUpdates =
      StreamController<MeshtasticNode>.broadcast();
  StreamSubscription<Uint8List>? _subscription;
  bool _ignoreCachedBattery = false;

  List<MeshtasticNode> get nodes {
    final values = _nodes.values.toList()
      ..sort((a, b) => a.displayName.compareTo(b.displayName));
    return List.unmodifiable(values);
  }

  /// Latest neighbor report per reporting node.
  Map<int, MeshNeighborReport> get neighborReports =>
      Map.unmodifiable(_neighborReports);

  Stream<List<MeshtasticNode>> get changes => _changes.stream;
  Stream<MeshtasticNode> get nodeUpdates => _nodeUpdates.stream;

  Future<void> start() async {
    await _subscription?.cancel();
    _subscription = session.incomingEnvelopes.listen(handleEnvelope);
  }

  /// Applies one FromRadio envelope. Public for tests.
  void handleEnvelope(Uint8List bytes) {
    final pb.FromRadio envelope;
    try {
      envelope = pb.FromRadio.fromBuffer(bytes);
    } on InvalidProtocolBufferException {
      return;
    }
    if (envelope.hasMetadata()) {
      _ignoreCachedBattery = BastionRadioPolicy.firmwareAtLeast28(
        envelope.metadata.firmwareVersion,
      );
      if (_ignoreCachedBattery) {
        // Metadata may follow NodeInfo. Discard only un-timestamped metrics.
        for (final key in _nodes.keys.toList()) {
          _nodes[key] = _nodes[key]!._withoutBattery();
        }
        _changes.add(nodes);
      }
    } else if (envelope.hasNodeInfo()) {
      if (!envelope.nodeInfo.hasNum()) return;
      _store(
        MeshtasticNodeInfoCodec.fromProto(
          envelope.nodeInfo,
          includeCachedBattery: !_ignoreCachedBattery,
        ),
        identity: true,
      );
    } else if (envelope.hasPacket() && envelope.packet.hasDecoded()) {
      _handlePacket(envelope.packet);
    }
  }

  void _handlePacket(pb.MeshPacket packet) {
    final from = packet.from;
    if (from == 0) return;
    var node = (_nodes[from] ?? MeshtasticNode(num: from))._copy(
      lastHeard: _clock(),
      // Only a packet heard straight from the node says anything about its
      // signal; relayed and MQTT copies keep the last direct reading.
      snr: MeshtasticNodeInfoCodec.directSnr(packet),
      viaMqtt: packet.viaMqtt,
    );
    var identity = false;
    final data = packet.decoded;
    try {
      if (data.portnum == PortNum.POSITION_APP) {
        node = MeshtasticNodeInfoCodec.applyPosition(
          node,
          pb.Position.fromBuffer(data.payload),
        );
      } else if (data.portnum == PortNum.NODEINFO_APP) {
        node = MeshtasticNodeInfoCodec.applyUser(
          node,
          pb.User.fromBuffer(data.payload),
        );
        identity = true;
      } else if (data.portnum == PortNum.NEIGHBORINFO_APP) {
        final info = pb.NeighborInfo.fromBuffer(data.payload);
        final reporter = info.nodeId == 0 ? from : info.nodeId;
        _neighborReports[reporter] = MeshNeighborReport(
          nodeNum: reporter,
          receivedAt: _clock(),
          neighbors: [
            for (final n in info.neighbors)
              if (n.nodeId != 0 && n.nodeId != reporter)
                (nodeNum: n.nodeId, snr: n.snr),
          ],
        );
      }
    } on InvalidProtocolBufferException {
      // Keep the last-heard update; ignore the malformed payload.
    }
    _store(node, identity: identity);
  }

  void _store(MeshtasticNode node, {required bool identity}) {
    _nodes[node.num] = node;
    if (identity) _nodeUpdates.add(node);
    _changes.add(nodes);
  }

  Future<void> dispose() async {
    await _subscription?.cancel();
    await _changes.close();
    await _nodeUpdates.close();
  }
}

abstract final class MeshtasticNodeInfoCodec {
  /// The SNR of [packet] when it was heard straight from its sender: not
  /// over MQTT, not relayed, and with a real reading. Otherwise null.
  static double? directSnr(pb.MeshPacket packet) {
    if (packet.viaMqtt || packet.rxSnr == 0) return null;
    final relayed = packet.hopStart > 0 && packet.hopStart != packet.hopLimit;
    return relayed ? null : packet.rxSnr;
  }

  static MeshtasticNode decode(Uint8List bytes) {
    final pb.NodeInfo info;
    try {
      info = pb.NodeInfo.fromBuffer(bytes);
    } on InvalidProtocolBufferException catch (error) {
      throw FormatException('Malformed NodeInfo: ${error.message}');
    }
    if (!info.hasNum()) {
      throw const FormatException('NodeInfo is missing node number.');
    }
    return fromProto(info);
  }

  static MeshtasticNode fromProto(
    pb.NodeInfo info, {
    bool includeCachedBattery = true,
  }) {
    var node = MeshtasticNode(
      num: info.num,
      lastHeard: info.lastHeard == 0
          ? null
          : DateTime.fromMillisecondsSinceEpoch(
              info.lastHeard * 1000,
              isUtc: true,
            ),
      // The radio reports 0 dB for nodes it never heard directly.
      snr: info.hasSnr() && info.snr != 0 && !info.viaMqtt && (!info.hasHopsAway() || info.hopsAway == 0)
          ? info.snr
          : null,
      hopsAway: info.hasHopsAway() ? info.hopsAway : null,
      viaMqtt: info.viaMqtt,
      keyVerified: info.isKeyManuallyVerified,
      batteryLevel:
          includeCachedBattery &&
              info.hasDeviceMetrics() &&
              info.deviceMetrics.hasBatteryLevel()
          ? info.deviceMetrics.batteryLevel
          : null,
    );
    if (info.hasUser()) node = applyUser(node, info.user);
    if (info.hasPosition()) node = applyPosition(node, info.position);
    return node;
  }

  static MeshtasticNode applyUser(MeshtasticNode node, pb.User user) =>
      node._copy(
        id: user.id.isEmpty ? null : user.id,
        longName: user.longName.isEmpty ? null : user.longName,
        shortName: user.shortName.isEmpty ? null : user.shortName,
        hardwareModel: user.hasHwModel() ? user.hwModel.value : null,
        publicKey: user.publicKey.length == 32 ? Uint8List.fromList(user.publicKey) : null,
      );

  /// Ignores positions without coordinates and the 0,0 "no fix" value.
  static MeshtasticNode applyPosition(
    MeshtasticNode node,
    pb.Position position,
  ) {
    if (!position.hasLatitudeI() || !position.hasLongitudeI()) return node;
    final lat = position.latitudeI / 1e7;
    final lon = position.longitudeI / 1e7;
    if ((lat == 0 && lon == 0) || lat.abs() > 90 || lon.abs() > 180)
      return node;
    return node._copy(
      latitude: lat,
      longitude: lon,
      altitudeMeters: position.hasAltitude() ? position.altitude : null,
      positionPrecisionBits: position.precisionBits,
      positionTime: position.time == 0
          ? null
          : DateTime.fromMillisecondsSinceEpoch(
              position.time * 1000,
              isUtc: true,
            ),
    );
  }
}
