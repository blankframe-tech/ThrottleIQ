import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:throttleiq/core/theme/app_theme_style.dart';
import 'package:throttleiq/core/theme/theme_style_provider.dart';

/// Loads [prefs] into a fresh container and lets `_loadPersisted` settle.
Future<AppAppearance> _restore(Map<String, Object> prefs) async {
  SharedPreferences.setMockInitialValues(prefs);
  final container = ProviderContainer();
  addTearDown(container.dispose);
  container.read(appearanceProvider);
  await pumpEventQueue();
  return container.read(appearanceProvider);
}

void main() {
  // The migration reads the platform brightness for a saved `system`.
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() {
    TestWidgetsFlutterBinding.instance.platformDispatcher
        .clearPlatformBrightnessTestValue();
  });

  group('AppearanceNotifier', () {
    test('defaults to Dark Classic', () async {
      final a = await _restore({});
      expect(a, AppAppearance.defaultAppearance);
      expect(a.family, AppThemeFamily.darkClassic);
      expect(a.palette, same(AppColorPalette.classicDark));
      expect(a.brightness, Brightness.dark);
    });

    test('each theme decides its own brightness', () {
      expect(const AppAppearance(family: AppThemeFamily.neoWhite).brightness,
          Brightness.light);
      expect(const AppAppearance(family: AppThemeFamily.neoDark).brightness,
          Brightness.dark);
      expect(const AppAppearance(family: AppThemeFamily.retro).brightness,
          Brightness.light);
      expect(const AppAppearance(family: AppThemeFamily.editorial).brightness,
          Brightness.light);
    });

    test('setFamily switches theme and persists it', () async {
      SharedPreferences.setMockInitialValues({});
      final container = ProviderContainer();
      addTearDown(container.dispose);
      container.read(appearanceProvider);
      await pumpEventQueue();

      await container
          .read(appearanceProvider.notifier)
          .setFamily(AppThemeFamily.retro);
      expect(container.read(appearanceProvider).palette,
          same(AppColorPalette.retroLight));
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('theme_family'), 'retro');

      expect((await _restore({'theme_family': 'retro'})).family,
          AppThemeFamily.retro);
    });

    test('a current theme name is restored as is, ignoring a stale brightness',
        () async {
      for (final f in AppThemeFamily.values) {
        expect(
            (await _restore({'theme_family': f.name, 'brightness': 'light'}))
                .family,
            f);
      }
    });
  });

  group('migration from pre-#260 prefs', () {
    final cases = <(Map<String, Object>, AppThemeFamily, String)>[
      ({'theme_family': 'nocturne'}, AppThemeFamily.darkClassic, 'nocturne'),
      (
        {'theme_family': 'classic', 'brightness': 'light'},
        AppThemeFamily.darkClassic,
        'classic light'
      ),
      (
        {'theme_family': 'classic', 'brightness': 'dark'},
        AppThemeFamily.darkClassic,
        'classic dark'
      ),
      ({'theme_family': 'neo'}, AppThemeFamily.neoWhite, 'neo, no brightness'),
      (
        {'theme_family': 'neo', 'brightness': 'dark'},
        AppThemeFamily.neoDark,
        'neo dark'
      ),
      ({'brightness': 'light'}, AppThemeFamily.neoWhite, 'brightness only'),
      ({'brightness': 'dark'}, AppThemeFamily.neoDark, 'dark only'),
      ({'theme_style': 'carbon'}, AppThemeFamily.neoDark, 'legacy dark skin'),
      ({'theme_style': 'calming'}, AppThemeFamily.neoWhite, 'legacy light'),
      (
        {'theme_style': 'carbon', 'color_mode': 'rain'},
        AppThemeFamily.neoWhite,
        'split scheme wins over legacy skin'
      ),
      ({'shape_vibe': 'boxy'}, AppThemeFamily.neoWhite, 'split scheme only'),
    ];
    for (final (prefs, expected, name) in cases) {
      test('$name → ${expected.name}, written back, old keys gone', () async {
        expect((await _restore(prefs)).family, expected);
        final saved = await SharedPreferences.getInstance();
        expect(saved.getString('theme_family'), expected.name);
        for (final k in [
          'brightness',
          'color_mode',
          'shape_vibe',
          'theme_style'
        ]) {
          expect(saved.containsKey(k), isFalse, reason: k);
        }
      });
    }

    test('system resolves against the OS once', () async {
      TestWidgetsFlutterBinding.instance.platformDispatcher
          .platformBrightnessTestValue = Brightness.dark;
      expect((await _restore({'brightness': 'system'})).family,
          AppThemeFamily.neoDark);
      TestWidgetsFlutterBinding.instance.platformDispatcher
          .platformBrightnessTestValue = Brightness.light;
      expect((await _restore({'brightness': 'system'})).family,
          AppThemeFamily.neoWhite);
    });

    test('an unknown theme name or junk value falls back to the default',
        () async {
      expect((await _restore({'theme_family': 'gone'})).family,
          AppThemeFamily.darkClassic);
      final saved = await SharedPreferences.getInstance();
      expect(saved.containsKey('theme_family'), isFalse);
      expect((await _restore({'brightness': 42})).family,
          AppThemeFamily.darkClassic);
      expect((await _restore({'brightness': 'sepia'})).family,
          AppThemeFamily.darkClassic);
    });
  });
}
