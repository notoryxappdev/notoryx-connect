export 'bastion_chat_message.dart';

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:protobuf/protobuf.dart';

import '../generated/meshtastic/mesh.pb.dart' as pb;
import '../generated/meshtastic/portnums.pbenum.dart';
import '../generated/meshtastic/storeforward.pb.dart';
import 'bastion_chat_message.dart';
import 'bastion_bot_guard.dart';
import 'bastion_history_limit.dart';
import 'bastion_message_archive.dart';
import 'bastion_send_failure.dart';
import 'bastion_radio_history.dart';
import 'meshtastic_connection_controller.dart';
import 'meshtastic_phoneapi_codec.dart';
import 'meshtastic_radio_session.dart';
import 'meshtastic_text_codec.dart';

/// One messaging pipeline for channels, DMs, durable offline queueing and Bot Mode.
class MeshtasticMessagingService {
  MeshtasticMessagingService({
    required this.session,
    required this.connection,
    BastionMessageArchive? archive,
    int Function()? packetIdFactory,
    DateTime Function()? clock,
    this.spacing = const Duration(seconds: 2),
  }) : _archive = archive,
       _packetIdFactory = packetIdFactory ?? _defaultPacketId,
       _clock = clock ?? DateTime.now;

  /// Queued messages older than this are held for the user instead of
  /// going out by themselves: an old "on my way" must not send unasked.
  static const maxQueueAge = Duration(hours: 24);

  /// Pause between queued sends, so a backlog doesn't flood the mesh.
  final Duration spacing;
  final DateTime Function() _clock;

  final MeshtasticRadioSession session;
  final MeshtasticConnectionController connection;
  BastionMessageArchive? _archive;
  Future<void>? _attaching;

  /// Where history and the queue are saved; null until a radio's is attached.
  BastionMessageArchive? get archive => _archive;
  final int Function() _packetIdFactory;

  final StreamController<MeshtasticTextMessage> _incoming =
      StreamController<MeshtasticTextMessage>.broadcast();
  final StreamController<void> _changes = StreamController<void>.broadcast();
  final List<PendingTextMessage> _pending = [];
  final List<BastionChatMessage> _messages = [];
  final Set<String> _seen = {};
  final List<String> _seenOrder = [];

  StreamSubscription? _subscription;
  bool _flushing = false;
  bool _started = false;
  bool _botEnabled = false;

  /// Senders the bot never replies to (ignored nodes).
  bool Function(int node)? isIgnoredSender;
  String _botReply = defaultAwayReply;
  int? localNodeNum;

  /// Asks a node for its public key (by sending it this radio's node
  /// info). Set by the radio coordinator; null turns off the key retry.
  Future<void> Function(int nodeNum)? requestKey;

  /// How long to wait for a node's key before sending again.
  Duration keyRetryDelay = const Duration(seconds: 30);

  /// Packets already given their one automatic retry, and the replacement
  /// packets sent by it, so a retry never retries itself.
  final Set<int> _keyRetried = {};

  /// Packets waiting for the recipient's key before one more try.
  final Set<int> _fetchingKey = {};
  final List<Timer> _keyTimers = [];

  /// Whether [packetId] failed for want of the recipient's key and the app
  /// has asked for it and will send it again.
  bool isFetchingKey(int packetId) => _fetchingKey.contains(packetId);

  /// Away reply used when the user has not written their own.
  static const defaultAwayReply =
      'NOTORYX Connect is monitoring the mesh. I will reply when available.';

  /// Sent over the air ahead of every bot reply.
  static const botPrefix = 'NOTORYX:';

  /// Whether [text] is a bot reply from this app, including older Bastion
  /// builds, so two bots never answer each other.
  static bool isBotReply(String text) {
    final lower = text.trim().toLowerCase();
    return lower.startsWith('notoryx:') || lower.startsWith('bastion:');
  }

  /// 🎯 heard directly, 1️⃣ to 9️⃣ and 🔟 for that many hops, 🦘 for eleven
  /// or more, and ❓ when the hop count is unknown.
  static String hopEmoji(int? hops) {
    if (hops == null || hops < 0) return '\u2753';
    if (hops == 0) return '\u{1F3AF}';
    if (hops > 10) return '\u{1F998}';
    if (hops == 10) return '\u{1F51F}';
    // Keycap digit: the digit, VS16, then the combining keycap.
    return '$hops\uFE0F\u20E3';
  }

  /// Expands `{hops}`, `{snr}` and `{hops_emoji}` in [template].
  static String _fill(String template, {int? hops, double? snr}) => template
      .replaceAll('{hops_emoji}', hopEmoji(hops))
      .replaceAll('{hops}', hops == null || hops < 0 ? '?' : '$hops')
      .replaceAll('{snr}', snr?.toStringAsFixed(1) ?? '?');

  /// The over-the-air reply to [text] (a command or anything else).
  ///
  /// [awayReply] may use `{hops}`, `{snr}` and `{hops_emoji}`.
  static String botResponse(String text, String awayReply,
      {int? hops, double? snr}) =>
      switch (text.trim().toLowerCase()) {
        '!help' => '$botPrefix commands !help !status',
        '!status' => '$botPrefix online • radio READY',
        _ => '$botPrefix ${_fill(awayReply, hops: hops, snr: snr)}',
      };

  Stream<MeshtasticTextMessage> get incoming => _incoming.stream;
  Stream<void> get changes => _changes.stream;
  List<PendingTextMessage> get pending => List.unmodifiable(_pending);
  List<BastionChatMessage> get messages => List.unmodifiable(_messages);
  bool get botEnabled => _botEnabled;
  String? botProblem;

  Future<void> start() async {
    if (!_started) {
      connection.addListener(_onConnectionChanged);
      _started = true;
    }
    final archive = _archive;
    if (archive != null && _messages.isEmpty && _pending.isEmpty) {
      final snapshot = await archive.load();
      _messages.addAll(snapshot.messages);
      _pending.addAll(snapshot.pending);
      _holdInterrupted();
      _trimHistory();
    }
    await _subscription?.cancel();
    _subscription = session.incomingEnvelopes.listen(_handleEnvelope);
    _notify();
  }

  void configureBot({
    required bool enabled,
    required String reply,
    int? nodeNum,
  }) {
    _botEnabled = enabled;
    _botReply = reply.trim().isEmpty ? defaultAwayReply : reply.trim();
    if (nodeNum != null) localNodeNum = nodeNum;
    _notify();
  }

  Future<int> sendText({
    required String text,
    int destination = MeshtasticTextCodec.broadcastNode,
    int channel = 0,
    int? replyId,
    bool reaction = false,
  }) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError.value(text, 'text', 'must not be empty');
    }
    final id = _packetIdFactory() & 0xffffffff;
    final packetId = id == 0 ? 1 : id;
    final pending = PendingTextMessage(
      text: trimmed,
      destination: destination,
      channel: channel,
      packetId: packetId,
      replyId: replyId,
      isReaction: reaction,
      queuedAt: _clock(),
    );

    _messages.add(BastionChatMessage(
      packetId: packetId,
      from: localNodeNum ?? 0,
      to: destination,
      channel: channel,
      text: trimmed,
      timestamp: DateTime.now(),
      direction: BastionMessageDirection.outgoing,
      deliveryState: connection.isReady
          ? BastionDeliveryState.sent
          : BastionDeliveryState.queued,
      replyId: replyId,
      isReaction: reaction,
    ));
    _trimHistory();

    if (!connection.isReady) {
      _pending.add(pending);
      _notify();
      // Saved before returning, so a crash right after queueing keeps it.
      await _archive?.save(messages: _messages, pending: _pending);
      return packetId;
    }

    try {
      await _send(pending);
      _notify();
    } catch (_) {
      _setDelivery(packetId, BastionDeliveryState.failed);
      rethrow;
    }
    return packetId;
  }

  /// Switches to [archive] (one radio's history), merging its stored
  /// messages and queue with anything received or queued in the meantime.
  Future<void> attachArchive(BastionMessageArchive archive) =>
      _attaching = _attach(archive);

  Future<void> _attach(BastionMessageArchive archive) async {
    _archive = archive;
    final snapshot = await archive.load();
    final messages = BastionRadioHistory.mergeMessages(snapshot.messages, _messages);
    final pending = BastionRadioHistory.mergePending(snapshot.pending, _pending);
    _messages..clear()..addAll(messages);
    _pending..clear()..addAll(pending);
    _holdInterrupted();
    _trimHistory();
    _notify();
    if (connection.isReady) unawaited(flush());
  }

  /// Adds another radio's stored history and queue (a lost or replaced
  /// radio's) to this radio's, and saves the result. Returns whether it was
  /// saved; false when no radio's archive is attached.
  Future<bool> importHistory(BastionArchiveSnapshot snapshot) async {
    await _attaching;
    final archive = _archive;
    if (archive == null) return false;
    final messages = BastionRadioHistory.mergeMessages(snapshot.messages, _messages);
    final pending = BastionRadioHistory.mergePending(_pending, snapshot.pending);
    _messages..clear()..addAll(messages);
    _pending..clear()..addAll(pending);
    _trimHistory();
    _notify();
    return archive.save(messages: _messages, pending: _pending);
  }

  /// Messages waiting for the user to send or delete them.
  List<PendingTextMessage> get held =>
      List.unmodifiable(_pending.where((m) => m.held));

  /// Sends queued messages oldest first, one every [spacing].
  ///
  /// Each one is saved as "handing off" before it goes to the radio and
  /// removed once the radio has taken it. If the send throws, or the app
  /// stops in between, nobody knows whether it went out, so it is held for
  /// the user instead of being sent again. Anything older than
  /// [maxQueueAge], or of unknown age, is held too.
  Future<void> flush() async {
    await _attaching;
    if (_flushing || !connection.isReady) return;
    _flushing = true;
    try {
      var first = true;
      while (connection.isReady) {
        final index = _pending.indexWhere((m) => !m.held);
        if (index < 0) break;
        final message = _pending[index];
        final queuedAt = message.queuedAt;
        if (message.handoff ||
            queuedAt == null ||
            _clock().difference(queuedAt) > maxQueueAge) {
          _hold(message);
          continue;
        }
        if (!first && spacing > Duration.zero) {
          await Future<void>.delayed(spacing);
          if (!connection.isReady) break;
          if (!_pending.contains(message)) continue; // deleted meanwhile
        }
        first = false;
        final handingOff = message.copyWith(handoff: true);
        _pending[index] = handingOff;
        await _archive?.save(messages: _messages, pending: _pending);
        try {
          await _send(handingOff);
        } catch (_) {
          _hold(handingOff);
          continue;
        }
        _pending.remove(handingOff);
        _setDelivery(message.packetId, BastionDeliveryState.sent);
      }
    } finally {
      _flushing = false;
      _notify();
    }
  }

  /// Sends a held message now, as the user asked. It counts as freshly
  /// queued, so it is not held again for its age.
  Future<void> sendHeld(int packetId) async {
    final index = _pending.indexWhere((m) => m.packetId == packetId && m.held);
    if (index < 0) return;
    _pending[index] = _pending[index].copyWith(
      held: false,
      handoff: false,
      queuedAt: _clock(),
    );
    _setDelivery(packetId, BastionDeliveryState.queued);
    await flush();
  }

  /// Deletes a queued or held message without sending it.
  void deleteQueued(int packetId) {
    final before = _pending.length;
    _pending.removeWhere((m) => m.packetId == packetId);
    if (_pending.length == before) return;
    _messages.removeWhere((m) =>
        m.packetId == packetId &&
        m.direction == BastionMessageDirection.outgoing);
    _notify();
  }

  void _hold(PendingTextMessage message) {
    final index = _pending.indexOf(message);
    if (index < 0) return;
    _pending[index] = message.copyWith(held: true);
    _setDelivery(message.packetId, BastionDeliveryState.held);
  }

  /// After a restart, anything left "handing off" may already be out.
  void _holdInterrupted() {
    for (final m in _pending.where((m) => m.handoff && !m.held).toList()) {
      _hold(m);
    }
  }

  Future<void> _send(PendingTextMessage message) {
    return session.send(MeshtasticTextCodec.toRadioText(
      text: message.text,
      destination: message.destination,
      channel: message.channel,
      packetId: message.packetId,
      // Channel messages ask too: the radio then repeats one nobody relayed
      // and reports when another radio repeats it ("heard by the mesh").
      wantAck: true,
      replyId: message.replyId,
      reaction: message.isReaction,
    ));
  }

  /// A text message a store-and-forward router replays from its history.
  ///
  /// Replays arrive on STORE_FORWARD_APP, not TEXT_MESSAGE_APP. They carry
  /// the original packet id, so a message already received is de-duplicated.
  static MeshtasticTextMessage? storeForwardReplay(Uint8List meshPacket) {
    try {
      final packet = pb.MeshPacket.fromBuffer(meshPacket);
      if (!packet.hasDecoded() || packet.decoded.portnum != PortNum.STORE_FORWARD_APP) {
        return null;
      }
      final sf = StoreAndForward.fromBuffer(packet.decoded.payload);
      final broadcast = sf.rr == StoreAndForward_RequestResponse.ROUTER_TEXT_BROADCAST;
      if (!broadcast && sf.rr != StoreAndForward_RequestResponse.ROUTER_TEXT_DIRECT) {
        return null;
      }
      if (sf.text.isEmpty) return null;
      return MeshtasticTextMessage(
        packetId: sf.originalId != 0 ? sf.originalId : packet.id,
        from: packet.from,
        to: broadcast ? MeshtasticTextCodec.broadcastNode : packet.to,
        channel: packet.channel,
        text: utf8.decode(sf.text, allowMalformed: true),
        rxTime: packet.rxTime == 0 ? null : packet.rxTime,
        rxSnr: packet.rxSnr == 0 ? null : packet.rxSnr,
        replayed: true,
      );
    } on InvalidProtocolBufferException {
      return null;
    }
  }

  void _handleEnvelope(Uint8List bytes) {
    try {
      final envelope = MeshtasticPhoneApiCodec.decodeFromRadio(bytes);
      if (envelope.kind != FromRadioPayloadKind.packet ||
          envelope.payload == null) {
        return;
      }
      final ack = MeshtasticTextCodec.decodeRoutingAck(envelope.payload!);
      if (ack != null) {
        final failed = ack.errorReason != 0;
        // Our own radio reports a send it gave up on (no key for the
        // recipient, no reply after retries, airtime limit…) from its own
        // node number, not the recipient's. Its "no error" reply means it
        // heard another radio repeat the packet: out on the mesh, not yet
        // delivered.
        final own = localNodeNum;
        final ownReply = own != null && ack.from == own;
        if (ownReply && !failed) {
          _markHeardByMesh(ack.requestId);
          return;
        }
        final fromOwnRadio = failed && ownReply;
        final matches = _messages.where((m) =>
            m.packetId == ack.requestId &&
            m.direction == BastionMessageDirection.outgoing &&
            // A channel message has no recipient to answer, only our radio.
            (m.to != MeshtasticTextCodec.broadcastNode || fromOwnRadio) &&
            (m.to == ack.from || fromOwnRadio) &&
            (m.deliveryState == BastionDeliveryState.sent ||
                // A real receipt arriving after a give-up still counts.
                (m.deliveryState == BastionDeliveryState.failed &&
                    m.to == ack.from &&
                    !failed &&
                    ack.proof != BastionAckProof.forged)));
        if (matches.isNotEmpty) {
          // A receipt whose proof failed is a forgery attempt, not a
          // delivery: the message stays "sent", with the verdict kept.
          final state = failed
              ? BastionDeliveryState.failed
              : ack.proof == BastionAckProof.forged
                  ? BastionDeliveryState.sent
                  : BastionDeliveryState.delivered;
          _setDelivery(ack.requestId, state,
              proof: fromOwnRadio ? null : ack.proof,
              failureCode: failed ? ack.errorReason : null,
              clearFailure: state == BastionDeliveryState.delivered);
          if (fromOwnRadio && ack.errorReason == _noPublicKey) {
            _fetchKeyAndRetry(ack.requestId);
          }
        }
        return;
      }
      final replay = storeForwardReplay(envelope.payload!);
      final message = replay ?? MeshtasticTextCodec.decodeMeshPacket(envelope.payload!);
      if (message == null) return;
      final key = '${message.from}:${message.packetId}';
      if (!_seen.add(key)) return;
      // Also check saved history: after a restart the seen list is empty,
      // and a router may replay a message already in the chat.
      if (_messages.any((m) =>
          m.from == message.from &&
          m.packetId == message.packetId &&
          m.direction == BastionMessageDirection.incoming)) {
        return;
      }
      _seenOrder.add(key);
      if (_seenOrder.length > 2048) {
        _seen.remove(_seenOrder.removeAt(0));
      }

      if (localNodeNum != null && message.from == localNodeNum) return;

      _messages.add(BastionChatMessage(
        packetId: message.packetId,
        from: message.from,
        to: message.to,
        channel: message.channel,
        text: message.text,
        timestamp: message.rxTime == null
            ? DateTime.now()
            : DateTime.fromMillisecondsSinceEpoch(message.rxTime! * 1000),
        direction: BastionMessageDirection.incoming,
        deliveryState: BastionDeliveryState.received,
        rxSnr: message.rxSnr,
        replyId: message.replyId,
        isReaction: message.isReaction,
        viaMqtt: message.viaMqtt,
        hops: message.hops,
        rxRssi: message.rxRssi,
        relayNode: message.relayNode,
        pkiEncrypted: message.pkiEncrypted,
        signed: message.signed,
        replayed: message.replayed,
        receivedAt: message.replayed ? _clock() : null,
      ));
      _trimHistory();
      _incoming.add(message);
      _notify();
      // Replayed history is old, and reactions aren't messages to answer;
      // auto-replying to either would spam the mesh.
      if (replay == null && !message.isReaction) unawaited(_maybeBotReply(message));
    } catch (error, stackTrace) {
      _incoming.addError(error, stackTrace);
    }
  }

  Future<void> _maybeBotReply(MeshtasticTextMessage message) async {
    final ownNode = localNodeNum;
    if (!_botEnabled || ownNode == null || !connection.isReady) return;
    if (message.from == ownNode) return;
    if (isIgnoredSender?.call(message.from) ?? false) return;

    final text = message.text.trim();
    final lower = text.toLowerCase();
    if (isBotReply(text)) return;

    final directToUs = message.to == ownNode;
    if (!directToUs && message.to != MeshtasticTextCodec.broadcastNode) return;
    final isCommand = lower == '!help' || lower == '!status';
    if (!directToUs && !isCommand) return;

    if (!await BastionBotGuard.instance.reserve(sender: message.from,
        receivedChannel: message.channel, rxTime: message.rxTime, now: DateTime.now())) return;
    // A permission/persistence wait may outlive the connected session.
    if (!_botEnabled || !connection.isReady || localNodeNum != ownNode) return;

    final response = botResponse(text, _botReply, hops: message.hops, snr: message.rxSnr);
    try {
      await sendText(text: response, destination: message.from, channel: message.channel);
      botProblem = null;
    } catch (error) {
      botProblem = 'Automatic reply failed: $error';
      _notify();
    }
  }

  void _onConnectionChanged() {
    if (connection.isReady) unawaited(flush());
    if (connection.state == MeshtasticConnectionState.disconnected ||
        connection.state == MeshtasticConnectionState.error) {
      markUnconfirmed();
    }
  }

  /// Direct messages still waiting for a receipt when the radio goes away
  /// become "not delivered" with the reason [BastionSendFailure.disconnected]:
  /// their receipt can no longer reach this phone. One that turns up after
  /// a reconnect still counts.
  void markUnconfirmed() {
    var changed = false;
    for (var i = 0; i < _messages.length; i++) {
      final m = _messages[i];
      if (m.direction != BastionMessageDirection.outgoing ||
          m.isBroadcast ||
          m.deliveryState != BastionDeliveryState.sent ||
          _fetchingKey.contains(m.packetId)) {
        continue;
      }
      _messages[i] = m.copyWith(
        deliveryState: BastionDeliveryState.failed,
        failureCode: BastionSendFailure.disconnectedCode,
      );
      changed = true;
    }
    if (changed) _notify();
  }

  /// Routing.Error PKI_SEND_FAIL_PUBLIC_KEY: this radio has no key for the
  /// recipient, so it could not encrypt the direct message.
  static const _noPublicKey = 39;

  void _fetchKeyAndRetry(int packetId) {
    final ask = requestKey;
    if (ask == null || !_keyRetried.add(packetId)) return;
    final message = _messages.lastWhere((m) => m.packetId == packetId);
    if (message.isBroadcast) return;
    _fetchingKey.add(packetId);
    _notify();
    unawaited(ask(message.to).catchError((Object _) {}));
    late final Timer timer;
    timer = Timer(keyRetryDelay, () {
      _keyTimers.remove(timer);
      _fetchingKey.remove(packetId);
      unawaited(_resendInPlace(packetId).catchError((Object _) => _notify()));
    });
    _keyTimers.add(timer);
  }

  /// Sends a failed outgoing message again under a new packet id, keeping
  /// its place in the conversation. Does nothing unless it is still failed
  /// and the radio is ready.
  Future<void> _resendInPlace(int packetId) async {
    final index = _messages.lastIndexWhere((m) =>
        m.packetId == packetId &&
        m.direction == BastionMessageDirection.outgoing &&
        m.deliveryState == BastionDeliveryState.failed);
    if (index < 0 || !connection.isReady) {
      _notify();
      return;
    }
    final old = _messages[index];
    final id = _packetIdFactory() & 0xffffffff;
    final newId = id == 0 ? 1 : id;
    _keyRetried.add(newId);
    _messages[index] = BastionChatMessage(
      packetId: newId,
      from: old.from,
      to: old.to,
      channel: old.channel,
      text: old.text,
      timestamp: old.timestamp,
      direction: old.direction,
      deliveryState: BastionDeliveryState.sent,
      replyId: old.replyId,
      isReaction: old.isReaction,
    );
    _notify();
    try {
      await _send(PendingTextMessage(
        text: old.text,
        destination: old.to,
        channel: old.channel,
        packetId: newId,
        replyId: old.replyId,
        isReaction: old.isReaction,
        queuedAt: _clock(),
      ));
    } catch (_) {
      _setDelivery(newId, BastionDeliveryState.failed);
      rethrow;
    }
  }

  void _markHeardByMesh(int packetId) {
    final index = _messages.lastIndexWhere((m) =>
        m.packetId == packetId &&
        m.direction == BastionMessageDirection.outgoing &&
        m.deliveryState == BastionDeliveryState.sent &&
        !m.heardByMesh);
    if (index < 0) return;
    _messages[index] = _messages[index].copyWith(heardByMesh: true);
    _notify();
  }

  void _setDelivery(int packetId, BastionDeliveryState state,
      {BastionAckProof? proof, int? failureCode, bool clearFailure = false}) {
    final index = _messages.lastIndexWhere((m) =>
        m.packetId == packetId &&
        m.direction == BastionMessageDirection.outgoing);
    if (index >= 0) {
      _messages[index] = _messages[index].copyWith(
          deliveryState: state,
          ackProof: proof,
          failureCode: failureCode,
          clearFailure: clearFailure);
    }
    _notify();
  }

  /// Channel (broadcast) messages older than this are deleted; null keeps
  /// them. Direct messages are never deleted this way.
  Duration? channelMessageMaxAge;

  /// Messages kept in each conversation; older ones are deleted.
  int historyLimit = BastionHistoryLimit.standard;

  /// Applies [channelMessageMaxAge] now, e.g. after it changes.
  void pruneChannelMessages() {
    final before = _messages.length;
    _trimHistory();
    if (_messages.length != before) _notify();
  }

  void _trimHistory() {
    final maxAge = channelMessageMaxAge;
    if (maxAge != null) {
      final cutoff = DateTime.now().subtract(maxAge);
      _messages.removeWhere((m) => m.isBroadcast && m.timestamp.isBefore(cutoff));
    }
    final kept = BastionHistoryLimit.trim(_messages, historyLimit);
    if (kept.length != _messages.length) {
      _messages
        ..clear()
        ..addAll(kept);
    }
  }

  void _notify() {
    final archive = _archive;
    if (archive != null) {
      unawaited(archive.save(messages: _messages, pending: _pending));
    }
    if (!_changes.isClosed) _changes.add(null);
  }

  Future<void> dispose() async {
    for (final t in _keyTimers) {
      t.cancel();
    }
    _keyTimers.clear();
    if (_started) connection.removeListener(_onConnectionChanged);
    _started = false;
    await _subscription?.cancel();
    final archive = _archive;
    if (archive != null) {
      await archive.save(messages: _messages, pending: _pending);
    }
    await _incoming.close();
    await _changes.close();
  }

  static int _defaultPacketId() =>
      DateTime.now().microsecondsSinceEpoch & 0xffffffff;
}
