import 'package:bastion/l10n/generated/app_localizations.dart';
import 'package:bastion/services/meshtastic_radio_coordinator.dart';
import 'package:bastion/services/meshtastic_traceroute.dart';
import 'package:bastion/traceroute_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

const _relay1 = 0x11;
const _relay2 = 0x22;
const _target = 0x33;

/// A ready radio whose traces answer from a script, one reply per call.
class _TraceRadio extends MeshtasticRadioCoordinator {
  _TraceRadio(this.replies);

  final List<TracerouteResult? Function(int node)> replies;
  final calls = <int>[];

  @override
  bool get canTraceroute => true;

  @override
  Future<TracerouteResult> traceroute(int nodeNum) async {
    calls.add(nodeNum);
    final reply = replies.removeAt(0)(nodeNum);
    if (reply == null) throw MeshtasticTracerouteException('No route reply within 60 s.');
    return reply;
  }
}

TracerouteResult _route(List<int> towards) =>
    TracerouteResult(towards: [for (final n in towards) TracerouteHop(n, 5)], back: const []);

Future<void> _pump(WidgetTester tester, _TraceRadio radio) async {
  await tester.pumpWidget(MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: TraceroutePage(radio: radio, initialTarget: _target),
  ));
}

Future<void> _runTrace(WidgetTester tester) async {
  await tester.tap(find.text('Run traceroute'));
  await tester.pumpAndSettle();
}

void main() {
  setUp(() => SharedPreferencesAsyncPlatform.instance = InMemorySharedPreferencesAsync.empty());

  testWidgets('a timed out trace retraces the last route to show where it stops', (tester) async {
    final radio = _TraceRadio([
      (_) => _route([_relay1, _relay2, _target]),
      (_) => null, // the destination stops answering
      (_) => null, // so does the far relay
      (_) => _route([_relay1]), // the near relay still answers
    ]);
    await _pump(tester, radio);
    await _runTrace(tester);
    expect(find.textContaining('did not answer'), findsNothing);

    await _runTrace(tester);
    expect(radio.calls, [_target, _target, _relay2, _relay1]);
    expect(find.textContaining('The last 2 of 3 hops did not answer.'), findsOneWidget);
  });

  testWidgets('without an earlier route a timeout is shown as is', (tester) async {
    final radio = _TraceRadio([(_) => null]);
    await _pump(tester, radio);
    await _runTrace(tester);
    expect(radio.calls, [_target]);
    expect(find.textContaining('No route reply'), findsOneWidget);
    expect(find.textContaining('did not answer'), findsNothing);
  });

  testWidgets('when no relay answers the original error is kept', (tester) async {
    final radio = _TraceRadio([
      (_) => _route([_relay1, _target]),
      (_) => null,
      (_) => null,
    ]);
    await _pump(tester, radio);
    await _runTrace(tester);
    await _runTrace(tester);
    expect(radio.calls, [_target, _target, _relay1]);
    expect(find.textContaining('No route reply'), findsOneWidget);
    expect(find.textContaining('did not answer'), findsNothing);
  });
}
