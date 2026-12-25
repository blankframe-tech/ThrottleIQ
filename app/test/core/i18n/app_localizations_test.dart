import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/core/i18n/locale_provider.dart';
import 'package:throttleiq/l10n/app_localizations.dart';

/// End-to-end proof that the pipeline works: ARB → `flutter gen-l10n` →
/// delegate → the string a rider actually sees. The parity test next door
/// checks the *files* agree; this checks the wiring in between.
void main() {
  // What app.dart passes. Note this is NOT
  // `AppLocalizations.supportedLocales` — see the ordering test below.
  final supportedLocales = appSupportedLocales;

  /// Pumps a minimal app at [locale] and hands back its AppLocalizations.
  Future<AppLocalizations> localizationsFor(
    WidgetTester tester,
    Locale locale,
  ) async {
    late AppLocalizations captured;
    await tester.pumpWidget(MaterialApp(
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: supportedLocales,
      home: Builder(builder: (context) {
        captured = AppLocalizations.of(context);
        return const SizedBox.shrink();
      }),
    ));
    return captured;
  }

  testWidgets(
      'every shipped translation can be picked, and the other way round',
      (tester) async {
    expect(supportedLocales.toSet(), AppLocalizations.supportedLocales.toSet());
  });

  testWidgets('English is listed first, because first == the fallback',
      (tester) async {
    // The trap: Flutter's basicLocaleListResolution returns
    // `supportedLocales.first` when the device locale matches nothing. gen-l10n
    // emits its list alphabetically by ARB filename — [bn, en] — so wiring
    // MaterialApp to `AppLocalizations.supportedLocales` would silently hand
    // Bangla to every Korean, Greek and Arabic phone on the planet.
    //
    // app.dart therefore passes `appSupportedLocales`, en first. If anyone ever
    // "simplifies" that to AppLocalizations.supportedLocales, the fallback
    // test below is what catches it.
    expect(supportedLocales.first, const Locale('en'));
  });

  testWidgets('resolves English copy under Locale("en")', (tester) async {
    final l10n = await localizationsFor(tester, const Locale('en'));
    expect(l10n.settingsTitle, 'Settings');
    expect(l10n.languageSection, 'Language');
    expect(l10n.signOutAction, 'Sign Out');
  });

  testWidgets('resolves Bangla copy under Locale("bn")', (tester) async {
    final l10n = await localizationsFor(tester, const Locale('bn'));
    expect(l10n.settingsTitle, 'সেটিংস');
    expect(l10n.languageSection, 'ভাষা');
    expect(l10n.signOutAction, 'সাইন আউট');
  });

  testWidgets('a Bangladeshi locale tag (bn_BD) still resolves to Bangla',
      (tester) async {
    // The device locale on a phone sold in Bangladesh is bn_BD, not bare bn.
    // Flutter's resolution falls back on the language subtag, but this is the
    // exact case the whole feature exists for, so it gets a test.
    final l10n = await localizationsFor(tester, const Locale('bn', 'BD'));
    expect(l10n.settingsTitle, 'সেটিংস');
  });

  testWidgets('an unsupported locale falls back to English, not Bangla',
      (tester) async {
    // A Korean handset must not get a Bangla app. See the ordering test above
    // for why this is a live hazard rather than a theoretical one.
    final l10n = await localizationsFor(tester, const Locale('ko'));
    expect(l10n.settingsTitle, 'Settings');
  });

  testWidgets('placeholder interpolation survives into Bangla', (tester) async {
    final l10n = await localizationsFor(tester, const Locale('bn'));
    final message = l10n.emergencyContactsLoadError('permission-denied');
    expect(message, contains('permission-denied'));
    expect(message, contains('কন্টাক্ট'));
  });

  // issues §101.P7: the picker error used to splice in the raw exception
  // ("PlatformException(camera_access_denied, ...)").
  testWidgets('couldNotOpenCamera is plain text in every language',
      (tester) async {
    for (final locale in supportedLocales) {
      final l10n = await localizationsFor(tester, locale);
      final message = l10n.couldNotOpenCamera;
      expect(message, isNotEmpty);
      expect(message, isNot(contains('Exception')));
      expect(message, isNot(contains('{')));
    }
  });

  // issues §101.A4: error snackbars must never splice in a raw exception.
  testWidgets('G5 error messages are placeholder-free and localized',
      (tester) async {
    for (final locale in supportedLocales) {
      final l10n = await localizationsFor(tester, locale);
      for (final m in [
        l10n.signOutFailed,
        l10n.deleteAccountFailed,
        l10n.deleteAccountOffline,
        l10n.reauthFailed,
        l10n.reauthWrongPassword,
        l10n.couldNotSendReport,
      ]) {
        expect(m, isNotEmpty);
        expect(m, isNot(contains('{')));
        expect(m, isNot(contains('Exception')));
      }
    }
    final bn = await localizationsFor(tester, const Locale('bn'));
    expect(bn.signOutFailed, isNot(contains('Failed')));
    // §101.A4 social title: SocialScreen renders navSocialLabel.
    expect(bn.navSocialLabel, 'সোশ্যাল');
  });
}
