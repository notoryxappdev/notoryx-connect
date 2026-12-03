import 'package:bastion/l10n/generated/app_localizations.dart';
import 'package:bastion/mesh_health_page.dart';
import 'package:bastion/services/bastion_chat_message.dart';
import 'package:bastion/services/bastion_mesh_health.dart';
import 'package:bastion/services/bastion_telemetry_codec.dart';
import 'package:bastion/services/meshtastic_node_database.dart';
import 'package:bastion/services/meshtastic_radio_coordinator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

final _now = DateTime(2026, 11, 7, 12);

BastionChatMessage _msg(int id, Duration ago) => BastionChatMessage(
      packetId: id, from: 2, to: 0xffffffff, channel: 0, text: 'hi $id',
      timestamp: _now.subtract(ago), direction: BastionMessageDirection.incoming,
      deliveryState: BastionDeliveryState.received,
    );

final _nodes = [
  const MeshtasticNode(num: 1, longName: 'Me'),
  MeshtasticNode(num: 2, longName: 'Near', hopsAway: 0, snr: 8, lastHeard: _now.subtract(const Duration(minutes: 5))),
  MeshtasticNode(num: 3, longName: 'Far', hopsAway: 2, snr: -9, lastHeard: _now.subtract(const Duration(hours: 5))),
  const MeshtasticNode(num: 4, longName: 'Unknown'),
];

void main() {
  test('levels follow the busy and overloaded thresholds', () {
    expect(MeshHealthSummary.levelOf(null, 25, 40), HealthLevel.unknown);
    expect(MeshHealthSummary.levelOf(10, 25, 40), HealthLevel.good);
    expect(MeshHealthSummary.levelOf(25, 25, 40), HealthLevel.busy);
    expect(MeshHealthSummary.levelOf(41, 25, 40), HealthLevel.overloaded);
  });

  test('summary counts nodes, hops, signal and traffic, excluding this radio', () {
    final h = MeshHealthSummary.of(
      nodes: _nodes,
      telemetry: const {
        1: BastionDeviceTelemetry(from: 1, channelUtilization: 31, airUtilTx: 4),
        2: BastionDeviceTelemetry(from: 2, channelUtilization: 10, airUtilTx: 9),
      },
      messages: [_msg(1, const Duration(minutes: 10)), _msg(2, const Duration(hours: 5)), _msg(3, const Duration(days: 2))],
      local: 1,
      now: _now,
    );
    expect(h.channelUtilization, 31, reason: 'own radio reading wins');
    expect(h.channelLevel, HealthLevel.busy);
    expect(h.airtimeLevel, HealthLevel.good);
    expect(h.activeNodes, 1);
    expect(h.quietNodes, 2);
    expect(h.hops, {0: 1, 2: 1, -1: 1});
    expect(h.signal, {SignalBucket.strong: 1, SignalBucket.weak: 1, SignalBucket.unknown: 1});
    expect(h.messagesLastHour, 1);
    expect(h.messagesLastDay, 2);
    expect(h.busiest.first.node, 2);
    expect(h.advice, contains('getting busy'));
  });

  test('messages are counted by relays, internet, and how many of ours got out', () {
    BastionChatMessage m(int id, {int? hops, bool mqtt = false, bool replayed = false,
            bool outgoing = false, BastionDeliveryState? state, bool heard = false, Duration ago = const Duration(hours: 1)}) =>
        BastionChatMessage(
          packetId: id, from: outgoing ? 1 : 2, to: outgoing ? 2 : 0xffffffff, channel: 0, text: 'm$id',
          timestamp: _now.subtract(ago),
          direction: outgoing ? BastionMessageDirection.outgoing : BastionMessageDirection.incoming,
          deliveryState: state ?? (outgoing ? BastionDeliveryState.sent : BastionDeliveryState.received),
          hops: hops, viaMqtt: mqtt, replayed: replayed, heardByMesh: heard,
        );
    final h = MeshHealthSummary.of(
      nodes: _nodes,
      telemetry: const {},
      messages: [
        m(1, hops: 0), m(2, hops: 0), m(3, hops: 2), m(4, mqtt: true),
        m(5, hops: 1, replayed: true), m(6, hops: 3, ago: const Duration(days: 2)), m(7),
        m(10, outgoing: true, heard: true),
        m(11, outgoing: true, state: BastionDeliveryState.delivered),
        m(12, outgoing: true),
        m(13, outgoing: true, state: BastionDeliveryState.queued),
      ],
      local: 1,
      now: _now,
    );
    expect(h.messageHops, {0: 2, 2: 1});
    expect(h.viaInternet, 1);
    expect(h.sentLastDay, 3, reason: 'queued messages have not gone out yet');
    expect(h.sentReached, 2);
  });

  test('without own telemetry the mesh average is used', () {
    final h = MeshHealthSummary.of(
      nodes: _nodes,
      telemetry: const {
        2: BastionDeviceTelemetry(from: 2, channelUtilization: 40),
        3: BastionDeviceTelemetry(from: 3, channelUtilization: 50),
      },
      messages: const [], local: 1, now: _now,
    );
    expect(h.channelUtilization, 45);
    expect(h.channelLevel, HealthLevel.overloaded);
    expect(h.airtimeLevel, HealthLevel.unknown);
    expect(h.advice, contains('very busy'));
  });

  testWidgets('the page explains state without a radio and lays out at large text', (tester) async {
    SharedPreferencesAsyncPlatform.instance = InMemorySharedPreferencesAsync.empty();
    final radio = MeshtasticRadioCoordinator();
    addTearDown(radio.dispose);
    tester.view.physicalSize = const Size(390, 1600);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(MaterialApp(localizationsDelegates: AppLocalizations.localizationsDelegates, supportedLocales: AppLocalizations.supportedLocales, home: MeshHealthPage(radio: radio, clock: () => _now)));
    await tester.pumpAndSettle();
    expect(find.textContaining('Connect to a radio to see live readings'), findsOneWidget);
    expect(find.text('Channel busy'), findsOneWidget);
    expect(find.text('Not reported'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the message distance chart and reach show at large text', (tester) async {
    SharedPreferencesAsyncPlatform.instance = InMemorySharedPreferencesAsync.empty();
    final radio = _MessagesRadio([
      for (var i = 0; i < 3; i++) BastionChatMessage(
        packetId: i, from: 2, to: 0xffffffff, channel: 0, text: 'm$i',
        timestamp: _now.subtract(const Duration(minutes: 30)), direction: BastionMessageDirection.incoming,
        deliveryState: BastionDeliveryState.received, hops: i),
      BastionChatMessage(
        packetId: 9, from: 1, to: 2, channel: 0, text: 'out',
        timestamp: _now.subtract(const Duration(minutes: 30)), direction: BastionMessageDirection.outgoing,
        deliveryState: BastionDeliveryState.sent, heardByMesh: true),
    ]);
    addTearDown(radio.dispose);
    tester.view.physicalSize = const Size(390, 2400);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(MaterialApp(localizationsDelegates: AppLocalizations.localizationsDelegates, supportedLocales: AppLocalizations.supportedLocales, home: MeshHealthPage(radio: radio, clock: () => _now)));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.byKey(const ValueKey('mh-message-hops')), 200);
    expect(find.text('How far messages travel (24 h)'), findsOneWidget);
    final labels = [for (final w in tester.widgetList<Semantics>(find.byType(Semantics))) w.properties.label]
        .whereType<String>().where((l) => l.contains(' of ')).toList();
    expect(labels, contains('Direct: 1 of 3 messages'), reason: '$labels');
    expect(find.text('1 of 1'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

class _MessagesRadio extends MeshtasticRadioCoordinator {
  _MessagesRadio(this._messages);
  final List<BastionChatMessage> _messages;
  @override
  List<BastionChatMessage> get messages => _messages;
}
