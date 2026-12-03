import 'dart:convert';

import 'package:bastion/main.dart';
import 'package:bastion/services/bastion_chat_message.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

BastionChatMessage _dm(int id, String text, BastionDeliveryState state, {int? failure, bool heard = false}) =>
    BastionChatMessage(
      packetId: id,
      from: 1,
      to: 0x55,
      channel: 0,
      text: text,
      timestamp: DateTime.now().subtract(const Duration(minutes: 2)),
      direction: BastionMessageDirection.outgoing,
      deliveryState: state,
      failureCode: failure,
      heardByMesh: heard,
    );

void main() {
  setUp(() => SharedPreferencesAsyncPlatform.instance = InMemorySharedPreferencesAsync.empty());

  testWidgets('a failed direct message says why and what to do', (tester) async {
    tester.view.physicalSize = const Size(1000, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await SharedPreferencesAsync().setString('bastion.comms.archive.v1', jsonEncode({
      'messages': [
        _dm(7, 'no key here', BastionDeliveryState.failed, failure: 39).toJson(),
        _dm(8, 'old failure', BastionDeliveryState.failed).toJson(),
      ],
      'pending': [],
    }));
    await tester.pumpWidget(const BastionApp());
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.chat_bubble_outline).last);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('conversation-dm85')));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('chat-failure-7')), findsOneWidget);
    expect(find.textContaining("doesn't have their key yet"), findsOneWidget);
    // Saved before this build: failed, with no reason to show.
    expect(find.byKey(const ValueKey('chat-failure-8')), findsNothing);
    expect(find.text('Not delivered'), findsNWidgets(2));
  });

  testWidgets('a message another radio repeated says heard by mesh', (tester) async {
    tester.view.physicalSize = const Size(1000, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await SharedPreferencesAsync().setString('bastion.comms.archive.v1', jsonEncode({
      'messages': [
        _dm(7, 'repeated', BastionDeliveryState.sent, heard: true).toJson(),
        _dm(8, 'just sent', BastionDeliveryState.sent).toJson(),
      ],
      'pending': [],
    }));
    await tester.pumpWidget(const BastionApp());
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.chat_bubble_outline).last);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('conversation-dm85')));
    await tester.pumpAndSettle();

    expect(find.text('Heard by mesh'), findsOneWidget);
    expect(find.byIcon(Icons.cell_tower), findsOneWidget);
    expect(find.text('Sent'), findsOneWidget);
  });

  testWidgets('a failed direct message explains what is known and what to try', (tester) async {
    tester.view.physicalSize = const Size(1000, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await SharedPreferencesAsync().setString('bastion.comms.archive.v1', jsonEncode({
      'messages': [
        _dm(7, 'no key here', BastionDeliveryState.failed, failure: 39).toJson(),
        _dm(8, 'still going', BastionDeliveryState.sent).toJson(),
      ],
      'pending': [],
    }));
    await tester.pumpWidget(const BastionApp());
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.chat_bubble_outline).last);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('conversation-dm85')));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('chat-why-8')), findsNothing);
    await tester.tap(find.byKey(const ValueKey('chat-why-7')));
    await tester.pumpAndSettle();
    final sheet = find.byKey(const ValueKey('why-sheet'));
    expect(sheet, findsOneWidget);
    expect(find.descendant(of: sheet, matching: find.text('Your radio has never heard them.')), findsOneWidget);
    expect(find.descendant(of: sheet, matching: find.text("Your radio doesn't have their key yet.")), findsOneWidget);
    expect(find.descendant(of: sheet, matching: find.textContaining('learns their key')), findsOneWidget);
    expect(find.descendant(of: sheet, matching: find.textContaining('try again later')), findsOneWidget);
  });
}
