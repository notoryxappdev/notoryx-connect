import 'package:bastion/generated/meshtastic/admin.pb.dart';
import 'package:bastion/generated/meshtastic/mesh.pb.dart' as pb;
import 'package:bastion/key_check_prompt.dart';
import 'package:bastion/l10n/generated/app_localizations.dart';
import 'package:bastion/services/bastion_key_verification.dart';
import 'package:bastion/services/meshtastic_node_database.dart';
import 'package:fake_async/fake_async.dart';
import 'package:fixnum/fixnum.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

pb.ClientNotification _inform(int number) => pb.ClientNotification(
      keyVerificationNumberInform: pb.KeyVerificationNumberInform(
        nonce: Int64(7), remoteLongname: 'Test Node A', securityNumber: number));
pb.ClientNotification _request() => pb.ClientNotification(
      keyVerificationNumberRequest: pb.KeyVerificationNumberRequest(nonce: Int64(7), remoteLongname: 'Test Node A'));
pb.ClientNotification _final() => pb.ClientNotification(
      keyVerificationFinal: pb.KeyVerificationFinal(
        nonce: Int64(7), remoteLongname: 'Test Node A', verificationCharacters: 'QWERTY12', isSender: true));

void main() {
  group('key check steps', () {
    late List<KeyVerificationAdmin> sent;
    late BastionKeyVerification check;
    setUp(() {
      sent = [];
      check = BastionKeyVerification(send: (m) async => sent.add(m));
    });

    test('the one who starts types the number, then both compare codes', () async {
      await check.start(0x1234);
      expect(sent.single.messageType, KeyVerificationAdmin_MessageType.INITIATE_VERIFICATION);
      expect(sent.single.remoteNodenum, 0x1234);
      expect(check.step, isA<KeyCheckWaiting>());

      expect(check.handle(_request()), isTrue);
      expect((check.step as KeyCheckAskNumber).name, 'Test Node A');

      await expectLater(check.provideNumber('12a'), throwsFormatException);
      expect(sent, hasLength(1), reason: 'nothing sent for a bad number');
      await check.provideNumber(' 012 345 ');
      expect(sent.last.messageType, KeyVerificationAdmin_MessageType.PROVIDE_SECURITY_NUMBER);
      expect(sent.last.nonce, Int64(7));
      expect(sent.last.securityNumber, 12345);

      check.handle(_final());
      expect((check.step as KeyCheckCompare).code, 'QWERTY12');
      await check.confirm(same: true);
      expect(sent.last.messageType, KeyVerificationAdmin_MessageType.DO_VERIFY);
      expect(sent.last.nonce, Int64(7));
      expect(check.verified(0x1234), isTrue);
      expect((check.step as KeyCheckDone).verified, isTrue);

      check.dismiss();
      expect(check.step, isA<KeyCheckIdle>());
    });

    test('the other side is shown a number, unasked', () {
      expect(check.handle(_inform(12345)), isTrue);
      final step = check.step as KeyCheckShowNumber;
      expect(step.spoken, '012 345');
      expect(sent, isEmpty);
    });

    test('codes that differ are refused and nothing is marked', () async {
      await check.start(9);
      check.handle(_final());
      await check.confirm(same: false);
      expect(sent.last.messageType, KeyVerificationAdmin_MessageType.DO_NOT_VERIFY);
      expect(check.verified(9), isFalse);
      expect((check.step as KeyCheckDone).verified, isFalse);
    });

    test('cancel tells the radio when it is waiting on this phone', () async {
      check.handle(_request());
      await check.cancel();
      expect(sent.single.messageType, KeyVerificationAdmin_MessageType.DO_NOT_VERIFY);
      expect(check.step, isA<KeyCheckIdle>());
    });

    test('no answer from their radio ends the check', () {
      fakeAsync((async) {
        check.start(9);
        async.elapse(const Duration(seconds: 91));
        final step = check.step as KeyCheckDone;
        expect(step.verified, isFalse);
        expect(step.noAnswer, isTrue);
      });
    });

    test('other notifications are left alone; a lost link ends the check', () async {
      expect(check.handle(pb.ClientNotification(message: 'hello')), isFalse);
      check.handle(_request());
      check.linkClosed();
      expect(check.step, isA<KeyCheckIdle>());
    });

    test('a send that fails leaves no check hanging', () async {
      final failing = BastionKeyVerification(send: (_) async => throw StateError('not connected'));
      await expectLater(failing.start(9), throwsStateError);
      expect(failing.step, isA<KeyCheckIdle>());
    });
  });

  test("the radio's verified flag reaches the node", () {
    expect(MeshtasticNodeInfoCodec.fromProto(pb.NodeInfo(num: 5, isKeyManuallyVerified: true)).keyVerified, isTrue);
    expect(MeshtasticNodeInfoCodec.fromProto(pb.NodeInfo(num: 6)).keyVerified, isFalse);
  });

  testWidgets('the dialog walks through typing the number and comparing, at large text', (tester) async {
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final sent = <KeyVerificationAdmin>[];
    final check = BastionKeyVerification(send: (m) async => sent.add(m));
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(2)), child: child!),
      home: Scaffold(body: KeyCheckDialog(check: check, nameOf: (_) => 'Test Node A')),
    ));

    check.handle(_request());
    await tester.pump();
    expect(find.textContaining('Test Node A sees a 6 digit number'), findsOneWidget);
    await tester.enterText(find.byKey(const Key('key-check-number')), '123456');
    await tester.tap(find.byKey(const Key('key-check-send')));
    await tester.pump();
    expect(sent.last.securityNumber, 123456);

    check.handle(_final());
    await tester.pump();
    expect(find.text('QWERTY12'), findsOneWidget);
    await tester.tap(find.byKey(const Key('key-check-match')));
    await tester.pump();
    expect(sent.last.messageType, KeyVerificationAdmin_MessageType.DO_VERIFY);
    expect(find.text('Key verified'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
