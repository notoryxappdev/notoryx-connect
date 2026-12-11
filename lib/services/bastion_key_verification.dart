import 'dart:async';

import 'package:fixnum/fixnum.dart';
import 'package:flutter/foundation.dart';

import '../generated/meshtastic/admin.pb.dart'
    show KeyVerificationAdmin, KeyVerificationAdmin_MessageType;
import '../generated/meshtastic/mesh.pb.dart'
    show ClientNotification, ClientNotification_PayloadVariant;

/// Where a key check with another node stands.
sealed class KeyCheckStep {
  const KeyCheckStep();
}

/// Nothing going on.
class KeyCheckIdle extends KeyCheckStep {
  const KeyCheckIdle();
}

/// This phone asked to check [nodeNum]'s key; waiting for their radio.
class KeyCheckWaiting extends KeyCheckStep {
  const KeyCheckWaiting(this.nodeNum);
  final int nodeNum;
}

/// Read [number] out to [name] (in person, by phone, by text). They type it
/// on their side.
class KeyCheckShowNumber extends KeyCheckStep {
  const KeyCheckShowNumber({required this.nonce, required this.name, required this.number});
  final Int64 nonce;
  final String name;
  final int number;

  /// "123 456", as people read it out.
  String get spoken => KeyCheckShowNumber.format(number);

  static String format(int number) {
    final digits = number.toString().padLeft(6, '0');
    return '${digits.substring(0, digits.length - 3)} ${digits.substring(digits.length - 3)}';
  }
}

/// Type the number [name] reads out from their screen.
class KeyCheckAskNumber extends KeyCheckStep {
  const KeyCheckAskNumber({required this.nonce, required this.name});
  final Int64 nonce;
  final String name;
}

/// Both phones show [code]; if they match, the keys are the real ones.
class KeyCheckCompare extends KeyCheckStep {
  const KeyCheckCompare({required this.nonce, required this.name, required this.code});
  final Int64 nonce;
  final String name;
  final String code;
}

/// The check ended: [verified] when both sides confirmed the same code.
class KeyCheckDone extends KeyCheckStep {
  const KeyCheckDone({required this.verified, this.name, this.noAnswer = false});
  final bool verified;
  final String? name;

  /// The other radio never answered.
  final bool noAnswer;
}

/// Runs the firmware's key verification with another node.
///
/// The radio does the cryptography. It sends this phone a prompt at each
/// step (read out a number, type their number, compare a code) and the
/// phone answers with an admin message. Either side can start; the other
/// side's prompts arrive unasked, so [step] can change at any time.
///
/// When both people confirm the same code, the radio marks the node's key
/// as checked by hand, and so does [verified] for this session.
class BastionKeyVerification extends ChangeNotifier {
  BastionKeyVerification({
    required Future<void> Function(KeyVerificationAdmin message) send,
    this.answerTimeout = const Duration(seconds: 90),
  }) : _send = send;

  final Future<void> Function(KeyVerificationAdmin message) _send;

  /// How long to wait for the other radio before giving up.
  final Duration answerTimeout;

  KeyCheckStep _step = const KeyCheckIdle();
  KeyCheckStep get step => _step;

  final Set<int> _verified = {};
  int? _checking;
  Timer? _timer;

  /// Nodes whose key was confirmed on this phone since the app started.
  /// The radio keeps its own record, which arrives with the node list.
  bool verified(int nodeNum) => _verified.contains(nodeNum);

  /// Asks [nodeNum]'s radio to start a check. Their person must be at hand.
  Future<void> start(int nodeNum) async {
    _checking = nodeNum;
    _set(KeyCheckWaiting(nodeNum));
    _timer?.cancel();
    _timer = Timer(answerTimeout, () {
      if (_step is KeyCheckWaiting) _set(const KeyCheckDone(verified: false, noAnswer: true));
    });
    try {
      await _send(KeyVerificationAdmin(
        messageType: KeyVerificationAdmin_MessageType.INITIATE_VERIFICATION,
        remoteNodenum: nodeNum,
      ));
    } catch (_) {
      _end(const KeyCheckIdle());
      rethrow;
    }
  }

  /// Takes a key verification prompt from the radio. Returns false for any
  /// other notification, which the caller handles as before.
  bool handle(ClientNotification n) {
    switch (n.whichPayloadVariant()) {
      case ClientNotification_PayloadVariant.keyVerificationNumberInform:
        final p = n.keyVerificationNumberInform;
        _timer?.cancel();
        _set(KeyCheckShowNumber(nonce: p.nonce, name: p.remoteLongname, number: p.securityNumber));
        return true;
      case ClientNotification_PayloadVariant.keyVerificationNumberRequest:
        final p = n.keyVerificationNumberRequest;
        _timer?.cancel();
        _set(KeyCheckAskNumber(nonce: p.nonce, name: p.remoteLongname));
        return true;
      case ClientNotification_PayloadVariant.keyVerificationFinal:
        final p = n.keyVerificationFinal;
        _timer?.cancel();
        _set(KeyCheckCompare(nonce: p.nonce, name: p.remoteLongname, code: p.verificationCharacters));
        return true;
      default:
        return false;
    }
  }

  /// Sends the number the other person read out. Spaces are ignored.
  /// Throws a [FormatException] for anything but 1 to 6 digits.
  Future<void> provideNumber(String typed) async {
    final step = _step;
    if (step is! KeyCheckAskNumber) return;
    final digits = typed.replaceAll(RegExp(r'\s'), '');
    if (!RegExp(r'^\d{1,6}$').hasMatch(digits)) {
      throw const FormatException('Type the 6 digit number.');
    }
    await _send(KeyVerificationAdmin(
      messageType: KeyVerificationAdmin_MessageType.PROVIDE_SECURITY_NUMBER,
      nonce: step.nonce,
      securityNumber: int.parse(digits),
    ));
    _set(KeyCheckWaiting(_checking ?? 0));
    _timer?.cancel();
    _timer = Timer(answerTimeout, () {
      if (_step is KeyCheckWaiting) _set(const KeyCheckDone(verified: false, noAnswer: true));
    });
  }

  /// Answers the code comparison: [same] when both screens show the same code.
  Future<void> confirm({required bool same}) async {
    final step = _step;
    if (step is! KeyCheckCompare) return;
    await _send(KeyVerificationAdmin(
      messageType: same
          ? KeyVerificationAdmin_MessageType.DO_VERIFY
          : KeyVerificationAdmin_MessageType.DO_NOT_VERIFY,
      nonce: step.nonce,
    ));
    if (same && _checking != null) _verified.add(_checking!);
    _end(KeyCheckDone(verified: same, name: step.name));
  }

  /// Stops the check at any step. The radio is told when it is waiting on us.
  Future<void> cancel() async {
    final nonce = switch (_step) {
      KeyCheckShowNumber(:final nonce) || KeyCheckAskNumber(:final nonce) || KeyCheckCompare(:final nonce) => nonce,
      _ => null,
    };
    _end(const KeyCheckIdle());
    if (nonce == null) return;
    try {
      await _send(KeyVerificationAdmin(
        messageType: KeyVerificationAdmin_MessageType.DO_NOT_VERIFY,
        nonce: nonce,
      ));
    } catch (_) {
      // The link is gone; the radio drops the check on its own.
    }
  }

  /// Clears a finished check once its result has been shown.
  void dismiss() {
    if (_step is KeyCheckDone) _end(const KeyCheckIdle());
  }

  /// The link ended: any check in progress is over.
  void linkClosed() {
    if (_step is! KeyCheckIdle) _end(const KeyCheckIdle());
  }

  void _end(KeyCheckStep step) {
    _timer?.cancel();
    _timer = null;
    _checking = null;
    _set(step);
  }

  void _set(KeyCheckStep step) {
    _step = step;
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
