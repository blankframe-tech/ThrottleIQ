import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_theme_style.dart';

/// The rider's [AppThemeFamily], by enum name.
const _themeFamilyKey = 'theme_family';

/// Keys older builds wrote. Only read, to migrate a rider's pick to the
/// nearest current theme (see [migrateLegacyTheme]), then deleted.
/// `brightness` was the Light / Dark / System choice (removed 2026-12, #260);
/// `color_mode`/`shape_vibe` held one of 7 color families x 2 shapes (cut
/// 2026-10-14); `theme_style` is the single-key skin from before that.
const _brightnessKey = 'brightness';
const _colorModeKey = 'color_mode';
const _shapeVibeKey = 'shape_vibe';
const _legacyThemeStyleKey = 'theme_style';
const _legacyKeys = [
  _brightnessKey,
  _colorModeKey,
  _shapeVibeKey,
  _legacyThemeStyleKey
];

/// The pre-split single-key skins that were dark. Every other value was a
/// light skin (or `genesis`, which already fell back to the light default).
const _legacyDarkSkins = {
  'carbon',
  'nocturne',
  'trailSocial',
  'analystBlue',
  'cuteAnalyst',
};

/// The rider's appearance: one theme, which decides light or dark.
@immutable
class AppAppearance {
  final AppThemeFamily family;

  const AppAppearance({this.family = AppThemeFamily.darkClassic});

  /// The palette in force.
  AppColorPalette get palette => family.palette;

  Brightness get brightness =>
      palette.isDark ? Brightness.dark : Brightness.light;

  /// Dark Classic — the default for every new install.
  static const defaultAppearance = AppAppearance();

  @override
  bool operator ==(Object other) =>
      other is AppAppearance && other.family == family;

  @override
  int get hashCode => family.hashCode;
}

AppThemeFamily? _decodeFamily(String? saved) {
  for (final f in AppThemeFamily.values) {
    if (f.name == saved) return f;
  }
  return null;
}

/// Maps prefs from before #260 (themes `neo`/`classic`/`nocturne` plus a
/// separate Light / Dark / System choice) to a current theme, or null when
/// nothing usable was saved. [platform] resolves a saved `system`.
///
/// `classic` (either brightness) and `nocturne` → Dark Classic, the nearest
/// remaining classic/dark look. `neo`, or no theme with a saved brightness
/// (the old default was Neo) → Neo White or Neo Dark by that brightness.
@visibleForTesting
AppThemeFamily? migrateLegacyTheme(
    Map<String, String?> prefs, Brightness platform) {
  final family = prefs[_themeFamilyKey];
  if (family == 'classic' || family == 'nocturne') {
    return AppThemeFamily.darkClassic;
  }
  bool? dark = switch (prefs[_brightnessKey]) {
    'dark' => true,
    'light' => false,
    'system' => platform == Brightness.dark,
    _ => null,
  };
  final legacy = prefs[_legacyThemeStyleKey];
  final usedSplitScheme =
      prefs[_colorModeKey] != null || prefs[_shapeVibeKey] != null;
  if (dark == null && !usedSplitScheme && legacy != null) {
    dark = _legacyDarkSkins.contains(legacy);
  }
  // A rider who only changed color or shape on the split scheme was on light.
  if (dark == null && (family == 'neo' || usedSplitScheme)) dark = false;
  if (dark == null) return null;
  return dark ? AppThemeFamily.neoDark : AppThemeFamily.neoWhite;
}

/// Persisted appearance preference: the theme.
///
/// Defaults to [AppAppearance.defaultAppearance] (Dark Classic) until a
/// saved choice loads from [SharedPreferences]. A pre-#260 choice is migrated
/// once, written back as a current theme, and the old keys are dropped.
class AppearanceNotifier extends StateNotifier<AppAppearance> {
  AppearanceNotifier() : super(AppAppearance.defaultAppearance) {
    _loadPersisted();
  }

  Future<void> _loadPersisted() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return; // disposed while the read was in flight

    final saved = prefs.getString(_themeFamilyKey);
    var family = _decodeFamily(saved);
    if (family == null) {
      // Any non-string value under an old key is treated as absent.
      String? read(String k) =>
          switch (prefs.get(k)) { String v => v, _ => null };
      family = migrateLegacyTheme({
        _themeFamilyKey: saved,
        for (final k in _legacyKeys) k: read(k),
      }, WidgetsBinding.instance.platformDispatcher.platformBrightness);
      if (family != null) {
        await prefs.setString(_themeFamilyKey, family.name);
      } else if (saved != null) {
        await prefs.remove(_themeFamilyKey); // unknown name: back to default
      }
      for (final k in _legacyKeys) {
        await prefs.remove(k);
      }
      if (!mounted || family == null) return;
    }
    if (family == state.family) return;
    state = AppAppearance(family: family);
  }

  /// Switches theme.
  Future<void> setFamily(AppThemeFamily family) async {
    if (family == state.family) return;
    state = AppAppearance(family: family);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeFamilyKey, family.name);
  }
}

final appearanceProvider =
    StateNotifierProvider<AppearanceNotifier, AppAppearance>(
        (ref) => AppearanceNotifier());
