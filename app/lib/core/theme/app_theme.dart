import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_shape_profile.dart';
import 'app_theme_style.dart';
import 'app_typography.dart';
import 'theme_style_provider.dart';

class AppTheme {
  AppTheme._();

  /// Text/icon color drawn on a filled `primary` button for [palette].
  /// Pulled out of [build] so the WCAG contrast test can check every
  /// palette against exactly what the button renders.
  /// White (light themes) or the surface color (dark themes), unless that
  /// misses WCAG AA on the accent: Retro's mustard takes dark ink instead.
  static Color primaryButtonForeground(AppColorPalette palette) =>
      foregroundOn(palette, palette.primary);

  /// The same rule for any accent fill (pills, badges).
  static Color foregroundOn(AppColorPalette palette, Color fill) {
    final preferred = palette.isDark ? palette.surface : Colors.white;
    return _contrast(preferred, fill) >= 4.5
        ? preferred
        : (palette.isDark ? Colors.white : palette.ink);
  }

  static double _contrast(Color a, Color b) {
    final la = a.computeLuminance(), lb = b.computeLuminance();
    return (la > lb ? la + 0.05 : lb + 0.05) /
        (la > lb ? lb + 0.05 : la + 0.05);
  }

  /// Text/icon color on a `danger` fill (Material `onError`). White on dark
  /// danger is ~3:1; danger can't darken (it is also text on dark surfaces),
  /// so dark themes use the surface color instead (issue #42).
  static Color dangerForeground(AppColorPalette palette) =>
      palette.isDark ? palette.surface : Colors.white;

  /// Builds the [ThemeData] for the given [AppAppearance]. Resolves the
  /// matching [AppColorPalette] and the [AppShapeProfile] and registers both
  /// as [ThemeData.extensions], which is how every widget reads them
  /// (`context.palette` / `context.shape`, see `app_theme_context.dart`).
  /// Palette, shape and type come from the rider's [AppThemeFamily]; the
  /// type faces are registered too ([AppTypeSet], `context.typeSet`).
  static ThemeData build(AppAppearance appearance) {
    final isDark = appearance.brightness == Brightness.dark;
    final base = isDark
        ? ThemeData.dark(useMaterial3: true)
        : ThemeData.light(useMaterial3: true);

    final palette = appearance.palette;
    final shape = appearance.family.shape;
    final type = appearance.family.typeSet;
    // Condensed (italic) Neo faces run narrow, so they set a size larger.
    final condensed = type.italic;
    TextStyle heading(TextStyle? s, FontWeight w, {bool tracked = false}) =>
        type.numeric((s ?? const TextStyle()).copyWith(
            fontWeight: w,
            letterSpacing: tracked ? type.displayTracking : null));

    final bodyText = type.bodyTextTheme(base.textTheme);
    final textTheme = bodyText
        .copyWith(
          displayLarge:
              heading(bodyText.displayLarge, FontWeight.w800, tracked: true),
          displayMedium:
              heading(bodyText.displayMedium, FontWeight.w700, tracked: true),
          displaySmall: heading(bodyText.displaySmall, FontWeight.w700),
          headlineLarge:
              heading(bodyText.headlineLarge, FontWeight.w700, tracked: true),
          headlineMedium: heading(bodyText.headlineMedium, FontWeight.w700),
          headlineSmall: heading(bodyText.headlineSmall, FontWeight.w600),
          titleLarge: heading(bodyText.titleLarge,
              condensed ? FontWeight.w700 : FontWeight.w600),
        )
        .apply(
          bodyColor: palette.textPrimary,
          displayColor: palette.textPrimary,
          // Bengali fallback for every named style in the theme — see
          // AppTypography.bengaliFallback and pubspec.yaml. This is what
          // covers plain `Text(...)` widgets that take their style from
          // `Theme.of(context).textTheme` rather than calling GoogleFonts
          // directly; the handful of standalone TextStyles below (app bar
          // title, button labels, snackbar) need their own since they never
          // go through this TextTheme.
          fontFamilyFallback: AppTypography.bengaliFallback,
        );

    final buttonText = type.numeric(condensed
        ? const TextStyle(
            fontSize: 18, fontWeight: FontWeight.w700, letterSpacing: 0.6)
        : const TextStyle(
            fontSize: 16, fontWeight: FontWeight.w600, letterSpacing: 0.2));

    return base.copyWith(
      // Without this the unfilled half of a slider is the sheet's own colour.
      sliderTheme:
          base.sliderTheme.copyWith(inactiveTrackColor: palette.border),
      extensions: <ThemeExtension<dynamic>>[palette, shape, type],
      scaffoldBackgroundColor: palette.background,
      colorScheme: isDark
          ? ColorScheme.dark(
              primary: palette.primary,
              onPrimary: primaryButtonForeground(palette),
              secondary: palette.secondary,
              onSecondary: Colors.white,
              surface: palette.surface,
              onSurface: palette.textPrimary,
              error: palette.danger,
              onError: dangerForeground(palette),
              outline: palette.border,
            )
          : ColorScheme.light(
              primary: palette.primary,
              onPrimary: primaryButtonForeground(palette),
              secondary: palette.secondary,
              onSecondary: Colors.white,
              surface: palette.surface,
              onSurface: palette.textPrimary,
              error: palette.danger,
              onError: dangerForeground(palette),
              outline: palette.border,
            ),
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: palette.background,
        foregroundColor: palette.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        systemOverlayStyle:
            isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
        titleTextStyle: type.numeric(TextStyle(
          fontSize: condensed ? 24 : 20,
          fontWeight: condensed ? FontWeight.w800 : FontWeight.w700,
          color: palette.textPrimary,
        )),
        iconTheme: IconThemeData(color: palette.textPrimary),
      ),
      cardTheme: CardThemeData(
        color: palette.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(shape.radiusXl),
          side: BorderSide(color: palette.border, width: shape.outlineWidth),
        ),
        margin: EdgeInsets.zero,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: palette.surface,
        contentPadding: EdgeInsets.symmetric(
            horizontal: shape.fieldPaddingH, vertical: shape.fieldPaddingV),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(shape.radiusMd),
          borderSide: BorderSide(color: palette.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(shape.radiusMd),
          borderSide: BorderSide(color: palette.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(shape.radiusMd),
          borderSide: BorderSide(color: palette.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(shape.radiusMd),
          borderSide: BorderSide(color: palette.danger),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(shape.radiusMd),
          borderSide: BorderSide(color: palette.danger, width: 2),
        ),
        hintStyle: TextStyle(color: palette.textTertiary),
        labelStyle: TextStyle(color: palette.textSecondary),
      ),
      // Primary action = accent pop.
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: palette.primary,
          foregroundColor: primaryButtonForeground(palette),
          elevation: 0,
          minimumSize: Size.fromHeight(shape.controlHeight),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(shape.radiusMd),
          ),
          textStyle: buttonText,
        ),
      ),
      // Secondary action = neutral outline.
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: palette.textPrimary,
          minimumSize: Size.fromHeight(shape.controlHeight),
          side: BorderSide(
              color: palette.textPrimary, width: shape.emphasisOutlineWidth),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(shape.radiusMd),
          ),
          textStyle: buttonText,
        ),
      ),
      // Links = accent pop.
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: palette.primary),
      ),
      dividerTheme: DividerThemeData(
        color: palette.border,
        thickness: 1,
        space: 0,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: palette.surface,
        selectedItemColor: palette.primary,
        unselectedItemColor: palette.textTertiary,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      // Ink snackbar for contrast against either palette.
      snackBarTheme: SnackBarThemeData(
        backgroundColor: palette.ink,
        contentTextStyle: type.body(TextStyle(color: palette.onInk)),
        actionTextColor: palette.primaryHighlight,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(shape.radiusMd),
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
