import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:throttleiq/core/theme/app_theme.dart';
import 'package:throttleiq/core/theme/app_theme_style.dart';
import 'package:throttleiq/core/theme/theme_style_provider.dart';
import 'package:throttleiq/features/profile/presentation/widgets/settings_appearance_section.dart';
import 'package:throttleiq/features/profile/presentation/widgets/settings_theme_picker.dart';
import 'package:throttleiq/l10n/app_localizations.dart';

import '../../key_screens.dart';

void main() {
  setUpAll(loadKeyScreenFonts);

  testWidgets('tapping a theme applies it; a fixed one shows the note',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.physicalSize = const Size(390, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final container = ProviderContainer();
    addTearDown(container.dispose);

    await tester.pumpWidget(UncontrolledProviderScope(
      container: container,
      child: Consumer(
        builder: (_, ref, __) => MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: AppTheme.build(ref.watch(appearanceProvider)),
          home: const Scaffold(
            body: SingleChildScrollView(
              child: Column(children: [
                SettingsAppearanceSection(),
                SettingsThemePicker(),
              ]),
            ),
          ),
        ),
      ),
    ));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('brightness_fixed_note')), findsNothing);

    await tester.tap(find.byKey(const Key('theme_nocturne')));
    await tester.pumpAndSettle();
    expect(container.read(appearanceProvider).family, AppThemeFamily.nocturne);
    expect(
        Theme.of(tester.element(find.byType(SettingsThemePicker)))
            .extension<AppColorPalette>(),
        same(AppColorPalette.nocturneDark));
    expect(find.byKey(const Key('brightness_fixed_note')), findsOneWidget);

    await tester.tap(find.byKey(const Key('theme_classic')));
    await tester.pumpAndSettle();
    expect(container.read(appearanceProvider).palette,
        same(AppColorPalette.classicLight));
    expect(find.byKey(const Key('brightness_fixed_note')), findsNothing);
  });
}
