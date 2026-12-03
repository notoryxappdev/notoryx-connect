import 'package:bastion/drive_driving_view.dart';
import 'package:bastion/generated/meshtastic/mesh.pb.dart' as pb;
import 'package:bastion/l10n/generated/app_localizations.dart';
import 'package:bastion/services/bastion_drive_log.dart';
import 'package:bastion/services/bastion_keep_screen_on.dart';
import 'package:bastion/services/bastion_phone_position.dart';
import 'package:bastion/services/meshtastic_radio_coordinator.dart';
import 'package:bastion/theme/notoryx_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

final now = DateTime.utc(2026, 11, 22, 15);

PhoneFix fix(double lat) =>
    PhoneFix(latitude: lat, longitude: -80.8, time: now, accuracyMeters: 8);

void main() {
  setUp(
    () => SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty(),
  );

  Future<BastionDriveLog> running() async {
    final log = BastionDriveLog();
    await log.load(useDatabase: false);
    await log.start(42, name: 'Ridge road', now: now);
    await log.addFix(fix(35.2));
    await log.addFix(fix(35.201));
    await log.observe(
      pb.MeshPacket(
        from: 7,
        id: 7,
        rxTime: now.millisecondsSinceEpoch ~/ 1000,
        rxSnr: -6.5,
        rxRssi: -100,
        hopStart: 3,
        hopLimit: 3,
      ),
      fix(35.2),
      now,
    );
    return log;
  }

  Future<void> show(
    WidgetTester tester,
    BastionDriveLog log, {
    Size size = const Size(400, 800),
    double textScale = 1,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final radio = MeshtasticRadioCoordinator();
    addTearDown(radio.dispose);
    await tester.pumpWidget(
      MaterialApp(
        theme: NotoryxTheme.build(Brightness.dark),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        home: DrivingView(radio: radio, log: log),
      ),
    );
    await tester.pump();
  }

  testWidgets('Stop comes first, then the numbers in large type', (
    tester,
  ) async {
    final log = await running();
    await show(tester, log);
    final stop = tester.getTopLeft(find.byKey(const ValueKey('driving-stop')));
    final readings = tester.getTopLeft(find.text('Readings'));
    expect(stop.dy, lessThan(readings.dy));
    expect(find.text('Recording: Ridge road'), findsOneWidget);
    expect(find.bySemanticsLabel('Readings: 1'), findsOneWidget);
    expect(find.bySemanticsLabel('Best SNR: -6.5 dB'), findsOneWidget);
    expect(find.bySemanticsLabel('Nodes heard: 1'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the screen is kept on only while the view is open', (
    tester,
  ) async {
    final log = await running();
    await show(tester, log);
    expect(KeepScreenOn.openCount, 1);
    await tester.pumpWidget(const SizedBox());
    expect(KeepScreenOn.openCount, 0);
  });

  testWidgets('fits on its side and at double text size', (tester) async {
    final log = await running();
    await show(tester, log, size: const Size(800, 400), textScale: 2);
    expect(tester.takeException(), isNull);
    Rect tile(String label) => tester.getRect(
      find.ancestor(of: find.text(label), matching: find.byType(Card)),
    );
    final time = tile('Time').topLeft;
    final distance = tile('Distance').topLeft;
    expect(time.dy, distance.dy, reason: 'side by side when there is room');
  });

  testWidgets('a paused drive offers Resume, disabled without a radio', (
    tester,
  ) async {
    final log = await running();
    log.pause();
    await show(tester, log);
    expect(find.text('Paused: Ridge road'), findsOneWidget);
    expect(
      tester
          .widget<FilledButton>(find.byKey(const ValueKey('driving-resume')))
          .onPressed,
      isNull,
    );
  });

  testWidgets('says so when no drive is running', (tester) async {
    final log = BastionDriveLog();
    await log.load(useDatabase: false);
    await show(tester, log);
    expect(find.text('No drive is running.'), findsOneWidget);
    expect(find.byKey(const ValueKey('driving-stop')), findsNothing);
  });
}
