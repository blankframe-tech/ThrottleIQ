import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:throttleiq/core/theme/app_theme.dart';
import 'package:throttleiq/core/theme/app_theme_style.dart';
import 'package:throttleiq/core/theme/theme_style_provider.dart';
import 'package:throttleiq/features/profile/presentation/widgets/settings_appearance_section.dart';
import 'package:throttleiq/l10n/app_localizations.dart';

import '../../key_screens.dart';

void main() {
  setUpAll(loadKeyScreenFonts);

  testWidgets('the theme dropdown lists the five themes and applies a pick',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    final container = ProviderContainer();
    addTearDown(container.dispose);

    await tester.pumpWidget(UncontrolledProviderScope(
      container: container,
      child: Consumer(
        builder: (_, ref, __) => MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: AppTheme.build(ref.watch(appearanceProvider)),
          home: const Scaffold(body: SettingsAppearanceSection()),
        ),
      ),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Dark Classic'), findsOneWidget);
    expect(find.text('Light'), findsNothing); // no brightness setting

    await tester.tap(find.byKey(const Key('theme_dropdown')));
    await tester.pumpAndSettle();
    for (final label in [
      'Dark Classic',
      'Neo White',
      'Neo Dark',
      'Retro White',
      'White Editorial',
    ]) {
      expect(find.text(label), findsWidgets, reason: label);
    }

    await tester.tap(find.text('Neo Dark').last);
    await tester.pumpAndSettle();
    expect(container.read(appearanceProvider).family, AppThemeFamily.neoDark);
    expect(
        Theme.of(tester.element(find.byType(SettingsAppearanceSection)))
            .extension<AppColorPalette>(),
        same(AppColorPalette.sportDark));
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('theme_family'), 'neoDark');
  });
}
