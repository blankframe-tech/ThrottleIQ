import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_theme_context.dart';

/// The live-ride cockpit type styles and [display], which uses the active
/// theme's display face ([AppTypeSet]). These take a [BuildContext] so face
/// and color follow the active theme.
class AppTypography {
  AppTypography._();

  /// Bundled Bengali fallback (see pubspec.yaml) for every text style this
  /// app hands out. None of Barlow, Space Grotesk or IBM Plex
  /// ship Bengali glyphs, so without this, Bangla text silently rendered in
  /// whatever face the platform happened to substitute. Appended rather than
  /// primary: it's only ever consulted for codepoints the primary face
  /// doesn't cover, so Latin text is untouched.
  static const List<String> bengaliFallback = ['NotoSansBengali'];

  /// Display text — headings, big numbers, anything that should read as the
  /// app's voice rather than as body copy.
  static TextStyle display(
    BuildContext context,
    double size, {
    FontWeight weight = FontWeight.w700,
    Color? color,
    double? letterSpacing,
    double? height,
  }) {
    final type = context.typeSet;
    return type.display(TextStyle(
      fontSize: size,
      fontWeight: weight,
      color: color ?? context.palette.textPrimary,
      letterSpacing: letterSpacing ?? type.displayTracking,
      height: height,
    ));
  }

  /// Cockpit type floor for the live-ride screens, read at a glance from a
  /// handlebar mount: labels never below [cockpitLabelSize], values never
  /// below [cockpitValueSize] (grill §3.1.2). Use these rather than
  /// literals so the floor can't quietly drift back down one widget at a time.
  static const double cockpitLabelSize = 14;
  static const double cockpitValueSize = 20;

  /// Small caption under/next to a live value ("Distance", "BRAKE").
  static TextStyle cockpitLabel(
    BuildContext context, {
    Color? color,
    FontWeight weight = FontWeight.w500,
    double letterSpacing = 0,
  }) =>
      TextStyle(
        fontSize: cockpitLabelSize,
        fontWeight: weight,
        color: color ?? context.palette.textSecondary,
        letterSpacing: letterSpacing,
        fontFamilyFallback: bengaliFallback,
      );

  /// A live secondary value (distance, average speed, g-force). The primary
  /// speed readout is far larger and keeps its own `display(64)`.
  static TextStyle cockpitValue(
    BuildContext context, {
    Color? color,
    FontWeight weight = FontWeight.w700,
  }) =>
      display(context, cockpitValueSize,
          weight: weight, color: color, letterSpacing: 0);
}

typedef _Face = TextStyle Function({TextStyle? textStyle});

/// The typefaces of one theme, by role. Registered on [ThemeData.extensions]
/// by `AppTheme.build` and read with `context.typeSet`, so text set through
/// it changes face with the theme. Every face it can ask for is bundled in
/// `assets/google_fonts/` (test/key_screens.dart fails on a missing one).
class AppTypeSet extends ThemeExtension<AppTypeSet> {
  const AppTypeSet._({
    required _Face display,
    required _Face numeric,
    required _Face body,
    required _Face simple,
    required TextTheme Function([TextTheme?]) bodyTextTheme,
    required this.italic,
    required this.maxWeight,
    required this.displayTracking,
  })  : _display = display,
        _numeric = numeric,
        _body = body,
        _simple = simple,
        _bodyTextTheme = bodyTextTheme;

  final _Face _display;
  final _Face _numeric;
  final _Face _body;
  final _Face _simple;
  final TextTheme Function([TextTheme?]) _bodyTextTheme;

  /// Display and numeric text are set italic (Neo's condensed italic voice).
  final bool italic;

  /// Heaviest bundled weight of the display/numeric faces; heavier requests
  /// are clamped to it.
  final FontWeight maxWeight;

  /// Default letter spacing for [AppTypography.display].
  final double displayTracking;

  /// Neo v5: Barlow Condensed italic display and numbers, Barlow body.
  static const neo = AppTypeSet._(
    display: GoogleFonts.barlowCondensed,
    numeric: GoogleFonts.barlowCondensed,
    body: GoogleFonts.barlow,
    simple: GoogleFonts.barlow,
    bodyTextTheme: GoogleFonts.barlowTextTheme,
    italic: true,
    maxWeight: FontWeight.w800,
    displayTracking: 0,
  );

  /// Pre-Neo: Space Grotesk display, IBM Plex Mono numbers and headings,
  /// IBM Plex Sans body.
  static const classic = AppTypeSet._(
    display: GoogleFonts.spaceGrotesk,
    numeric: GoogleFonts.ibmPlexMono,
    body: GoogleFonts.ibmPlexSans,
    simple: GoogleFonts.spaceGrotesk,
    bodyTextTheme: GoogleFonts.ibmPlexSansTextTheme,
    italic: false,
    maxWeight: FontWeight.w700,
    displayTracking: -0.5,
  );

  /// Retro: IBM Plex Mono for everything.
  static const mono = AppTypeSet._(
    display: GoogleFonts.ibmPlexMono,
    numeric: GoogleFonts.ibmPlexMono,
    body: GoogleFonts.ibmPlexMono,
    simple: GoogleFonts.ibmPlexMono,
    bodyTextTheme: GoogleFonts.ibmPlexMonoTextTheme,
    italic: false,
    maxWeight: FontWeight.w700,
    displayTracking: 0,
  );

  /// Headings and big numbers ([AppTypography.display]).
  TextStyle display(TextStyle style) => _set(_display, style, italic);

  /// Data values and compact headings (odometer, costs, theme headlines).
  TextStyle numeric(TextStyle style) => _set(_numeric, style, italic);

  /// Running text.
  TextStyle body(TextStyle style) => _set(_body, style, false);

  /// Simple mode's single upright face.
  TextStyle simple(TextStyle style) => _set(_simple, style, false);

  /// [base] in the body face, for `ThemeData.textTheme`.
  TextTheme bodyTextTheme(TextTheme base) => _bodyTextTheme(base);

  TextStyle _set(_Face face, TextStyle style, bool italic) {
    final w = style.fontWeight;
    final s = style.copyWith(
      fontWeight: w != null && w.value > maxWeight.value ? maxWeight : null,
      fontStyle: italic ? FontStyle.italic : null,
    );
    return face(textStyle: s)
        .copyWith(fontFamilyFallback: AppTypography.bengaliFallback);
  }

  @override
  AppTypeSet copyWith() => this;

  /// Faces don't tween; they flip at the halfway point.
  @override
  AppTypeSet lerp(ThemeExtension<AppTypeSet>? other, double t) =>
      other is AppTypeSet && t >= 0.5 ? other : this;
}
