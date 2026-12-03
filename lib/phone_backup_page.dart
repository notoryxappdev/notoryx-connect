import 'dart:convert';
import 'dart:io';

import 'package:file_selector/file_selector.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

import 'l10n/generated/app_localizations.dart';

import 'services/app_exit.dart';
import 'services/bastion_phone_backup.dart';
import 'services/meshtastic_connection_controller.dart';
import 'services/meshtastic_radio_coordinator.dart';
import 'theme/notoryx_tokens.dart';

Future<String> _encrypt((String, String) input) =>
    BastionPhoneBackup.encryption.encrypt(input.$1, input.$2);
Future<String> _decrypt((String, String) input) =>
    BastionPhoneBackup.encryption.decrypt(input.$1, input.$2);

/// Encrypts phone backup text off the UI thread.
Future<String> encryptPhoneBackup(String plain, String password) => compute(_encrypt, (plain, password));

/// Decrypts phone backup text off the UI thread.
Future<String> decryptPhoneBackup(String encrypted, String password) => compute(_decrypt, (encrypted, password));

/// Saves and opens backup files; faked in tests.
abstract interface class PhoneBackupFiles {
  /// Whether [saveToDevice] works here. Where it doesn't (iPhone), the share
  /// sheet's own "Save to Files" does the same job.
  bool get canSaveToDevice;

  /// Asks where to save, then writes the file there. False if cancelled.
  Future<bool> saveToDevice(String fileName, String text);

  /// Hands the file to the share sheet (Drive, email, another app).
  Future<void> save(String fileName, String text);

  /// The chosen file's text, or null if the user cancelled.
  Future<String?> open();
}

class SystemPhoneBackupFiles implements PhoneBackupFiles {
  const SystemPhoneBackupFiles();
  static const maxFileBytes = 16 * 1024 * 1024;
  static const _saveChannel = MethodChannel('notoryx/save_file');

  @override
  bool get canSaveToDevice =>
      !kIsWeb && (Platform.isAndroid || Platform.isMacOS || Platform.isWindows || Platform.isLinux);

  @override
  Future<bool> saveToDevice(String fileName, String text) async {
    if (Platform.isAndroid) {
      return await _saveChannel.invokeMethod<bool>('saveText',
          {'fileName': fileName, 'mimeType': 'application/json', 'text': text}) ?? false;
    }
    final location = await getSaveLocation(suggestedName: fileName, acceptedTypeGroups: const [
      XTypeGroup(label: 'JSON', extensions: ['json'], mimeTypes: ['application/json']),
    ]);
    if (location == null) return false;
    await File(location.path).writeAsString(text, flush: true);
    return true;
  }

  @override
  Future<void> save(String fileName, String text) async {
    await SharePlus.instance.share(ShareParams(
      files: [XFile.fromData(Uint8List.fromList(utf8.encode(text)), mimeType: 'application/json')],
      fileNameOverrides: [fileName],
      subject: 'NOTORYX Connect phone backup',
    ));
  }

  @override
  Future<String?> open() async {
    final file = await openFile();
    if (file == null) return null;
    if (await file.length() > maxFileBytes) {
      throw const FormatException('That file is too large to be a phone backup.');
    }
    return file.readAsString();
  }
}

/// Encrypted backup and restore of everything the app stores on this phone.
/// Passwords are never stored.
class PhoneBackupPage extends StatefulWidget {
  const PhoneBackupPage({super.key, required this.radio, this.files = const SystemPhoneBackupFiles(),
      this.encrypt = encryptPhoneBackup, this.decrypt = decryptPhoneBackup});
  final MeshtasticRadioCoordinator radio;
  final PhoneBackupFiles files;

  /// Encrypt and decrypt backup text with the password; tests pass quick
  /// stand-ins for the slow password hashing.
  final Future<String> Function(String plain, String password) encrypt;
  final Future<String> Function(String encrypted, String password) decrypt;
  @override
  State<PhoneBackupPage> createState() => _PhoneBackupPageState();
}

class _PhoneBackupPageState extends State<PhoneBackupPage> {
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  bool _show = false;
  bool _busy = false;
  String? _status;

  AppLocalizations get l => AppLocalizations.of(context);

  @override
  void dispose() {
    _password.clear();
    _password.dispose();
    _confirm.clear();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _run(Future<void> Function() action) async {
    setState(() { _busy = true; _status = null; });
    try {
      await action();
    } on FormatException catch (error) {
      if (mounted) setState(() => _status = error.message);
    } on StateError catch (error) {
      if (mounted) setState(() => _status = error.message);
    } catch (error) {
      if (mounted) setState(() => _status = l.pbFailed('$error'));
    } finally {
      if (mounted) {
        _password.clear();
        _confirm.clear();
        setState(() => _busy = false);
      }
    }
  }

  String _checkedPassword() {
    final password = _password.text;
    if (password.length < 12) {
      throw FormatException(l.pbShortPassword);
    }
    return password;
  }

  /// Whether [encrypted] opens with [password] and gives back [plain].
  Future<bool> _reopens(String encrypted, String password, String plain) async {
    try {
      return await widget.decrypt(encrypted, password) == plain;
    } on FormatException {
      return false;
    }
  }

  /// Encrypts a backup, then saves it to a folder ([toDevice]) or shares it.
  /// The password is typed twice, and the new file is opened again with it
  /// before it is saved, so a backup can't be locked by a typo.
  Future<void> _backup({required bool toDevice}) => _run(() async {
    final password = _checkedPassword();
    if (_confirm.text != password) throw FormatException(l.pbMismatch);
    final plain = await BastionPhoneBackup().export();
    final encrypted = await widget.encrypt(plain, password);
    if (!await _reopens(encrypted, password, plain)) throw StateError(l.pbVerifyFailed);
    final day = DateTime.now().toIso8601String().substring(0, 10);
    final name = 'notoryx-phone-backup-$day.json';
    if (toDevice) {
      final saved = await widget.files.saveToDevice(name, encrypted);
      if (saved && mounted) setState(() => _status = '${l.pbVerified} ${l.pbSaved}');
      return;
    }
    await widget.files.save(name, encrypted);
    if (mounted) {
      setState(() => _status = '${l.pbVerified} ${l.pbCreated}');
    }
  });

  Future<void> _restore() => _run(() async {
    if (widget.radio.connection.state != MeshtasticConnectionState.disconnected) {
      throw FormatException(l.pbDisconnectFirst);
    }
    final password = _checkedPassword();
    final encrypted = await widget.files.open();
    if (encrypted == null) return;
    final String plain;
    try {
      plain = await widget.decrypt(encrypted, password);
    } on FormatException catch (error) {
      // The file opened as a backup but the password didn't fit it.
      if (error.message == 'Wrong password or damaged backup.') throw FormatException(l.pbWrongPassword);
      rethrow;
    }
    final (summary, values) = BastionPhoneBackup.parse(plain);
    if (!mounted) return;
    final confirmed = await showDialog<bool>(context: context, builder: (context) => AlertDialog(
      title: Text(l.pbReplaceQ),
      content: Text(l.pbSummary(summary.exportedAt.toString().substring(0, 16), '${summary.appVersion}',
          summary.radios, summary.messages, summary.items)),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context, false), child: Text(l.commonCancel)),
        FilledButton(onPressed: () => Navigator.pop(context, true), child: Text(l.pbReplace)),
      ],
    ));
    if (confirmed != true || !mounted) return;
    await BastionPhoneBackup().restore(values);
    if (!mounted) return;
    await showDialog<void>(context: context, barrierDismissible: false, builder: (context) => AlertDialog(
      title: Text(l.pbRestored),
      content: Text(l.pbRestoredBody),
      actions: [FilledButton(onPressed: () => Navigator.pop(context), child: Text(l.pvCloseApp))],
    ));
    await closeApp();
  });

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_busy,
    child: Scaffold(
      appBar: AppBar(title: Text(l.pbTitle)),
      body: ListView(padding: const EdgeInsets.all(16).safeBottom(context), children: [
        Text(l.pbIntro),
        const SizedBox(height: 16),
        TextField(controller: _password, obscureText: !_show, enableSuggestions: false,
            autocorrect: false, enabled: !_busy,
            decoration: InputDecoration(labelText: l.pbPassword,
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(key: const Key('backup-show-password'),
                    tooltip: _show ? l.pbHidePassword : l.pbShowPassword,
                    onPressed: () => setState(() => _show = !_show),
                    icon: Icon(_show ? Icons.visibility_off : Icons.visibility)))),
        const SizedBox(height: 12),
        TextField(key: const Key('backup-confirm-password'), controller: _confirm, obscureText: !_show,
            enableSuggestions: false, autocorrect: false, enabled: !_busy,
            decoration: InputDecoration(labelText: l.pbConfirmPassword,
                border: const OutlineInputBorder())),
        const SizedBox(height: 12),
        if (widget.files.canSaveToDevice) ...[
          FilledButton.icon(key: const Key('backup-save-device'),
              onPressed: _busy ? null : () => _backup(toDevice: true),
              icon: const Icon(Icons.save_alt), label: Text(l.pbSaveToPhone)),
          const SizedBox(height: 8),
          OutlinedButton.icon(key: const Key('backup-share'),
              onPressed: _busy ? null : () => _backup(toDevice: false),
              icon: const Icon(Icons.share), label: Text(l.pbShareBackup)),
        ] else
          FilledButton.icon(key: const Key('backup-share'),
              onPressed: _busy ? null : () => _backup(toDevice: false),
              icon: const Icon(Icons.lock), label: Text(l.pbCreate)),
        const SizedBox(height: 8),
        OutlinedButton.icon(onPressed: _busy ? null : _restore,
            icon: const Icon(Icons.restore_page_outlined), label: Text(l.pbRestore)),
        if (_busy) const Padding(padding: EdgeInsets.all(16), child: Center(child: CircularProgressIndicator())),
        if (_status != null) Padding(padding: const EdgeInsets.all(16),
            child: Semantics(liveRegion: true, child: Text(_status!))),
      ]),
    ),
  );
}
