import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nyxchat/l10n/generated/app_localizations.dart';
import 'package:nyxchat/screens/onboarding_screen.dart';
import 'package:nyxchat/theme/app_theme.dart';

void main() {
  testWidgets('identity creation remains reachable on a short screen', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(360, 320);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.darkTheme,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const OnboardingScreen(),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    final createIdentity = find.byType(ElevatedButton);
    await tester.scrollUntilVisible(
      createIdentity,
      80,
      scrollable: find.byType(Scrollable).first,
    );
    expect(createIdentity.hitTestable(), findsOneWidget);
  });
}
