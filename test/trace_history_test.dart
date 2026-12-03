import 'package:bastion/l10n/generated/app_localizations.dart';
import 'package:bastion/services/bastion_trace_history.dart';
import 'package:bastion/services/meshtastic_radio_coordinator.dart';
import 'package:bastion/services/meshtastic_traceroute.dart';
import 'package:bastion/traceroute_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

const _target = 0x33;

TracerouteResult _route(List<int> towards) =>
    TracerouteResult(towards: [for (final n in towards) TracerouteHop(n, 5)], back: const []);

class _Radio extends MeshtasticRadioCoordinator {
  @override
  bool get canTraceroute => true;
}

void main() {
  setUp(() => SharedPreferencesAsyncPlatform.instance = InMemorySharedPreferencesAsync.empty());

  group('store', () {
    test('keeps traces per node, newest first, and survives a reload', () async {
      final history = BastionTraceHistory();
      await history.add(PastTrace(destination: _target, at: DateTime(2026, 1, 1), result: _route([0x11, _target]),
          roundTrip: const Duration(milliseconds: 2300)));
      await history.add(PastTrace(destination: _target, at: DateTime(2026, 1, 2)));
      await history.add(PastTrace(destination: 0x44, at: DateTime(2026, 1, 3), result: _route([0x44])));

      final reloaded = BastionTraceHistory();
      await reloaded.load();
      final traces = reloaded.to(_target);
      expect(traces, hasLength(2));
      expect(traces.first.answered, isFalse);
      expect(traces.last.relays, [0x11]);
      expect(traces.last.roundTrip, const Duration(milliseconds: 2300));
      expect(traces.last.result!.towards.last.snrDb, 5);
      expect(reloaded.to(0x44).single.relays, isEmpty);
    });

    test('keeps at most the newest traces for each node', () async {
      final history = BastionTraceHistory();
      for (var i = 0; i < BastionTraceHistory.maxPerNode + 5; i++) {
        await history.add(PastTrace(destination: _target, at: DateTime(2026, 1, 1, 0, i)));
      }
      await history.add(PastTrace(destination: 0x44, at: DateTime(2026, 1, 2)));
      expect(history.to(_target), hasLength(BastionTraceHistory.maxPerNode));
      expect(history.to(_target).first.at, DateTime(2026, 1, 1, 0, BastionTraceHistory.maxPerNode + 4));
      expect(history.to(0x44), hasLength(1));
    });

    test('clearing one node keeps the others; unreadable entries are skipped', () async {
      await SharedPreferencesAsync().setString(BastionTraceHistory.storageName,
          '[{"to": 51, "at": 1}, {"to": "x"}, {"to": 68, "at": 2, "there": [{"n": 68}]}]');
      final history = BastionTraceHistory();
      await history.load();
      expect(history.to(51), hasLength(1));
      await history.clear(51);
      expect(history.to(51), isEmpty);
      expect(history.to(68), hasLength(1));
    });
  });

  testWidgets('past traces show answers, misses and route changes', (tester) async {
    tester.view.physicalSize = const Size(1000, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final radio = _Radio();
    await radio.traceHistory.add(PastTrace(destination: _target, at: DateTime(2026, 1, 1), result: _route([0x11, _target])));
    await radio.traceHistory.add(PastTrace(destination: _target, at: DateTime(2026, 1, 2)));
    await radio.traceHistory.add(PastTrace(destination: _target, at: DateTime(2026, 1, 3), result: _route([0x22, _target]),
        roundTrip: const Duration(milliseconds: 3400)));
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: TraceroutePage(radio: radio, initialTarget: _target),
    ));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.byKey(const ValueKey('trace-history-2')), 300);

    expect(find.text('Past traces'), findsOneWidget);
    expect(find.text('Answered 2 of 3 times.'), findsOneWidget);
    expect(find.textContaining('route changed'), findsOneWidget);
    expect(find.textContaining('3.4 s'), findsOneWidget);
    expect(find.text('No answer'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('trace-history-clear')));
    await tester.pumpAndSettle();
    expect(find.text('Past traces'), findsNothing);
  });
}
