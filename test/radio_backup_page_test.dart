import 'package:bastion/radio_backup_page.dart';
import 'package:bastion/services/meshtastic_radio_coordinator.dart';
import 'package:bastion/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('backup requires a strong password before reading radio settings', (tester) async {
    final radio = MeshtasticRadioCoordinator();
    addTearDown(radio.dispose);
    await tester.pumpWidget(MaterialApp(localizationsDelegates: AppLocalizations.localizationsDelegates, supportedLocales: AppLocalizations.supportedLocales, home: RadioBackupPage(radio: radio)));
    await tester.enterText(find.widgetWithText(TextField, 'Backup password (at least 12 characters)'), 'short');
    await tester.tap(find.text('Create encrypted backup'));
    await tester.pumpAndSettle();
    expect(find.text('Use at least 12 characters for the backup password.'), findsOneWidget);
    final password = tester.widget<TextField>(find.widgetWithText(TextField, 'Backup password (at least 12 characters)'));
    expect(password.controller!.text, isEmpty);
  });

  testWidgets('restoring with an empty box asks for the backup instead of a parser error', (tester) async {
    tester.view.physicalSize = const Size(390, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final radio = MeshtasticRadioCoordinator();
    addTearDown(radio.dispose);
    await tester.pumpWidget(MaterialApp(localizationsDelegates: AppLocalizations.localizationsDelegates, supportedLocales: AppLocalizations.supportedLocales, home: RadioBackupPage(radio: radio)));
    await tester.enterText(find.widgetWithText(TextField, 'Backup password (at least 12 characters)'), 'correct horse battery');
    await tester.ensureVisible(find.text('Review and restore'));
    await tester.tap(find.text('Review and restore'));
    await tester.pumpAndSettle();
    expect(find.text('Paste the saved encrypted backup into the box first.'), findsOneWidget);
    expect(find.textContaining('Unexpected end of input'), findsNothing);
  });
}
