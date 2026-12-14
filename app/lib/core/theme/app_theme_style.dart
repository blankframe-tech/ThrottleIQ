import 'package:flutter/material.dart';

import 'app_shape_profile.dart';
import 'app_typography.dart';

/// The themes a rider can pick in Settings → Appearance. Each one sets
/// palette, shape and type together, and has one brightness: the theme
/// decides light or dark, there is no separate setting.
///
/// Enum member names are persisted (`theme_style_provider.dart`): renaming
/// one sends riders who picked it through the migration there.
enum AppThemeFamily {
  /// Carbon Mono: lime and magenta on carbon black, Space Grotesk and IBM
  /// Plex, rounded corners. The default.
  darkClassic,

  /// Neo v5 "sport", light: race red, Barlow Condensed italic, tight corners.
  neoWhite,

  /// Neo v5 "sport", dark.
  neoDark,

  /// Retro light: mustard and rust, monospace, square corners, hard shadows.
  retro,

  /// Editorial white: warm paper, ink and blue.
  editorial;

  AppColorPalette get palette => switch (this) {
        darkClassic => AppColorPalette.classicDark,
        neoWhite => AppColorPalette.sportLight,
        neoDark => AppColorPalette.sportDark,
        retro => AppColorPalette.retroLight,
        editorial => AppColorPalette.editorialLight,
      };

  AppShapeProfile get shape => switch (this) {
        neoWhite || neoDark => AppShapeProfile.sport,
        retro => AppShapeProfile.retro,
        darkClassic || editorial => AppShapeProfile.curvy,
      };

  AppTypeSet get typeSet => switch (this) {
        neoWhite || neoDark => AppTypeSet.neo,
        retro => AppTypeSet.mono,
        darkClassic || editorial => AppTypeSet.classic,
      };
}

/// One immutable set of color tokens. Each [AppThemeFamily] owns one; the
/// default is [classicDark].
///
/// Registered on [ThemeData.extensions] by `AppTheme.build` and read with
/// `context.palette` (see `app_theme_context.dart`). Because it travels
/// through the widget tree like any other theme value, a widget that reads it
/// in `build` is rebuilt when the rider changes appearance — nothing has to
/// be remounted, and no widget keeps stale colors.
class AppColorPalette extends ThemeExtension<AppColorPalette> {
  final Color background;
  final Color surface;
  final Color border;
  final Color surfaceVariant;

  final Color ink;
  final Color onInk;
  final Color onInkMuted;

  final Color primary;
  final Color primaryHighlight;
  final Color primaryDark;

  final Color secondary;
  final Color secondaryLight;
  final Color attention;

  final Color success;
  final Color warning;
  final Color danger;

  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;

  final Color overlayDark;
  final Color shimmerBase;
  final Color shimmerHighlight;

  /// Whether this palette sits on a dark base. Drives the Material
  /// `ThemeData` brightness, the `ColorScheme` variant and the status-bar
  /// icon color in `app_theme.dart`, and which app mark `AppLogo` shows.
  final bool isDark;

  const AppColorPalette({
    required this.background,
    required this.surface,
    required this.border,
    required this.surfaceVariant,
    required this.ink,
    required this.onInk,
    required this.onInkMuted,
    required this.primary,
    required this.primaryHighlight,
    required this.primaryDark,
    required this.secondary,
    required this.secondaryLight,
    required this.attention,
    required this.success,
    required this.warning,
    required this.danger,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.overlayDark,
    required this.shimmerBase,
    required this.shimmerHighlight,
    required this.isDark,
  });

  @override
  AppColorPalette copyWith({
    Color? background,
    Color? surface,
    Color? border,
    Color? surfaceVariant,
    Color? ink,
    Color? onInk,
    Color? onInkMuted,
    Color? primary,
    Color? primaryHighlight,
    Color? primaryDark,
    Color? secondary,
    Color? secondaryLight,
    Color? attention,
    Color? success,
    Color? warning,
    Color? danger,
    Color? textPrimary,
    Color? textSecondary,
    Color? textTertiary,
    Color? overlayDark,
    Color? shimmerBase,
    Color? shimmerHighlight,
    bool? isDark,
  }) =>
      AppColorPalette(
        background: background ?? this.background,
        surface: surface ?? this.surface,
        border: border ?? this.border,
        surfaceVariant: surfaceVariant ?? this.surfaceVariant,
        ink: ink ?? this.ink,
        onInk: onInk ?? this.onInk,
        onInkMuted: onInkMuted ?? this.onInkMuted,
        primary: primary ?? this.primary,
        primaryHighlight: primaryHighlight ?? this.primaryHighlight,
        primaryDark: primaryDark ?? this.primaryDark,
        secondary: secondary ?? this.secondary,
        secondaryLight: secondaryLight ?? this.secondaryLight,
        attention: attention ?? this.attention,
        success: success ?? this.success,
        warning: warning ?? this.warning,
        danger: danger ?? this.danger,
        textPrimary: textPrimary ?? this.textPrimary,
        textSecondary: textSecondary ?? this.textSecondary,
        textTertiary: textTertiary ?? this.textTertiary,
        overlayDark: overlayDark ?? this.overlayDark,
        shimmerBase: shimmerBase ?? this.shimmerBase,
        shimmerHighlight: shimmerHighlight ?? this.shimmerHighlight,
        isDark: isDark ?? this.isDark,
      );

  /// Colors cross-fade while `MaterialApp` animates a theme change; [isDark]
  /// is not interpolable, so it flips at the halfway point.
  @override
  AppColorPalette lerp(ThemeExtension<AppColorPalette>? other, double t) {
    if (other is! AppColorPalette) return this;
    Color c(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppColorPalette(
      background: c(background, other.background),
      surface: c(surface, other.surface),
      border: c(border, other.border),
      surfaceVariant: c(surfaceVariant, other.surfaceVariant),
      ink: c(ink, other.ink),
      onInk: c(onInk, other.onInk),
      onInkMuted: c(onInkMuted, other.onInkMuted),
      primary: c(primary, other.primary),
      primaryHighlight: c(primaryHighlight, other.primaryHighlight),
      primaryDark: c(primaryDark, other.primaryDark),
      secondary: c(secondary, other.secondary),
      secondaryLight: c(secondaryLight, other.secondaryLight),
      attention: c(attention, other.attention),
      success: c(success, other.success),
      warning: c(warning, other.warning),
      danger: c(danger, other.danger),
      textPrimary: c(textPrimary, other.textPrimary),
      textSecondary: c(textSecondary, other.textSecondary),
      textTertiary: c(textTertiary, other.textTertiary),
      overlayDark: c(overlayDark, other.overlayDark),
      shimmerBase: c(shimmerBase, other.shimmerBase),
      shimmerHighlight: c(shimmerHighlight, other.shimmerHighlight),
      isDark: t < 0.5 ? isDark : other.isDark,
    );
  }

  /// The light theme (Neo v5 "sport"): paddock white, race red, ink black.
  /// Tokens are tuned to WCAG AA on every surface they sit on
  /// (test/core/theme/palette_contrast_test.dart keeps them there), so
  /// danger/warning sit a shade darker than the mockup's.
  static const AppColorPalette sportLight = AppColorPalette(
    background: Color(0xFFF2F2F0),
    surface: Color(0xFFFFFFFF),
    border: Color(0xFFDCDCD8),
    surfaceVariant: Color(0xFFE4E4E1),
    ink: Color(0xFF0C0C0D),
    onInk: Color(0xFFF2F2F0),
    onInkMuted: Color(0xFF8E8E92),
    primary: Color(0xFFD10500), // race red
    primaryHighlight: Color(0xFFFF6A5F),
    primaryDark: Color(0xFF9E0400),
    secondary: Color(0xFF1F4FB5), // blue
    secondaryLight: Color(0xFF6E9BFF),
    attention: Color(0xFF7A4A00),
    success: Color(0xFF14663F),
    warning: Color(0xFF7A4A00),
    danger: Color(0xFFA80400),
    textPrimary: Color(0xFF0C0C0D),
    textSecondary: Color(0xFF4A4A4D),
    textTertiary: Color(0xFF5E5E62),
    overlayDark: Color(0xCC0C0C0D),
    shimmerBase: Color(0xFFE4E4E1),
    shimmerHighlight: Color(0xFFF2F2F0),
    isDark: false,
  );

  /// The dark theme (Neo v5 "sport"): carbon black, signal red.
  static const AppColorPalette sportDark = AppColorPalette(
    background: Color(0xFF0C0C0D),
    surface: Color(0xFF161618),
    border: Color(0xFF2B2B2F),
    surfaceVariant: Color(0xFF232326),
    ink: Color(0xFF000000),
    onInk: Color(0xFFF4F4F2),
    onInkMuted: Color(0xFF8A8A8E),
    primary: Color(0xFFFF1A0D), // signal red
    primaryHighlight: Color(0xFFFF6A5F),
    primaryDark: Color(0xFFD10500),
    secondary: Color(0xFF6E9BFF), // blue
    secondaryLight: Color(0xFFA9C2FF),
    attention: Color(0xFFF2A93B),
    success: Color(0xFF3DD68C),
    warning: Color(0xFFF2A93B),
    danger: Color(0xFFFF5D52),
    textPrimary: Color(0xFFF4F4F2),
    textSecondary: Color(0xFFB4B4B6),
    textTertiary: Color(0xFF909094),
    overlayDark: Color(0xCC000000),
    shimmerBase: Color(0xFF232326),
    shimmerHighlight: Color(0xFF2B2B2F),
    isDark: true,
  );

  /// Classic dark (Carbon Mono, the pre-Neo flagship): lime and magenta on
  /// carbon black.
  static const AppColorPalette classicDark = AppColorPalette(
    background: Color(0xFF0D0D0D),
    surface: Color(0xFF161616),
    border: Color(0xFF393939),
    surfaceVariant: Color(0xFF262626),
    ink: Color(0xFF000000),
    onInk: Color(0xFFF4F4F4),
    onInkMuted: Color(0xFF757575),
    primary: Color(0xFFC8FF3D), // lime
    primaryHighlight: Color(0xFFE4FF8F),
    primaryDark: Color(0xFF9FCC1F),
    secondary: Color(0xFFD633FF), // magenta
    secondaryLight: Color(0xFFE88CFF),
    attention: Color(0xFFFF7A45),
    success: Color(0xFF42BE65),
    warning: Color(0xFFFF7A45),
    danger: Color(0xFFFA5A62),
    textPrimary: Color(0xFFF4F4F4),
    textSecondary: Color(0xFFA8A8A8),
    textTertiary: Color(0xFF8D8D8D),
    overlayDark: Color(0xCC000000),
    shimmerBase: Color(0xFF262626),
    shimmerHighlight: Color(0xFF393939),
    isDark: true,
  );

  /// Retro, light only: the mustard/rust 70s race-poster livery with hard
  /// black rules. Paired with [AppShapeProfile.retro] (square corners, hard
  /// offset shadow) and all-monospace type. Accent and status tokens are a
  /// shade darker than the 2026-09 deck so they pass AA as text.
  static const AppColorPalette retroLight = AppColorPalette(
    background: Color(0xFFF8ECE0),
    surface: Color(0xFFFFFFFF),
    border: Color(0xFF1A1A1A), // the hard rule, not a hairline tint
    surfaceVariant: Color(0xFFEBDBC9),
    ink: Color(0xFF1A1A1A),
    onInk: Color(0xFFF8ECE0),
    onInkMuted: Color(0xFF978D82),
    primary: Color(0xFF9F581E), // AA-tuned 2026-12-09
    primaryHighlight: Color(0xFFF7A062),
    primaryDark: Color(0xFFA44100),
    secondary: Color(0xFF534C44), // warm neutral, not a second accent hue
    secondaryLight: Color(0xFF777068),
    attention: Color(0xFF9F3232), // AA-tuned 2026-12-09
    success: Color(0xFF356432), // AA-tuned 2026-12-09
    warning: Color(0xFF894902), // AA-tuned 2026-12-09
    danger: Color(0xFF9F3232), // AA-tuned 2026-12-09
    textPrimary: Color(0xFF1A1A1A),
    textSecondary: Color(0xFF534C44),
    textTertiary: Color(0xFF685F54), // AA-tuned 2026-12-09
    overlayDark: Color(0xCC1A1A1A),
    shimmerBase: Color(0xFFEBDBC9),
    shimmerHighlight: Color(0xFFF3E5D6),
    isDark: false,
  );

  /// Editorial, light only: warm white paper, ink, blue links. Status tokens
  /// are darker than the original deck so they pass AA as text.
  static const AppColorPalette editorialLight = AppColorPalette(
    background: Color(0xFFF4F1EC),
    surface: Color(0xFFFAF9F6),
    border: Color(0xFFE8E5DF),
    surfaceVariant: Color(0xFFF0EEE9),
    ink: Color(0xFF121212),
    onInk: Color(0xFFF4F1EC),
    onInkMuted: Color(0xFFB0B0B0),
    primary: Color(0xFF3263E4), // AA-tuned 2026-12-09
    primaryHighlight: Color(0xFF6B90F8),
    primaryDark: Color(0xFF2952C8),
    secondary: Color(0xFFF2703C),
    secondaryLight: Color(0xFFF58C5F),
    attention: Color(0xFF944132), // AA-tuned 2026-12-09
    success: Color(0xFF1A6934), // AA-tuned 2026-12-09
    warning: Color(0xFF944132), // AA-tuned 2026-12-09
    danger: Color(0xFFA33232), // AA-tuned 2026-12-09
    textPrimary: Color(0xFF141414),
    textSecondary: Color(0xFF6B6B6B),
    textTertiary: Color(0xFF6A6A6A), // AA-tuned 2026-12-09
    overlayDark: Color(0xCC141414),
    shimmerBase: Color(0xFFE8E5DF),
    shimmerHighlight: Color(0xFFF0EEE9),
    isDark: false,
  );
}
