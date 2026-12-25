import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:throttleiq/core/i18n/locale_provider.dart';
import 'package:throttleiq/core/theme/app_theme.dart';
import 'package:throttleiq/core/theme/theme_style_provider.dart';
import 'package:throttleiq/features/profile/presentation/widgets/settings_language_section.dart';
import 'package:throttleiq/l10n/app_localizations.dart';

void main() {
  testWidgets('the language dropdown lists every language and applies a pick',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    // Tall enough to show the whole open menu; on a phone it scrolls.
    tester.view.physicalSize = const Size(400, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final container = ProviderContainer();
    addTearDown(container.dispose);
    await tester.pumpWidget(UncontrolledProviderScope(
      container: container,
      child: Consumer(
        builder: (_, ref, __) => MaterialApp(
          locale: ref.watch(appLocaleProvider),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: appSupportedLocales,
          theme: AppTheme.build(ref.watch(appearanceProvider)),
          home: const Scaffold(body: SettingsLanguageSection()),
        ),
      ),
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('language_dropdown')));
    await tester.pumpAndSettle();
    for (final l in AppLocale.values.where((l) => l.nativeName != null)) {
      expect(find.text(l.nativeName!), findsWidgets, reason: l.name);
    }
    await tester.tap(find.text('Español').last);
    await tester.pumpAndSettle();
    expect(container.read(localeProvider), AppLocale.spanish);
    expect(
        Localizations.localeOf(
            tester.element(find.byType(SettingsLanguageSection))),
        const Locale('es'));
    expect((await SharedPreferences.getInstance()).getString('locale'), 'es');
  });
}
