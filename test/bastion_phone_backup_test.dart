import 'dart:convert';

import 'package:bastion/phone_backup_page.dart';
import 'package:bastion/privacy_page.dart';
import 'package:bastion/services/bastion_encrypted_backup.dart';
import 'package:bastion/services/bastion_message_archive.dart';
import 'package:bastion/services/bastion_phone_backup.dart';
import 'package:bastion/services/meshtastic_radio_coordinator.dart';
import 'package:bastion/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

final class FlakyStore extends InMemorySharedPreferencesAsync {
  FlakyStore() : super.empty();
  String? failWriteKey;
  @override
  Future<bool> setString(String key, String value, SharedPreferencesOptions options) async {
    if (key == failWriteKey) throw StateError('disk full');
    return super.setString(key, value, options);
  }
}

class _Files implements PhoneBackupFiles {
  _Files({this.canSaveToDevice = true, this.pickFolder = true});
  @override final bool canSaveToDevice;
  final bool pickFolder;
  String? saved;
  String? savedName;
  String? shared;
  String? toOpen;
  @override Future<bool> saveToDevice(String fileName, String text) async {
    if (!pickFolder) return false;
    savedName = fileName;
    saved = text;
    return true;
  }
  @override Future<void> save(String fileName, String text) async => shared = text;
  @override Future<String?> open() async => toOpen;
}

/// Stand-ins for the slow password hashing; the real encryption has its own tests.
Future<String> _fakeEncrypt(String plain, String password) async => jsonEncode(['sealed', password, plain]);
Future<String> _fakeDecrypt(String encrypted, String password) async {
  final parts = jsonDecode(encrypted) as List;
  if (parts[1] != password) throw const FormatException('Wrong password or damaged backup.');
  return parts[2] as String;
}

Widget _page(MeshtasticRadioCoordinator radio, PhoneBackupFiles files,
        {Future<String> Function(String, String) encrypt = _fakeEncrypt}) => MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: PhoneBackupPage(radio: radio, files: files, encrypt: encrypt, decrypt: _fakeDecrypt));

final _passwordField = find.widgetWithText(TextField, 'Backup password (at least 12 characters)');
final _confirmField = find.byKey(const Key('backup-confirm-password'));

Future<void> _type(WidgetTester tester, String password, [String? again]) async {
  await tester.enterText(_passwordField, password);
  await tester.enterText(_confirmField, again ?? password);
}

/// Lets the backup export (real async storage) finish, then the page update.
Future<void> _settle(WidgetTester tester, bool Function() done) async {
  await tester.runAsync(() async {
    for (var i = 0; i < 100 && !done(); i++) {
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }
  });
  await tester.pumpAndSettle();
}

void main() {
  late FlakyStore store;
  late SharedPreferencesAsync prefs;

  setUp(() {
    store = FlakyStore();
    SharedPreferencesAsyncPlatform.instance = store;
    prefs = SharedPreferencesAsync();
  });

  Future<void> seed() async {
    await prefs.setString(BastionMessageArchive.radioKey(0xA1), jsonEncode({
      'messages': [{'text': 'a'}, {'text': 'b'}], 'pending': []}));
    await prefs.setString('bastion.nodevault.annotations.v1', '{"7":{"favorite":true,"note":"gate"}}');
    await prefs.setInt('bastion.comms.last_radio', 0xA1);
    await prefs.setBool('bastion.low_power_mode', true);
    await prefs.setString('other.app.key', 'not ours');
  }

  test('round trip restores every app item exactly and nothing else', () async {
    await seed();
    final plain = await BastionPhoneBackup().export(now: DateTime.utc(2026, 10, 21, 15));
    final (summary, values) = BastionPhoneBackup.parse(plain);
    expect(summary.radios, 1);
    expect(summary.messages, 2);
    expect(summary.items, 4, reason: 'only bastion.* keys');
    expect(values.containsKey('other.app.key'), isFalse);

    await prefs.setBool('bastion.low_power_mode', false);
    await prefs.setString('bastion.waypoints', 'added after backup');
    await BastionPhoneBackup().restore(values);

    expect(await prefs.getBool('bastion.low_power_mode'), isTrue);
    expect(await prefs.getInt('bastion.comms.last_radio'), 0xA1);
    expect(await prefs.getString('bastion.waypoints'), isNull, reason: 'replace, not merge');
    expect(await prefs.getString('other.app.key'), 'not ours');
    expect(await BastionPhoneBackup().export(now: DateTime.utc(2026, 10, 21, 15)), plain);
  });

  test('refuses newer, foreign and damaged backups before changing anything', () {
    Map<String, Object?> doc({Object? version = 1, Map<String, Object?>? entries}) => {
      'format': BastionPhoneBackup.format, 'formatVersion': version,
      'exportedAtUtc': '2026-10-21T15:00:00Z', 'entries': entries ?? {}};
    expect(() => BastionPhoneBackup.parse(jsonEncode(doc(version: 2))),
        throwsA(isA<FormatException>().having((e) => e.message, 'message', contains('newer version'))));
    expect(() => BastionPhoneBackup.parse('{"format":"bastion-radio-settings"}'), throwsFormatException);
    expect(() => BastionPhoneBackup.parse('not json'), throwsFormatException);
    expect(() => BastionPhoneBackup.parse(jsonEncode(doc(entries: {'other.key': {'type': 'string', 'value': 'x'}}))),
        throwsFormatException);
    expect(() => BastionPhoneBackup.parse(jsonEncode(doc(entries: {'bastion.theme': {'type': 'int', 'value': 'dark'}}))),
        throwsFormatException);
  });

  test('a failed write puts the previous phone data back', () async {
    await seed();
    final (_, values) = BastionPhoneBackup.parse(await BastionPhoneBackup().export());
    final restoreValues = {...values, 'bastion.waypoints': 'from backup'};
    await prefs.setBool('bastion.low_power_mode', false);
    await prefs.setString('bastion.theme', 'light');
    store.failWriteKey = 'bastion.waypoints';

    await expectLater(BastionPhoneBackup().restore(restoreValues),
        throwsA(isA<StateError>().having((e) => e.message, 'message', contains('previous phone data was put back'))));
    expect(await prefs.getBool('bastion.low_power_mode'), isFalse);
    expect(await prefs.getString('bastion.theme'), 'light');
    expect(await prefs.getString('bastion.waypoints'), isNull);
  });

  test('phone and radio backups cannot be swapped', () async {
    const password = 'correct horse battery';
    final phone = await BastionPhoneBackup.encryption.encrypt('{}', password);
    await expectLater(const BastionEncryptedBackup().decrypt(phone, password), throwsFormatException);
    final radio = await const BastionEncryptedBackup().encrypt('{}', password);
    await expectLater(BastionPhoneBackup.encryption.decrypt(radio, password), throwsFormatException);
  }, timeout: const Timeout(Duration(minutes: 3)));

  testWidgets('Save backup to phone writes the encrypted file to a chosen folder', (tester) async {
    await seed();
    final radio = MeshtasticRadioCoordinator();
    addTearDown(radio.dispose);
    final files = _Files();
    await tester.pumpWidget(_page(radio, files));
    expect(find.byKey(const Key('backup-save-device')), findsOneWidget);
    expect(find.text('Share backup file'), findsOneWidget);

    await _type(tester, 'correct horse battery');
    await tester.tap(find.text('Save backup to phone'));
    await tester.pump();
    await _settle(tester, () => files.saved != null);

    expect(files.savedName, matches(RegExp(r'^notoryx-phone-backup-\d{4}-\d{2}-\d{2}\.json$')));
    expect(files.shared, isNull, reason: 'saving does not open the share sheet');
    expect(await _fakeDecrypt(files.saved!, 'correct horse battery'), contains('gate'),
        reason: 'what is saved is the encrypted backup');
    expect(find.textContaining('Checked: this file opens with your password.'), findsOneWidget);
    expect(find.textContaining('Backup saved.'), findsOneWidget);
    for (final field in [_passwordField, _confirmField]) {
      expect(tester.widget<TextField>(field).controller!.text, isEmpty, reason: 'passwords are cleared after use');
    }
  });

  testWidgets('phones that cannot save to a folder only offer sharing', (tester) async {
    final radio = MeshtasticRadioCoordinator();
    addTearDown(radio.dispose);
    await tester.pumpWidget(_page(radio, _Files(canSaveToDevice: false)));
    expect(find.byKey(const Key('backup-save-device')), findsNothing);
    expect(find.text('Create backup file'), findsOneWidget);
  });

  testWidgets('a cancelled save says nothing and shares nothing', (tester) async {
    await seed();
    final radio = MeshtasticRadioCoordinator();
    addTearDown(radio.dispose);
    final files = _Files(pickFolder: false);
    await tester.pumpWidget(_page(radio, files));
    await _type(tester, 'short');
    await tester.tap(find.text('Save backup to phone'));
    await tester.pumpAndSettle();
    expect(find.text('Use at least 12 characters for the backup password.'), findsOneWidget);

    await _type(tester, 'correct horse battery');
    await tester.tap(find.text('Save backup to phone'));
    await tester.pump();
    await _settle(tester, () => find.byType(CircularProgressIndicator).evaluate().isEmpty);
    expect(files.saved, isNull);
    expect(files.shared, isNull);
    expect(find.textContaining('Backup saved.'), findsNothing);
    expect(find.text('Use at least 12 characters for the backup password.'), findsNothing,
        reason: 'the old message is cleared');
  });

  testWidgets('a backup needs the password typed twice the same', (tester) async {
    await seed();
    final radio = MeshtasticRadioCoordinator();
    addTearDown(radio.dispose);
    final files = _Files();
    await tester.pumpWidget(_page(radio, files));
    await _type(tester, 'correct horse battery', 'Correct horse battery');
    await tester.tap(find.text('Save backup to phone'));
    await tester.pumpAndSettle();
    expect(find.textContaining("The two passwords don't match."), findsOneWidget);
    expect(files.saved, isNull);
  });

  testWidgets('a backup that does not reopen with its password is not saved', (tester) async {
    await seed();
    final radio = MeshtasticRadioCoordinator();
    addTearDown(radio.dispose);
    final files = _Files();
    await tester.pumpWidget(_page(radio, files,
        encrypt: (plain, password) async => jsonEncode(['sealed', '$password!', plain])));
    await _type(tester, 'correct horse battery');
    await tester.tap(find.text('Save backup to phone'));
    await tester.pump();
    await _settle(tester, () => find.byType(CircularProgressIndicator).evaluate().isEmpty);
    expect(files.saved, isNull);
    expect(files.shared, isNull);
    expect(find.textContaining('did not open with this password'), findsOneWidget);
  });

  testWidgets('the eye shows and hides both password fields', (tester) async {
    final radio = MeshtasticRadioCoordinator();
    addTearDown(radio.dispose);
    await tester.pumpWidget(_page(radio, _Files()));
    bool hidden(Finder f) => tester.widget<EditableText>(find.descendant(of: f, matching: find.byType(EditableText))).obscureText;
    expect(hidden(_passwordField), isTrue);
    expect(hidden(_confirmField), isTrue);
    await tester.tap(find.byTooltip('Show password'));
    await tester.pump();
    expect(hidden(_passwordField), isFalse);
    expect(hidden(_confirmField), isFalse);
    expect(find.byTooltip('Hide password'), findsOneWidget);
  });

  testWidgets('a wrong restore password explains what to check and keeps the file', (tester) async {
    final radio = MeshtasticRadioCoordinator();
    addTearDown(radio.dispose);
    final files = _Files()..toOpen = await _fakeEncrypt('{}', 'correct horse battery');
    await tester.pumpWidget(_page(radio, files));
    await tester.enterText(_passwordField, 'Correct horse battery');
    await tester.tap(find.text('Restore from file'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Check capitals, spaces'), findsOneWidget);
    expect(find.textContaining('The backup file is unchanged.'), findsOneWidget);
  });

  testWidgets('restore is refused while a radio is connected', (tester) async {
    final radio = MeshtasticRadioCoordinator();
    addTearDown(radio.dispose);
    radio.connection.beginConnect('Field Radio');
    final files = _Files()..toOpen = 'unused';
    await tester.pumpWidget(_page(radio, files));
    await tester.enterText(_passwordField, 'correct horse battery');
    await tester.tap(find.text('Restore from file'));
    await tester.pumpAndSettle();
    expect(find.text('Disconnect the radio before restoring phone data.'), findsOneWidget);
  });

  test('erase removes chats only, or every app item, never other apps', () async {
    await seed();
    expect(await BastionPhoneBackup().erase(everything: false), 2, reason: 'archive and last-radio pointer');
    expect(await prefs.getString(BastionMessageArchive.radioKey(0xA1)), isNull);
    expect(await prefs.getInt('bastion.comms.last_radio'), isNull);
    expect(await prefs.getBool('bastion.low_power_mode'), isTrue);
    expect(await BastionPhoneBackup().erase(everything: true), 2);
    expect((await prefs.getKeys()).where((k) => k.startsWith('bastion.')), isEmpty);
    expect(await prefs.getString('other.app.key'), 'not ours');
  });

  testWidgets('privacy page refuses to delete while a radio is connected', (tester) async {
    await seed();
    final radio = MeshtasticRadioCoordinator();
    addTearDown(radio.dispose);
    radio.connection.beginConnect('Field Radio');
    await tester.pumpWidget(MaterialApp(localizationsDelegates: AppLocalizations.localizationsDelegates, supportedLocales: AppLocalizations.supportedLocales, home: PrivacyPage(radio: radio)));
    await tester.scrollUntilVisible(find.text('Sent off this phone'), 200, scrollable: find.byType(Scrollable).first);
    expect(find.text('Sent off this phone'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Delete all phone data'), 200, scrollable: find.byType(Scrollable).first);
    await tester.ensureVisible(find.text('Delete all phone data'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete all phone data'));
    await tester.pumpAndSettle();
    // The answer appears under the buttons, at the end of the page.
    await tester.scrollUntilVisible(find.text('Disconnect the radio before deleting phone data.'), 200,
        scrollable: find.byType(Scrollable).first);
    expect(find.text('Disconnect the radio before deleting phone data.'), findsOneWidget);
    expect(await prefs.getBool('bastion.low_power_mode'), isTrue);
  });
}
