import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:throttleiq/features/auth/presentation/widgets/legal_notice.dart';
import 'package:throttleiq/features/profile/presentation/widgets/settings_privacy_section.dart';
import 'package:throttleiq/l10n/app_localizations.dart';
import 'package:throttleiq/l10n/app_localizations_en.dart';

/// Play User Data policy: the privacy policy is linked inside the app.
void main() {
  testWidgets('Settings links the privacy policy', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const ProviderScope(
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
            body: SingleChildScrollView(child: SettingsPrivacySection())),
      ),
    ));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('settings_privacy_policy')), findsOneWidget);
    expect(kPrivacyPolicyUrl.toString(),
        'https://www.blankframe.tech/throttle-iq/privacy/');
  });

  // Every tour step is about a tab Simple mode hides.
  for (final simple in [false, true]) {
    testWidgets('feature tour tile, simple mode $simple', (tester) async {
      SharedPreferences.setMockInitialValues({'module_simple': simple});
      await tester.pumpWidget(const ProviderScope(
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
              body: SingleChildScrollView(child: SettingsPrivacySection())),
        ),
      ));
      await tester.pumpAndSettle();
      expect(find.text(AppLocalizationsEn().seeDemoFeatureTour),
          simple ? findsNothing : findsOneWidget);
    });
  }
}
