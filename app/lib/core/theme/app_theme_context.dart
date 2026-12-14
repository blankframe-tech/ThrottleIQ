import 'package:flutter/material.dart';

import 'app_shape_profile.dart';
import 'app_theme_style.dart';
import 'app_typography.dart';
import 'theme_style_provider.dart';

/// Reads the active design tokens off the widget tree.
///
/// `context.palette` and `context.shape` replace the mutable static facades
/// (`AppColors`, `AppDimensions`) this app used to read from. The difference
/// is the whole point: they resolve through `Theme.of`, so they register the
/// calling widget as a dependent and it is rebuilt when the appearance
/// changes. A static read sits outside that dependency graph, which is why the
/// old code had to key `MaterialApp` on the appearance and remount the entire
/// app to make a theme switch visible.
///
/// Call these from `build` (or a builder). Reading them in `initState` throws,
/// and caching the result in a field freezes it — both are the old bug again.
extension AppThemeContext on BuildContext {
  /// Color tokens for the current appearance.
  AppColorPalette get palette =>
      Theme.of(this).extension<AppColorPalette>() ?? _fallbackPalette;

  /// Shape tokens (radii, rule weights, control metrics) for the current
  /// appearance.
  AppShapeProfile get shape =>
      Theme.of(this).extension<AppShapeProfile>() ?? _fallbackShape;

  /// Retro's hard offset shadow for a bordered panel
  /// ([AppShapeProfile.hardShadow]), or null on every other theme. Put it in
  /// the same [BoxDecoration] as the panel's fill: a blur-less shadow painted
  /// behind a separately filled widget covers it (issues §74).
  List<BoxShadow>? get panelShadow => shape.hardShadow
      ? [BoxShadow(color: palette.border, offset: const Offset(4, 4))]
      : null;

  /// Typefaces for the current theme.
  AppTypeSet get typeSet =>
      Theme.of(this).extension<AppTypeSet>() ??
      AppAppearance.defaultAppearance.family.typeSet;
}

// A tree built without `AppTheme.build` — a widget test that pumps a bare
// `MaterialApp`, say — has no extensions registered. Fall back to the default
// appearance rather than throwing, so such a tree still renders. The real app
// always registers both (see `AppTheme.build`).
final AppColorPalette _fallbackPalette =
    AppAppearance.defaultAppearance.palette;
final AppShapeProfile _fallbackShape =
    AppAppearance.defaultAppearance.family.shape;
