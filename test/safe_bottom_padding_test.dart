import 'package:bastion/field_guide_page.dart';
import 'package:bastion/l10n/generated/app_localizations.dart';
import 'package:bastion/theme/notoryx_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('safeBottom adds the bottom inset to a list padding', (tester) async {
    late EdgeInsets padding;
    await tester.pumpWidget(MediaQuery(
      data: const MediaQueryData(padding: EdgeInsets.only(bottom: 48)),
      child: Builder(builder: (context) {
        padding = NxSpace.page.safeBottom(context);
        return const SizedBox();
      }),
    ));
    expect(padding, NxSpace.page.copyWith(bottom: NxSpace.lg + 48));
  });

  testWidgets('Field guide list ends clear of the navigation bar', (tester) async {
    tester.view.padding = const FakeViewPadding(bottom: 63);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: FieldGuidePage(),
    ));
    final list = tester.widget<ListView>(find.byType(ListView).first);
    final bottomInset = 63 / tester.view.devicePixelRatio;
    expect((list.padding! as EdgeInsets).bottom, NxSpace.lg + bottomInset);
  });
}
