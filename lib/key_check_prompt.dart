import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'l10n/generated/app_localizations.dart';
import 'services/bastion_key_verification.dart';
import 'services/meshtastic_radio_coordinator.dart';
import 'theme/notoryx_tokens.dart';

/// Shows each step of a key check as it arrives, on whatever screen is open.
///
/// The other person can start a check at any time, so their prompts come
/// unasked. One dialog stays up for the whole check and changes with
/// [BastionKeyVerification.step]; it closes when the check is over.
class KeyCheckPrompt extends StatefulWidget {
  const KeyCheckPrompt({super.key, required this.radio, required this.child});
  final MeshtasticRadioCoordinator radio;
  final Widget child;

  @override
  State<KeyCheckPrompt> createState() => _KeyCheckPromptState();
}

class _KeyCheckPromptState extends State<KeyCheckPrompt> {
  BastionKeyVerification? _check;
  BuildContext? _dialog;

  @override
  void initState() {
    super.initState();
    _follow(widget.radio.keyVerification);
  }

  @override
  void didUpdateWidget(KeyCheckPrompt old) {
    super.didUpdateWidget(old);
    if (old.radio != widget.radio) _follow(widget.radio.keyVerification);
  }

  void _follow(BastionKeyVerification check) {
    _check?.removeListener(_changed);
    _check = check..addListener(_changed);
  }

  @override
  void dispose() {
    _check?.removeListener(_changed);
    super.dispose();
  }

  void _changed() {
    final step = _check!.step;
    if (step is KeyCheckIdle) {
      final dialog = _dialog;
      _dialog = null;
      if (dialog != null && dialog.mounted) Navigator.of(dialog).pop();
      return;
    }
    if (_dialog != null || !mounted) return;
    // A prompt is a cue to look at the phone.
    HapticFeedback.mediumImpact();
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        _dialog = dialogContext;
        return PopScope(
          canPop: false,
          child: KeyCheckDialog(check: _check!, nameOf: widget.radio.nodeName),
        );
      },
    ).whenComplete(() => _dialog = null);
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// The key check dialog's content for the current step.
class KeyCheckDialog extends StatefulWidget {
  const KeyCheckDialog({super.key, required this.check, required this.nameOf});
  final BastionKeyVerification check;
  final String Function(int nodeNum) nameOf;

  @override
  State<KeyCheckDialog> createState() => _KeyCheckDialogState();
}

class _KeyCheckDialogState extends State<KeyCheckDialog> {
  final _number = TextEditingController();
  String? _problem;
  bool _sending = false;

  @override
  void dispose() {
    _number.dispose();
    super.dispose();
  }

  Future<void> _do(Future<void> Function() action) async {
    setState(() {
      _sending = true;
      _problem = null;
    });
    try {
      await action();
    } on FormatException {
      if (mounted) setState(() => _problem = AppLocalizations.of(context).kvNumberHelp);
    } catch (_) {
      if (mounted) setState(() => _problem = AppLocalizations.of(context).kvSendFailed);
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  Widget _big(BuildContext context, String text, String spoken) => Semantics(
        label: spoken,
        liveRegion: true,
        child: ExcludeSemantics(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: NxSpace.md),
            child: SelectableText(
              text,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontFamily: 'monospace',
                    fontFeatures: const [FontFeature.tabularFigures()],
                    letterSpacing: 2,
                  ),
            ),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: widget.check,
        builder: (context, _) {
          final l = AppLocalizations.of(context);
          final check = widget.check;
          final step = check.step;
          final cancel = TextButton(
            onPressed: _sending ? null : () => check.cancel(),
            child: Text(l.commonCancel),
          );
          final (String title, List<Widget> body, List<Widget> actions) = switch (step) {
            KeyCheckIdle() => ('', const <Widget>[], const <Widget>[]),
            KeyCheckWaiting(:final nodeNum) => (
                l.kvTitle(nodeNum == 0 ? l.kvThem : widget.nameOf(nodeNum)),
                [
                  const Padding(
                    padding: EdgeInsets.only(bottom: NxSpace.md),
                    child: LinearProgressIndicator(),
                  ),
                  Text(l.kvWaiting),
                ],
                [cancel],
              ),
            KeyCheckShowNumber(:final name, :final spoken) => (
                l.kvTitle(name),
                [Text(l.kvTellNumber(name)), _big(context, spoken, spoken), Text(l.kvNotOverMesh)],
                [cancel],
              ),
            KeyCheckAskNumber(:final name) => (
                l.kvTitle(name),
                [
                  Text(l.kvAskNumber(name)),
                  const SizedBox(height: NxSpace.sm),
                  TextField(
                    key: const Key('key-check-number'),
                    controller: _number,
                    autofocus: true,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9 ]'))],
                    decoration: InputDecoration(labelText: l.kvNumberLabel, errorText: _problem),
                    onSubmitted: (_) => _do(() => check.provideNumber(_number.text)),
                  ),
                ],
                [
                  cancel,
                  FilledButton(
                    key: const Key('key-check-send'),
                    onPressed: _sending ? null : () => _do(() => check.provideNumber(_number.text)),
                    child: Text(l.kvSend),
                  ),
                ],
              ),
            KeyCheckCompare(:final name, :final code) => (
                l.kvCompareTitle,
                [Text(l.kvCompare(name)), _big(context, code, code.split('').join(' '))],
                [
                  TextButton(
                    key: const Key('key-check-differ'),
                    onPressed: _sending ? null : () => _do(() => check.confirm(same: false)),
                    child: Text(l.kvDiffer),
                  ),
                  FilledButton(
                    key: const Key('key-check-match'),
                    onPressed: _sending ? null : () => _do(() => check.confirm(same: true)),
                    child: Text(l.kvMatch),
                  ),
                ],
              ),
            KeyCheckDone(:final verified, :final name, :final noAnswer) => (
                verified ? l.kvVerifiedTitle : l.kvNotVerifiedTitle,
                [
                  Text(verified
                      ? l.kvVerified(name ?? l.kvThem)
                      : noAnswer
                          ? l.kvNoAnswer
                          : l.kvNotVerified),
                ],
                [
                  FilledButton(
                    key: const Key('key-check-done'),
                    onPressed: check.dismiss,
                    child: Text(l.kvOk),
                  ),
                ],
              ),
          };
          return AlertDialog(
            icon: Icon(
              step is KeyCheckDone && step.verified ? Icons.verified_user_outlined : Icons.key_outlined,
            ),
            title: Text(title),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ...body,
                  if (_problem != null && step is! KeyCheckAskNumber)
                    Padding(
                      padding: const EdgeInsets.only(top: NxSpace.sm),
                      child: Text(_problem!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
                    ),
                ],
              ),
            ),
            actions: actions,
          );
        },
      );
}
