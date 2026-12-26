import 'dart:async';
import 'dart:developer' as developer;
import 'dart:math' as math;

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show VoidCallback, visibleForTesting;
import 'package:flutter/painting.dart' show Color;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:home_widget/home_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'currency.dart';
import '../utils/formatters/money.dart';
import '../database/daos/bike_dao.dart';
import '../database/daos/fuel_log_dao.dart';
import '../i18n/l10n_lookup.dart';
import '../../l10n/app_localizations.dart';
import '../theme/app_theme.dart';
import '../theme/app_theme_style.dart';
import '../theme/theme_style_provider.dart';
import '../database/daos/ride_dao.dart';
import '../../features/garage/data/models/bike_model.dart';
import '../../features/garage/domain/entities/bike_entity.dart';
import '../../features/maintenance/data/models/fuel_log_model.dart';
import '../../features/maintenance/data/repositories/maintenance_forecast_repository.dart';
import '../../features/maintenance/domain/calculators/fuel_economy.dart';
import '../../features/maintenance/domain/calculators/fuel_units.dart';
import '../../features/maintenance/domain/calculators/maintenance_forecast.dart';
import '../../features/maintenance/domain/entities/fuel_log.dart';
import '../../features/maintenance/domain/entities/maintenance_entity.dart';
import '../../features/maintenance/presentation/maintenance_l10n.dart';
import '../../features/maintenance/presentation/widgets/maintenance_format.dart'
    show distLabelLong, kMaintenanceImperialPrefKey, kmToMi;
import '../../features/ride/data/models/ride_model.dart';
import '../../features/ride/domain/entities/ride_entity.dart';
import '../../features/stats/domain/charts/activity_pattern_charts.dart';
import '../utils/rider_stats.dart';

final homeWidgetServiceProvider = Provider<HomeWidgetService>((ref) {
  return HomeWidgetService.instance;
});

/// Keeps the home-screen widgets in the app's color theme: publishes the
/// active palette now and again on every appearance change. Watched once from
/// the app root so it lives as long as the app does.
final homeWidgetThemeSyncProvider = Provider<void>((ref) {
  final service = ref.watch(homeWidgetServiceProvider);
  ref.listen<AppAppearance>(
    appearanceProvider,
    (_, appearance) => service.publishTheme(appearance.palette),
    fireImmediately: true,
  );
});

// ---------------------------------------------------------------------------
// SharedPreferences / UserDefaults keys.
//
// These are the contract between Dart and the native widget code. The Android
// providers (StartRideWidgetProvider / RideStatsWidgetProvider /
// MaintenanceWidgetProvider / AutoTrackingWidgetProvider / ApexHunterWidgetProvider)
// and the iOS WidgetKit bundle (ios/ThrottleIQWidget/ThrottleIQWidget.swift) read
// these exact strings, so renaming one here silently blanks a widget. Change
// both sides together.
//
// Every "display" key holds a fully-formatted, ready-to-render string so the
// native layouts stay dumb (no number formatting in Kotlin or Swift). The
// "_raw" twins carry the underlying numbers for anything native that later
// wants to compute (progress bars, colour thresholds, complications).
// ---------------------------------------------------------------------------

/// Ride stats widget keys.
const String kWidgetKeyWeeklyKm = 'ti_weekly_km';
const String kWidgetKeyWeeklyKmRaw = 'ti_weekly_km_raw';
const String kWidgetKeyTotalKm = 'ti_total_km';
const String kWidgetKeyTotalKmRaw = 'ti_total_km_raw';
const String kWidgetKeyRideCount = 'ti_ride_count';
const String kWidgetKeyRideCountRaw = 'ti_ride_count_raw';
const String kWidgetKeyStatsUpdatedAt = 'ti_stats_updated_at';

/// Extended analytics & launcher keys.
const String kWidgetKeyMonthlyKm = 'ti_monthly_km';
const String kWidgetKeyAvgSpeed = 'ti_avg_speed';
const String kWidgetKeyTopSpeed = 'ti_top_speed';
const String kWidgetKeyTotalDuration = 'ti_total_duration';
const String kWidgetKeyAvgScore = 'ti_avg_score';
const String kWidgetKeyStreakDays = 'ti_streak_days';
const String kWidgetKeyStreakDaysRaw = 'ti_streak_days_raw';
const String kWidgetKeyPeakLateralG = 'ti_peak_lateral_g';
const String kWidgetKeyDayLabels = 'ti_day_labels';
const String kWidgetKeyDayRatios = 'ti_day_ratios';
const String kWidgetKeyDayKms = 'ti_day_kms';
const String kWidgetKeyAnalyticsHasData = 'ti_analytics_has_data';
const String kWidgetKeyActiveBikeName = 'ti_active_bike_name';
const String kWidgetKeyActiveBikeOdo = 'ti_active_bike_odo';
const String kWidgetKeyLastRideSummary = 'ti_last_ride_summary';
const String kWidgetKeyLastRideDistance = 'ti_last_ride_distance';

/// Fuel log widget keys.
const String kWidgetKeyFuelAvgKml = 'ti_fuel_avg_kml';
const String kWidgetKeyFuelLastKml = 'ti_fuel_last_kml';
const String kWidgetKeyFuelMonthSpend = 'ti_fuel_month_spend';
const String kWidgetKeyFuelMonthLiters = 'ti_fuel_month_liters';
const String kWidgetKeyFuelCostPerKm = 'ti_fuel_cost_per_km';
const String kWidgetKeyFuelLastFill = 'ti_fuel_last_fill';
const String kWidgetKeyFuelFillCount = 'ti_fuel_fill_count';
const String kWidgetKeyFuelRecent1 = 'ti_fuel_recent_1';
const String kWidgetKeyFuelRecent2 = 'ti_fuel_recent_2';
const String kWidgetKeyFuelRecent3 = 'ti_fuel_recent_3';
const String kWidgetKeyFuelHasData = 'ti_fuel_has_data';

/// Maintenance widget keys.
const String kWidgetKeyBikeName = 'ti_bike_name';
const String kWidgetKeyServiceLabel = 'ti_service_label';
const String kWidgetKeyServiceSummary = 'ti_service_summary';
const String kWidgetKeyKmUntilDue = 'ti_km_until_due';
const String kWidgetKeyKmUntilDueRaw = 'ti_km_until_due_raw';
const String kWidgetKeyOverdue = 'ti_overdue';
const String kWidgetKeyMaintenanceUpdatedAt = 'ti_maintenance_updated_at';
const String kWidgetKeyMaintOdo = 'ti_maint_odo';
const String kWidgetKeyMaintItem1Label = 'ti_maint_item_1_label';
const String kWidgetKeyMaintItem1Due = 'ti_maint_item_1_due';
const String kWidgetKeyMaintItem1Overdue = 'ti_maint_item_1_overdue';
const String kWidgetKeyMaintItem2Label = 'ti_maint_item_2_label';
const String kWidgetKeyMaintItem2Due = 'ti_maint_item_2_due';
const String kWidgetKeyMaintItem2Overdue = 'ti_maint_item_2_overdue';
const String kWidgetKeyMaintItem3Label = 'ti_maint_item_3_label';
const String kWidgetKeyMaintItem3Due = 'ti_maint_item_3_due';
const String kWidgetKeyMaintItem3Overdue = 'ti_maint_item_3_overdue';
const String kWidgetKeyMaintItem4Label = 'ti_maint_item_4_label';
const String kWidgetKeyMaintItem4Due = 'ti_maint_item_4_due';
const String kWidgetKeyMaintItem4Overdue = 'ti_maint_item_4_overdue';

/// Apex Hunter (cornering telemetry) widget keys.
const String kWidgetKeyMaxLeanLeft = 'ti_max_lean_left';
const String kWidgetKeyMaxLeanLeftRaw = 'ti_max_lean_left_raw';
const String kWidgetKeyMaxLeanRight = 'ti_max_lean_right';
const String kWidgetKeyMaxLeanRightRaw = 'ti_max_lean_right_raw';
const String kWidgetKeyLeanRating = 'ti_lean_rating';
const String kWidgetKeyLeanSymmetry = 'ti_lean_symmetry';
const String kWidgetKeyApexUpdatedAt = 'ti_apex_updated_at';

/// Theme keys: the active palette as `#AARRGGBB` hex strings, plus whether it
/// is a dark palette. Native widgets read
/// these at render time and fall back to their built-in Carbon Mono colors
/// when a key is missing (widget placed before the app ever ran).
const String kWidgetKeyThemeBackground = 'ti_theme_background';
const String kWidgetKeyThemeSurface = 'ti_theme_surface';
const String kWidgetKeyThemeBorder = 'ti_theme_border';
const String kWidgetKeyThemeInk = 'ti_theme_ink';
const String kWidgetKeyThemePrimary = 'ti_theme_primary';
const String kWidgetKeyThemeOnPrimary = 'ti_theme_on_primary';
const String kWidgetKeyThemeAccent = 'ti_theme_accent';
const String kWidgetKeyThemeTextPrimary = 'ti_theme_text_primary';
const String kWidgetKeyThemeTextMuted = 'ti_theme_text_muted';
const String kWidgetKeyThemeTextTertiary = 'ti_theme_text_tertiary';
const String kWidgetKeyThemeDanger = 'ti_theme_danger';
const String kWidgetKeyThemeIsDark = 'ti_theme_is_dark';

/// Shown by both platforms before the app has ever published anything. Native
/// code has its own copy as a defensive default; a "signed out"/"no bikes"
/// refresh publishes it (and the localized `widgetNoData` /
/// `widgetNoServiceData`) rather than leaving a previous account's numbers.
const String kWidgetPlaceholderValue = '—';

// ---------------------------------------------------------------------------
// Pure formatting helpers.
//
// Deliberately top-level (not methods) so they are unit-testable without any
// plugin, platform channel or Firebase in play — see
// test/core/services/home_widget_service_test.dart.
// ---------------------------------------------------------------------------

/// A distance rendered for a home-screen widget: `'0 km'`, `'128.4 km'`,
/// `'12,480 km'`, or in miles when [imperial] (the rider's km/mi choice).
///
/// Widgets are glanceable, not precise instruments, so this trades decimals
/// for width as the number grows: one decimal below 1000, whole units
/// with thousands separators above. Non-finite and negative inputs (a corrupt
/// row, a bad subtraction) collapse to `'0 km'` rather than rendering `NaN`
/// on someone's home screen.
String formatKm(double km, {bool imperial = false}) {
  final unit = imperial ? 'mi' : 'km';
  final v = imperial ? km * kmToMi : km;
  if (v.isNaN || v.isInfinite || v < 0.05) return '0 $unit';
  if (v < 1000) return '${v.toStringAsFixed(1)} $unit';
  return '${_withThousandsSeparator(v.round())} $unit';
}

/// `'0 rides'` / `'1 ride'` / `'42 rides'`. Negatives clamp to zero.
String formatRideCount(int count, AppLocalizations l10n) =>
    l10n.rideCountLabel(count < 0 ? 0 : count);

/// The one-line "what's next" sentence on the maintenance widget.
///
/// [kmUntilDue] is signed distance-to-limit as computed by
/// [nextServiceDue]; when [daysUntilDue] is given the sentence is in days
/// instead (a time-driven check). When [overdue] is true the caller may pass either the
/// negative remainder or its magnitude, so this normalises with `abs()` and
/// lets [overdue] — not the sign — decide the wording. `kmUntilDue <= 0`
/// without [overdue] means "at the limit but not past the hard threshold",
/// which reads as due now rather than overdue.
String formatNextServiceSummary({
  required String serviceLabel,
  required double kmUntilDue,
  required bool overdue,
  required AppLocalizations l10n,
  bool imperial = false,
  int? daysUntilDue,
}) {
  final label = serviceLabel.trim().isEmpty
      ? l10n.widgetServiceFallback
      : serviceLabel.trim();
  if (daysUntilDue != null) {
    final days = l10n.widgetDays(daysUntilDue.abs());
    if (overdue) return l10n.widgetServiceOverdueBy(label, days);
    if (daysUntilDue <= 0) return l10n.widgetServiceDueNow(label);
    return l10n.widgetServiceIn(label, days);
  }
  String dist(double km) => formatKm(km, imperial: imperial);
  if (overdue) {
    return l10n.widgetServiceOverdueBy(label, dist(kmUntilDue.abs()));
  }
  if (kmUntilDue.isNaN || kmUntilDue <= 0) {
    return l10n.widgetServiceDueNow(label);
  }
  return l10n.widgetServiceIn(label, dist(kmUntilDue));
}

String _withThousandsSeparator(int value) {
  final digits = value.abs().toString();
  final buffer = StringBuffer(value < 0 ? '-' : '');
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buffer.write(',');
    buffer.write(digits[i]);
  }
  return buffer.toString();
}

/// Renders a lean angle: `'42°'`, `'0°'`. Non-finite or negative collapses to `'0°'`.
String formatLeanAngle(double deg) {
  if (deg.isNaN || deg.isInfinite || deg < 0) return '0°';
  return '${deg.round()}°';
}

/// Computes cornering balance symmetry percentage: e.g. `'95%'`.
/// Clamped to 0..100. Returns '100%' if both are 0.
String calculateLeanSymmetry(double left, double right) {
  final l = left.isNaN || left.isInfinite || left < 0 ? 0.0 : left;
  final r = right.isNaN || right.isInfinite || right < 0 ? 0.0 : right;
  if (l == 0 && r == 0) return '100%';
  final maxVal = math.max(l, r);
  final minVal = math.min(l, r);
  if (maxVal == 0) return '100%';
  final ratio = (minVal / maxVal) * 100;
  return '${ratio.clamp(0, 100).round()}%';
}

/// Resolves lean rating label:
/// >= 42° -> 'KNEE DOWN'
/// >= 32° -> 'SPORT'
/// >= 20° -> 'CANYON'
/// else -> 'STREET'
String resolveLeanRating(double maxDeg) {
  if (maxDeg.isNaN || maxDeg.isInfinite || maxDeg < 0) return 'STREET';
  if (maxDeg >= 42) return 'KNEE DOWN';
  if (maxDeg >= 32) return 'SPORT';
  if (maxDeg >= 20) return 'CANYON';
  return 'STREET';
}

/// `#AARRGGBB`, upper-case — the one color format both `Color.parseColor`
/// (Android) and the Swift widget's hex parser read.
String widgetColorHex(Color color) =>
    '#${color.toARGB32().toRadixString(16).padLeft(8, '0').toUpperCase()}';

/// The theme payload published for the native widgets: [palette]'s colors as
/// hex strings keyed by the `kWidgetKeyTheme*` constants, plus brightness.
///
/// "ink" is the palette's text-primary color (what the widgets draw their
/// main figures in) — not [AppColorPalette.ink], which is a fill token whose
/// role flips between palettes. "on primary" is exactly what a filled primary
/// button uses.
Map<String, Object> widgetThemeData(AppColorPalette palette) => {
      kWidgetKeyThemeBackground: widgetColorHex(palette.background),
      kWidgetKeyThemeSurface: widgetColorHex(palette.surface),
      kWidgetKeyThemeBorder: widgetColorHex(palette.border),
      kWidgetKeyThemeInk: widgetColorHex(palette.textPrimary),
      kWidgetKeyThemePrimary: widgetColorHex(palette.primary),
      kWidgetKeyThemeOnPrimary:
          widgetColorHex(AppTheme.primaryButtonForeground(palette)),
      kWidgetKeyThemeAccent: widgetColorHex(palette.secondary),
      kWidgetKeyThemeTextPrimary: widgetColorHex(palette.textPrimary),
      kWidgetKeyThemeTextMuted: widgetColorHex(palette.textSecondary),
      kWidgetKeyThemeTextTertiary: widgetColorHex(palette.textTertiary),
      kWidgetKeyThemeDanger: widgetColorHex(palette.danger),
      kWidgetKeyThemeIsDark: palette.isDark,
    };

/// Kilometres ridden in the rolling 7 days ending at [now] (defaults to
/// wall-clock now). Rolling rather than calendar-week so the widget never
/// resets to zero mid-Monday-morning commute.
double weeklyDistanceKm(List<RideEntity> rides, {DateTime? now}) {
  final cutoff = (now ?? DateTime.now()).subtract(const Duration(days: 7));
  return rides
      .where((r) => r.startTime.isAfter(cutoff) && r.distanceKm.isFinite)
      .fold<double>(0, (sum, r) => sum + (r.distanceKm > 0 ? r.distanceKm : 0));
}

/// Kilometres ridden in the current calendar month.
double monthlyDistanceKm(List<RideEntity> rides, {DateTime? now}) {
  final t = now ?? DateTime.now();
  final start = DateTime(t.year, t.month);
  final end = DateTime(t.year, t.month + 1);
  return rides
      .where((r) =>
          !r.startTime.isBefore(start) &&
          r.startTime.isBefore(end) &&
          r.distanceKm.isFinite)
      .fold<double>(0, (sum, r) => sum + (r.distanceKm > 0 ? r.distanceKm : 0));
}

/// Compact duration string (`0m`, `42m`, `3h 15m`, `124h`) for widget cells.
String formatDurationCompact(int totalSeconds) {
  if (totalSeconds <= 0) return '0m';
  if (totalSeconds < 60) return '${totalSeconds}s';
  final totalMinutes = totalSeconds ~/ 60;
  final hours = totalMinutes ~/ 60;
  final mins = totalMinutes % 60;
  if (hours == 0) return '${mins}m';
  if (hours >= 100 || mins == 0) return '${hours}h';
  return '${hours}h ${mins}m';
}

/// Speed formatted as `42 km/h` or `26 mph`.
String formatSpeed(double kmh, {bool imperial = false}) {
  final unit = imperial ? 'mph' : 'km/h';
  final v = imperial ? kmh * kmToMi : kmh;
  if (v.isNaN || v.isInfinite || v < 0.5) return '0 $unit';
  return '${v.round()} $unit';
}

/// Peak lateral cornering G formatted as `0.72 g` or placeholder when absent.
String formatPeakLateralG(double g) {
  if (g.isNaN || g.isInfinite || g <= 0.01) return kWidgetPlaceholderValue;
  return '${g.toStringAsFixed(2)} g';
}

/// Short date like `18 Dec`, using English month names and Western digits.
String formatShortWidgetDate(DateTime dt) {
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  return '${dt.day} ${months[dt.month - 1]}';
}

/// Fuel economy formatted in `km/L` or `mpg`.
String formatFuelEfficiency(double? kmPerLiter, {bool imperial = false}) {
  if (kmPerLiter == null ||
      kmPerLiter.isNaN ||
      kmPerLiter.isInfinite ||
      kmPerLiter <= 0) {
    return kWidgetPlaceholderValue;
  }
  if (imperial) {
    return '${FuelUnits.kmPerLitreToMpg(kmPerLiter).toStringAsFixed(1)} mpg';
  }
  return '${kmPerLiter.toStringAsFixed(1)} km/L';
}

/// Fuel volume formatted as `4.2 L` or `1.1 gal`.
String formatFuelVolume(double liters, {bool imperial = false}) {
  if (liters.isNaN || liters.isInfinite || liters <= 0) {
    return imperial ? '0 gal' : '0 L';
  }
  final v = imperial ? liters / FuelUnits.litresPerUsGallon : liters;
  final s = v.toStringAsFixed(v >= 10 ? 1 : 2);
  final trimmed =
      s.replaceFirst(RegExp(r'0+$'), '').replaceFirst(RegExp(r'\.$'), '');
  return '$trimmed ${imperial ? 'gal' : 'L'}';
}

/// Compact amount (`৳0`, `৳8.5`, `৳1,450`, `€17.50`).
String formatCurrencyCompact(double amount, {String currency = kTaka}) =>
    money(amount.isFinite && amount > 0 ? amount : 0, currency,
        taka: (v) => v < 0.05
            ? '0'
            : v < 10
                ? v.toStringAsFixed(1)
                : _withThousandsSeparator(v.round()));

/// Running fuel cost per distance (`৳3.10/km` or `৳4.99/mi`).
String formatFuelCostPerDistance(double? costPerKm,
    {bool imperial = false, String currency = kTaka}) {
  if (costPerKm == null ||
      costPerKm.isNaN ||
      costPerKm.isInfinite ||
      costPerKm <= 0) {
    return kWidgetPlaceholderValue;
  }
  final rate = imperial ? FuelUnits.costPerKmToPerMile(costPerKm) : costPerKm;
  return '${moneyRate(rate, currency)}/${imperial ? 'mi' : 'km'}';
}

/// One-line summary of the most recent ride (`18.4 km · 32m · 18 Dec`).
String formatLastRideSummary(RideEntity ride, {bool imperial = false}) {
  final dist = formatKm(ride.distanceKm, imperial: imperial);
  final dur = ride.durationSeconds;
  final date = formatShortWidgetDate(ride.startTime);
  if (dur != null && dur > 0) {
    return '$dist · ${formatDurationCompact(dur)} · $date';
  }
  return '$dist · $date';
}

/// Seven-day rolling chart series ending on [now]'s day (6 days ago → today),
/// serialised as comma-separated labels, 0..1 ratios, and rounded values.
({String labels, String ratios, String kms}) computeSevenDayChartData(
  List<RideEntity> rides, {
  DateTime? now,
  bool imperial = false,
}) {
  const weekdayLetters = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
  final t = now ?? DateTime.now();
  final today = DateTime(t.year, t.month, t.day);
  final from = DateTime(today.year, today.month, today.day - 6);
  final points = dailyDistance(rides, from: from, to: today);
  var peak = 0.0;
  for (final p in points) {
    if (p.value.isFinite && p.value > peak) peak = p.value;
  }
  final labels = <String>[];
  final ratios = <String>[];
  final kms = <String>[];
  for (final p in points) {
    final d = p.date ?? today;
    labels.add(weekdayLetters[d.weekday - 1]);
    final v = p.value.isFinite && p.value > 0 ? p.value : 0.0;
    final ratio = peak > 0 ? (v / peak).clamp(0.0, 1.0) : 0.0;
    ratios.add(ratio.toStringAsFixed(2));
    final unitVal = imperial ? v * kmToMi : v;
    kms.add(unitVal < 0.5 ? '0' : '${unitVal.round()}');
  }
  return (
    labels: labels.join(','),
    ratios: ratios.join(','),
    kms: kms.join(','),
  );
}

/// Snapshot of a bike's fuel economy, this month's spend, and recent fills.
({
  double monthSpend,
  double monthLiters,
  FuelSummary summary,
  String? lastFillLine,
  List<String> recentLines,
}) computeFuelWidgetSnapshot(
  List<FuelLogEntity> bikeLogs, {
  DateTime? now,
  bool imperial = false,
  String currency = kTaka,
  int recentLimit = 3,
}) {
  if (bikeLogs.isEmpty) {
    return (
      monthSpend: 0,
      monthLiters: 0,
      summary: FuelSummary.empty,
      lastFillLine: null,
      recentLines: const [],
    );
  }
  final sorted = [...bikeLogs]..sort((a, b) => compareFills(b, a));
  final t = now ?? DateTime.now();
  final monthStart = DateTime(t.year, t.month);
  final monthEnd = DateTime(t.year, t.month + 1);
  var monthSpend = 0.0;
  var monthLiters = 0.0;
  for (final l in sorted) {
    if (!l.filledAt.isBefore(monthStart) && l.filledAt.isBefore(monthEnd)) {
      if (l.totalCost.isFinite && l.totalCost > 0) monthSpend += l.totalCost;
      if (l.liters.isFinite && l.liters > 0) monthLiters += l.liters;
    }
  }
  final summary = summarizeFuel(sorted);
  final efficiencyById = kmPerLiterByFill(sorted);

  String formatRow(FuelLogEntity l) {
    final date = formatShortWidgetDate(l.filledAt);
    final vol = formatFuelVolume(l.liters, imperial: imperial);
    final cost = formatCurrencyCompact(l.totalCost, currency: currency);
    final eff = efficiencyById[l.id];
    if (eff != null && eff.isFinite && eff > 0) {
      return '$date · $vol · $cost · ${formatFuelEfficiency(eff, imperial: imperial)}';
    }
    return '$date · $vol · $cost';
  }

  final recentLines = sorted.take(recentLimit).map(formatRow).toList();
  return (
    monthSpend: monthSpend,
    monthLiters: monthLiters,
    summary: summary,
    lastFillLine: recentLines.isEmpty ? null : recentLines.first,
    recentLines: recentLines,
  );
}

/// Top [limit] non-fuel, known maintenance checks formatted for multi-row
/// widgets, sorted by urgency.
List<({String label, String dueText, bool overdue})> topMaintenanceChecks(
  List<CheckForecast> forecasts,
  AppLocalizations l10n, {
  bool imperial = false,
  int limit = 4,
}) {
  final out = <({String label, String dueText, bool overdue})>[];
  for (final f in forecasts) {
    if (f.serviceType.isLowStakes || f.status == ReminderStatus.unknown) {
      continue;
    }
    out.add((
      label: forecastLabel(f, l10n),
      dueText: _compactCheckDue(f, l10n, imperial),
      overdue: f.status == ReminderStatus.overdue,
    ));
    if (out.length >= limit) break;
  }
  return out;
}

String _compactCheckDue(
  CheckForecast f,
  AppLocalizations l10n,
  bool imperial,
) {
  final km = f.kmLeft;
  final days = f.daysLeft;
  if (f.status == ReminderStatus.overdue) {
    if (km != null &&
        km <= 0 &&
        (f.trigger != DueTrigger.time || days == null)) {
      return l10n.rowOverBy(distLabelLong(-km, imperial));
    }
    if (days != null && days < 0) return l10n.rowOverDays(-days);
    if (km != null && km <= 0) {
      return l10n.rowOverBy(distLabelLong(-km, imperial));
    }
  }
  if (days == 0) return l10n.maintDueToday;
  if (f.trigger == DueTrigger.time && days != null) {
    return l10n.rowLeftDays(days);
  }
  if (km != null) return l10n.rowLeftKm(distLabelLong(km, imperial));
  if (days != null) return l10n.rowLeftDays(days);
  return '';
}

/// Aggregate analytics payload derived purely from local rides & fuel logs.
({
  double weeklyKm,
  double monthlyKm,
  double totalKm,
  int rideCount,
  double avgSpeedKmh,
  double topSpeedKmh,
  int totalDurationSec,
  int avgScore,
  int streakDays,
  double peakLateralG,
  RideEntity? lastRide,
  String dayLabels,
  String dayRatios,
  String dayKms,
}) computeAnalyticsWidgetSnapshot(
  List<RideEntity> rides, {
  DateTime? now,
  bool imperial = false,
}) {
  final t = now ?? DateTime.now();
  final stats = computeRiderStats(rides: rides, bikes: const []);
  final totalDurationSec = rides.fold<int>(
    0,
    (sum, r) => sum + ((r.durationSeconds ?? 0) > 0 ? r.durationSeconds! : 0),
  );
  final streaks = ridingStreaks(rides, now: t);
  final peakLateralG = rides.fold<double>(
    0,
    (m, r) => (r.peakLateralG ?? 0) > m ? r.peakLateralG! : m,
  );
  final chart = computeSevenDayChartData(rides, now: t, imperial: imperial);
  return (
    weeklyKm: weeklyDistanceKm(rides, now: t),
    monthlyKm: monthlyDistanceKm(rides, now: t),
    totalKm: stats.totalDistanceKm,
    rideCount: stats.totalRides,
    avgSpeedKmh: stats.allTimeAvgSpeedKmh,
    topSpeedKmh: stats.allTimeTopSpeedKmh,
    totalDurationSec: totalDurationSec,
    avgScore: rides.isEmpty ? 0 : stats.avgRidingScore.round(),
    streakDays: streaks.current,
    peakLateralG: peakLateralG,
    lastRide: stats.allRides.firstOrNull,
    dayLabels: chart.labels,
    dayRatios: chart.ratios,
    dayKms: chart.kms,
  );
}

/// The single service the maintenance widget should nag about.
class NextServiceDue {
  final ServiceType serviceType;
  final String label;

  /// Distance left before the limit, negative once past it; null for a
  /// check tracked by time alone.
  final double? kmUntilDue;

  /// Days left before the time limit, negative once past it; null for a
  /// km-only check.
  final int? daysUntilDue;

  /// The time limit comes first, so the widget should talk in days.
  final bool byTime;
  final bool overdue;

  const NextServiceDue({
    required this.serviceType,
    required this.label,
    this.kmUntilDue,
    this.daysUntilDue,
    this.byTime = false,
    required this.overdue,
  });
}

/// The widget's headline, from the same forecast the maintenance page uses
/// (issues §94.1: it used to keep its own 6-type km table and ignore the
/// rider's intervals and enabled checks). Null when nothing is tracked or
/// known yet.
NextServiceDue? nextServiceDue(
    List<CheckForecast> forecasts, AppLocalizations l10n) {
  final f = upNext(forecasts);
  if (f == null) return null;
  final byTime =
      f.daysLeft != null && (f.kmLeft == null || f.trigger == DueTrigger.time);
  return NextServiceDue(
    serviceType: f.serviceType,
    label: forecastLabel(f, l10n),
    kmUntilDue: f.kmLeft,
    daysUntilDue: f.daysLeft,
    byTime: byTime,
    overdue: f.status == ReminderStatus.overdue,
  );
}

// ---------------------------------------------------------------------------
// The service.
// ---------------------------------------------------------------------------

/// Publishes home-screen widget data for Android App Widgets and iOS WidgetKit.
///
/// **Every public method is no-op safe.** `home_widget` throws whenever the
/// platform side isn't there — unit tests with no plugin registered, iOS
/// before the widget extension target has been added to the Xcode project,
/// Android launchers with no widget placed, desktop/web. A home-screen widget
/// failing to refresh is cosmetic; it must never take down app startup or a
/// ride save, so everything here catches, logs and returns.
class HomeWidgetService {
  HomeWidgetService({
    RideDao? rideDao,
    BikeDao? bikeDao,
    MaintenanceForecastRepository? forecasts,
    FuelLogDao? fuelLogDao,
  })  : _rideDao = rideDao ?? RideDao(),
        _bikeDao = bikeDao ?? BikeDao(),
        _forecasts = forecasts ?? MaintenanceForecastRepository(),
        _fuelLogDao = fuelLogDao ?? FuelLogDao();

  final RideDao _rideDao;
  final BikeDao _bikeDao;
  final MaintenanceForecastRepository _forecasts;
  final FuelLogDao _fuelLogDao;

  static final HomeWidgetService instance = HomeWidgetService();

  /// Must match the App Group added to BOTH the Runner and ThrottleIQWidget
  /// targets in Xcode (see ios/ThrottleIQWidget/README.md). Ignored on Android.
  static const String appGroupId = 'group.com.bft.throttleiq';

  /// Android provider class names (relative to `com.bft.throttleiq`) and the
  /// iOS WidgetKit `kind` strings. Both sides must match the native sources.
  static const String androidStartRideWidget = 'StartRideWidgetProvider';
  static const String androidStartRideDashboardWidget =
      'StartRideDashboardWidgetProvider';
  static const String androidRideStatsWidget = 'RideStatsWidgetProvider';
  static const String androidAnalyticsWidget = 'AnalyticsWidgetProvider';
  static const String androidMaintenanceWidget = 'MaintenanceWidgetProvider';
  static const String androidMaintenanceOverviewWidget =
      'MaintenanceOverviewWidgetProvider';
  static const String androidAutoTrackingWidget = 'AutoTrackingWidgetProvider';
  static const String androidApexHunterWidget = 'ApexHunterWidgetProvider';
  static const String androidFuelLogWidget = 'FuelLogWidgetProvider';
  static const String androidFuelSummaryWidget = 'FuelSummaryWidgetProvider';
  static const String iosStartRideWidget = 'ThrottleIQStartRideWidget';
  static const String iosCockpitWidget = 'ThrottleIQCockpitWidget';
  static const String iosRideStatsWidget = 'ThrottleIQRideStatsWidget';
  static const String iosAnalyticsWidget = 'ThrottleIQAnalyticsWidget';
  static const String iosMaintenanceWidget = 'ThrottleIQMaintenanceWidget';
  static const String iosAutoTrackingWidget = 'ThrottleIQAutoTrackingWidget';
  static const String iosApexHunterWidget = 'ThrottleIQApexHunterWidget';
  static const String iosFuelLogWidget = 'ThrottleIQFuelLogWidget';

  static const String _androidPackage = 'com.bft.throttleiq';

  bool _appGroupSet = false;

  /// The last theme handed to [publishTheme], re-saved on every full refresh
  /// so the widgets never render a refreshed panel in a stale theme.
  Map<String, Object>? _themeData;

  /// Publishes [palette] as the widgets' color theme and re-renders every
  /// widget. Called by [homeWidgetThemeSyncProvider] on each appearance
  /// change. No-op safe, like everything else here.
  Future<void> publishTheme(AppColorPalette palette) async {
    final data = widgetThemeData(palette);
    if (_mapEquals(data, _themeData)) return;
    _themeData = data;
    try {
      await _saveTheme();
      await refreshAllWidgets();
    } catch (e, s) {
      _log('publishTheme failed', e, s);
    }
  }

  /// The theme most recently published, for tests.
  @visibleForTesting
  Map<String, Object>? get publishedThemeData => _themeData;

  Future<void> _saveTheme() async {
    final data = _themeData;
    if (data == null) return;
    await Future.wait([
      for (final e in data.entries) _save(e.key, e.value),
    ]);
  }

  static bool _mapEquals(Map<String, Object> a, Map<String, Object>? b) {
    if (b == null || a.length != b.length) return false;
    for (final e in a.entries) {
      if (b[e.key] != e.value) return false;
    }
    return true;
  }

  /// Call once on app start. Safe to call again.
  Future<void> initialize() async {
    if (_appGroupSet) return;
    try {
      await HomeWidget.setAppGroupId(appGroupId);
      _appGroupSet = true;
    } catch (e, s) {
      _log('setAppGroupId failed', e, s);
    }
  }

  /// One-shot startup entry point: initialise, then push whatever the local
  /// database already knows. Deliberately the only thing `main()` has to call.
  Future<void> bootstrap() async {
    await initialize();
    await refreshFromLocalData();
  }

  /// The URI the "Start ride" widget launches the app with.
  static final Uri startRideUri = Uri.parse('throttleiq://startride');

  /// The URI the "Start Auto-Tracking" widget launches the app with.
  static final Uri autoTrackingUri = Uri.parse('throttleiq://autotracking');

  /// The URI the "Apex Hunter" widget launches the app with.
  static final Uri apexHunterUri = Uri.parse('throttleiq://apexhunter');

  /// The URI the "Log fuel" widget launches the app with.
  static final Uri fuelLogUri = Uri.parse('throttleiq://fuellog');

  /// The URI the Fuel Economy card launches to open full fuel history.
  static final Uri fuelHistoryUri = Uri.parse('throttleiq://fuel');

  /// The URI the Ride Stats widget launches the app with.
  static final Uri statsUri = Uri.parse('throttleiq://stats');

  /// The URI the Analytics Dashboard widget launches the app with.
  static final Uri analyticsUri = Uri.parse('throttleiq://analytics');

  /// The URI the Maintenance widget launches the app with.
  static final Uri maintenanceUri = Uri.parse('throttleiq://maintenance');

  static bool _matchesHost(Uri? uri, String host) =>
      uri != null && uri.scheme == 'throttleiq' && uri.host == host;

  /// Whether [uri] is the widget's start-ride request.
  ///
  /// Compares scheme + host rather than the whole string: Android and iOS
  /// hand the URI back with slightly different trailing-slash treatment, and
  /// a raw `==` misses one of them.
  static bool isStartRideUri(Uri? uri) => _matchesHost(uri, 'startride');

  /// Whether [uri] is the widget's start-auto-tracking request.
  static bool isAutoTrackingUri(Uri? uri) => _matchesHost(uri, 'autotracking');

  /// Whether [uri] is the widget's apex hunter request.
  static bool isApexHunterUri(Uri? uri) => _matchesHost(uri, 'apexhunter');

  /// Whether [uri] is the widget's log-a-fill-up request.
  static bool isFuelLogUri(Uri? uri) => _matchesHost(uri, 'fuellog');

  /// Whether [uri] opens the active bike's fuel history screen.
  static bool isFuelHistoryUri(Uri? uri) => _matchesHost(uri, 'fuel');

  /// Whether [uri] opens the Rides tab (stats / history).
  static bool isStatsUri(Uri? uri) => _matchesHost(uri, 'stats');

  /// Whether [uri] opens the Rides → Analytics sub-tab.
  static bool isAnalyticsUri(Uri? uri) => _matchesHost(uri, 'analytics');

  /// Whether [uri] opens the active bike's maintenance page.
  static bool isMaintenanceUri(Uri? uri) => _matchesHost(uri, 'maintenance');

  Future<void> _registerHandler(
    String name,
    bool Function(Uri?) matches,
    VoidCallback assign,
  ) async {
    assign();
    try {
      final launched = await HomeWidget.initiallyLaunchedFromHomeWidget();
      if (matches(launched)) _dispatch(launched);
      _listenForClicks();
    } catch (e, s) {
      _log('$name failed', e, s);
    }
  }

  /// Fires [onStartRide] when the app is opened from the start-ride widget —
  /// both for a cold launch and for a tap while the app is already alive.
  ///
  /// Wrapped so a platform that has no widget support (or a launch with no
  /// URI at all, i.e. a normal icon tap) is a silent no-op rather than an
  /// error on every start.
  Future<void> registerStartRideHandler(VoidCallback onStartRide) =>
      _registerHandler('registerStartRideHandler', isStartRideUri,
          () => _onStartRide = onStartRide);

  /// Fires [onStartAutoTracking] when the app is opened from the
  /// Start-Auto-Tracking widget — same cold-launch-and-live-tap coverage as
  /// [registerStartRideHandler], and the same no-op-on-failure contract.
  Future<void> registerAutoTrackingHandler(VoidCallback onStartAutoTracking) =>
      _registerHandler('registerAutoTrackingHandler', isAutoTrackingUri,
          () => _onAutoTracking = onStartAutoTracking);

  /// Fires [onFuelLog] when the app is opened from the Log-fuel widget —
  /// same coverage and no-op-on-failure contract as [registerStartRideHandler].
  Future<void> registerFuelLogHandler(VoidCallback onFuelLog) =>
      _registerHandler(
          'registerFuelLogHandler', isFuelLogUri, () => _onFuelLog = onFuelLog);

  /// Fires [onFuelHistory] when tapping the fuel card body opens fuel logs.
  Future<void> registerFuelHistoryHandler(VoidCallback onFuelHistory) =>
      _registerHandler('registerFuelHistoryHandler', isFuelHistoryUri,
          () => _onFuelHistory = onFuelHistory);

  /// Fires [onStats] when tapping the Ride Stats widget.
  Future<void> registerStatsHandler(VoidCallback onStats) => _registerHandler(
      'registerStatsHandler', isStatsUri, () => _onStats = onStats);

  /// Fires [onAnalytics] when tapping the Analytics or Apex Hunter widgets.
  Future<void> registerAnalyticsHandler(VoidCallback onAnalytics) =>
      _registerHandler(
          'registerAnalyticsHandler',
          (uri) => isAnalyticsUri(uri) || isApexHunterUri(uri),
          () => _onAnalytics = onAnalytics);

  /// Fires [onMaintenance] when tapping a Maintenance widget.
  Future<void> registerMaintenanceHandler(VoidCallback onMaintenance) =>
      _registerHandler('registerMaintenanceHandler', isMaintenanceUri,
          () => _onMaintenance = onMaintenance);

  VoidCallback? _onStartRide;
  VoidCallback? _onAutoTracking;
  VoidCallback? _onFuelLog;
  VoidCallback? _onFuelHistory;
  VoidCallback? _onStats;
  VoidCallback? _onAnalytics;
  VoidCallback? _onMaintenance;

  /// The one live-tap subscription, shared by every handler (issues
  /// §101.C9). Each `HomeWidget.widgetClicked` call is a fresh
  /// `receiveBroadcastStream()` on the same EventChannel, and a second
  /// listen replaces the first's platform handler — so the auto-tracking
  /// listener used to silently cut off live Start-ride taps.
  StreamSubscription<Uri?>? _clickSub;

  void _listenForClicks() {
    _clickSub ??= HomeWidget.widgetClicked.listen(
      dispatchWidgetUri,
      onError: (Object e, StackTrace s) => _log('widgetClicked error', e, s),
    );
  }

  void _dispatch(Uri? uri) => dispatchWidgetUri(uri);

  /// Routes a widget launch URI to the handler registered for it.
  @visibleForTesting
  void dispatchWidgetUri(Uri? uri) {
    if (isStartRideUri(uri)) {
      _onStartRide?.call();
    } else if (isAutoTrackingUri(uri)) {
      _onAutoTracking?.call();
    } else if (isFuelLogUri(uri)) {
      _onFuelLog?.call();
    } else if (isFuelHistoryUri(uri)) {
      _onFuelHistory?.call();
    } else if (isStatsUri(uri)) {
      _onStats?.call();
    } else if (isAnalyticsUri(uri) || isApexHunterUri(uri)) {
      _onAnalytics?.call();
    } else if (isMaintenanceUri(uri)) {
      _onMaintenance?.call();
    }
  }

  /// Sets the handlers without touching the platform channel.
  @visibleForTesting
  void setHandlersForTesting({
    VoidCallback? onStartRide,
    VoidCallback? onAutoTracking,
    VoidCallback? onFuelLog,
    VoidCallback? onFuelHistory,
    VoidCallback? onStats,
    VoidCallback? onAnalytics,
    VoidCallback? onMaintenance,
  }) {
    _onStartRide = onStartRide;
    _onAutoTracking = onAutoTracking;
    _onFuelLog = onFuelLog;
    _onFuelHistory = onFuelHistory;
    _onStats = onStats;
    _onAnalytics = onAnalytics;
    _onMaintenance = onMaintenance;
  }

  Future<void> publishRideStats({
    required double weeklyKm,
    required double totalKm,
    required int rideCount,
  }) async {
    try {
      final (l10n, imperial) = await _displayPrefs();
      await Future.wait([
        _save(kWidgetKeyWeeklyKm, formatKm(weeklyKm, imperial: imperial)),
        _save(kWidgetKeyWeeklyKmRaw, weeklyKm),
        _save(kWidgetKeyTotalKm, formatKm(totalKm, imperial: imperial)),
        _save(kWidgetKeyTotalKmRaw, totalKm),
        _save(kWidgetKeyRideCount, formatRideCount(rideCount, l10n)),
        _save(kWidgetKeyRideCountRaw, rideCount),
        _save(kWidgetKeyStatsUpdatedAt, DateTime.now().toIso8601String()),
      ]);
      await _updateMany([
        (android: androidRideStatsWidget, ios: iosRideStatsWidget),
        (android: androidAnalyticsWidget, ios: iosAnalyticsWidget),
        (
          android: androidStartRideDashboardWidget,
          ios: iosCockpitWidget,
        ),
      ]);
    } catch (e, s) {
      _log('publishRideStats failed', e, s);
    }
  }

  Future<void> publishAnalytics(List<RideEntity> rides) async {
    try {
      final (l10n, imperial) = await _displayPrefs();
      final snap = computeAnalyticsWidgetSnapshot(rides, imperial: imperial);
      await Future.wait([
        _save(
            kWidgetKeyMonthlyKm, formatKm(snap.monthlyKm, imperial: imperial)),
        _save(kWidgetKeyAvgSpeed,
            formatSpeed(snap.avgSpeedKmh, imperial: imperial)),
        _save(kWidgetKeyTopSpeed,
            formatSpeed(snap.topSpeedKmh, imperial: imperial)),
        _save(kWidgetKeyTotalDuration,
            formatDurationCompact(snap.totalDurationSec)),
        _save(kWidgetKeyAvgScore,
            rides.isEmpty ? kWidgetPlaceholderValue : '${snap.avgScore}/100'),
        _save(kWidgetKeyStreakDays, l10n.widgetStreakDays(snap.streakDays)),
        _save(kWidgetKeyStreakDaysRaw, snap.streakDays),
        _save(kWidgetKeyPeakLateralG, formatPeakLateralG(snap.peakLateralG)),
        _save(kWidgetKeyDayLabels, snap.dayLabels),
        _save(kWidgetKeyDayRatios, snap.dayRatios),
        _save(kWidgetKeyDayKms, snap.dayKms),
        _save(kWidgetKeyAnalyticsHasData, rides.isNotEmpty),
        _save(
          kWidgetKeyLastRideSummary,
          snap.lastRide == null
              ? l10n.noRidesYet
              : formatLastRideSummary(snap.lastRide!, imperial: imperial),
        ),
        _save(
          kWidgetKeyLastRideDistance,
          snap.lastRide == null
              ? kWidgetPlaceholderValue
              : formatKm(snap.lastRide!.distanceKm, imperial: imperial),
        ),
      ]);
      await _updateMany([
        (android: androidRideStatsWidget, ios: iosRideStatsWidget),
        (android: androidAnalyticsWidget, ios: iosAnalyticsWidget),
        (android: androidStartRideWidget, ios: iosStartRideWidget),
        (android: androidStartRideDashboardWidget, ios: iosCockpitWidget),
        (android: androidApexHunterWidget, ios: iosApexHunterWidget),
      ]);
    } catch (e, s) {
      _log('publishAnalytics failed', e, s);
    }
  }

  Future<void> publishActiveBike(BikeEntity? bike) async {
    try {
      final (l10n, imperial) = await _displayPrefs();
      await Future.wait([
        _save(kWidgetKeyActiveBikeName,
            bike == null ? l10n.widgetNoBike : bike.displayName),
        _save(
          kWidgetKeyActiveBikeOdo,
          bike == null
              ? kWidgetPlaceholderValue
              : distLabelLong(bike.currentOdometerKm, imperial),
        ),
      ]);
      await _updateMany([
        (android: androidStartRideWidget, ios: iosStartRideWidget),
        (android: androidStartRideDashboardWidget, ios: iosCockpitWidget),
      ]);
    } catch (e, s) {
      _log('publishActiveBike failed', e, s);
    }
  }

  Future<void> publishFuelStats({
    required BikeEntity? bike,
    required List<FuelLogEntity> bikeFuelLogs,
  }) async {
    try {
      final (l10n, imperial) = await _displayPrefs();
      final currency = await savedCurrency();
      final snap = computeFuelWidgetSnapshot(bikeFuelLogs,
          imperial: imperial, currency: currency);
      final hasFills = bikeFuelLogs.isNotEmpty;
      final recent = snap.recentLines;
      await Future.wait([
        _save(
          kWidgetKeyFuelAvgKml,
          formatFuelEfficiency(snap.summary.avgKmPerLiter, imperial: imperial),
        ),
        _save(
          kWidgetKeyFuelLastKml,
          formatFuelEfficiency(snap.summary.lastKmPerLiter, imperial: imperial),
        ),
        _save(kWidgetKeyFuelMonthSpend,
            formatCurrencyCompact(snap.monthSpend, currency: currency)),
        _save(kWidgetKeyFuelMonthLiters,
            formatFuelVolume(snap.monthLiters, imperial: imperial)),
        _save(
          kWidgetKeyFuelCostPerKm,
          formatFuelCostPerDistance(snap.summary.costPerKm,
              imperial: imperial, currency: currency),
        ),
        _save(
          kWidgetKeyFuelLastFill,
          snap.lastFillLine ?? l10n.widgetNoFuelData,
        ),
        _save(kWidgetKeyFuelFillCount, l10n.fuelFillCount(bikeFuelLogs.length)),
        _save(kWidgetKeyFuelRecent1, recent.isNotEmpty ? recent[0] : ''),
        _save(kWidgetKeyFuelRecent2, recent.length > 1 ? recent[1] : ''),
        _save(kWidgetKeyFuelRecent3, recent.length > 2 ? recent[2] : ''),
        _save(kWidgetKeyFuelHasData, hasFills),
        if (bike != null) _save(kWidgetKeyActiveBikeName, bike.displayName),
      ]);
      await _updateMany([
        (android: androidFuelLogWidget, ios: iosFuelLogWidget),
        (android: androidFuelSummaryWidget, ios: iosFuelLogWidget),
        (android: androidAnalyticsWidget, ios: iosAnalyticsWidget),
        (android: androidStartRideDashboardWidget, ios: iosCockpitWidget),
      ]);
    } catch (e, s) {
      _log('publishFuelStats failed', e, s);
    }
  }

  Future<void> publishMaintenance({
    required String bikeName,
    required String nextServiceLabel,
    required double kmUntilDue,
    required bool overdue,
    int? daysUntilDue,
    String? odometerText,
    List<({String label, String dueText, bool overdue})> checks = const [],
  }) async {
    try {
      final (l10n, imperial) = await _displayPrefs();
      final summary = formatNextServiceSummary(
        serviceLabel: nextServiceLabel,
        kmUntilDue: kmUntilDue,
        overdue: overdue,
        l10n: l10n,
        imperial: imperial,
        daysUntilDue: daysUntilDue,
      );
      await Future.wait([
        _save(
            kWidgetKeyBikeName,
            bikeName.trim().isEmpty
                ? kWidgetPlaceholderValue
                : bikeName.trim()),
        _save(kWidgetKeyServiceLabel, nextServiceLabel),
        _save(kWidgetKeyServiceSummary, summary),
        _save(kWidgetKeyKmUntilDue,
            formatKm(kmUntilDue.abs(), imperial: imperial)),
        _save(kWidgetKeyKmUntilDueRaw, kmUntilDue),
        _save(kWidgetKeyOverdue, overdue),
        _save(kWidgetKeyMaintenanceUpdatedAt, DateTime.now().toIso8601String()),
        _save(kWidgetKeyMaintOdo, odometerText ?? kWidgetPlaceholderValue),
        ..._saveCheckListFutures(checks),
      ]);
      await _updateMany([
        (android: androidMaintenanceWidget, ios: iosMaintenanceWidget),
        (android: androidMaintenanceOverviewWidget, ios: iosMaintenanceWidget),
        (android: androidStartRideDashboardWidget, ios: iosCockpitWidget),
      ]);
    } catch (e, s) {
      _log('publishMaintenance failed', e, s);
    }
  }

  List<Future<void>> _saveCheckListFutures(
    List<({String label, String dueText, bool overdue})> checks,
  ) {
    final keys = [
      (
        label: kWidgetKeyMaintItem1Label,
        due: kWidgetKeyMaintItem1Due,
        over: kWidgetKeyMaintItem1Overdue,
      ),
      (
        label: kWidgetKeyMaintItem2Label,
        due: kWidgetKeyMaintItem2Due,
        over: kWidgetKeyMaintItem2Overdue,
      ),
      (
        label: kWidgetKeyMaintItem3Label,
        due: kWidgetKeyMaintItem3Due,
        over: kWidgetKeyMaintItem3Overdue,
      ),
      (
        label: kWidgetKeyMaintItem4Label,
        due: kWidgetKeyMaintItem4Due,
        over: kWidgetKeyMaintItem4Overdue,
      ),
    ];
    final futures = <Future<void>>[];
    for (var i = 0; i < keys.length; i++) {
      final item = i < checks.length ? checks[i] : null;
      futures.add(_save(keys[i].label, item?.label ?? ''));
      futures.add(_save(keys[i].due, item?.dueText ?? ''));
      futures.add(_save(keys[i].over, item?.overdue ?? false));
    }
    return futures;
  }

  Future<void> publishApexHunter({
    required double maxLeanLeft,
    required double maxLeanRight,
  }) async {
    try {
      final maxLeft = maxLeanLeft.isNaN || maxLeanLeft < 0 ? 0.0 : maxLeanLeft;
      final maxRight =
          maxLeanRight.isNaN || maxLeanRight < 0 ? 0.0 : maxLeanRight;
      final maxAngle = math.max(maxLeft, maxRight);
      final rating = resolveLeanRating(maxAngle);
      final symmetry = calculateLeanSymmetry(maxLeft, maxRight);

      await Future.wait([
        _save(kWidgetKeyMaxLeanLeft, formatLeanAngle(maxLeft)),
        _save(kWidgetKeyMaxLeanLeftRaw, maxLeft),
        _save(kWidgetKeyMaxLeanRight, formatLeanAngle(maxRight)),
        _save(kWidgetKeyMaxLeanRightRaw, maxRight),
        _save(kWidgetKeyLeanRating, rating),
        _save(kWidgetKeyLeanSymmetry, symmetry),
        _save(kWidgetKeyApexUpdatedAt, DateTime.now().toIso8601String()),
      ]);
      await _update(
        androidName: androidApexHunterWidget,
        iOSName: iosApexHunterWidget,
      );
    } catch (e, s) {
      _log('publishApexHunter failed', e, s);
    }
    await _rememberLean(maxLeanLeft, maxLeanRight);
  }

  /// Mirrors the lean peaks into the app's own SharedPreferences, which is
  /// where [refreshFromLocalData] reads them back from. The widget store
  /// written by `_save` (an app-group / `HomeWidgetPreferences` file) is not
  /// the store `SharedPreferences.getInstance()` reads, so without this every
  /// refresh after a ride republished 0° over the ride's real figures.
  Future<void> _rememberLean(double left, double right) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setDouble(
          kWidgetKeyMaxLeanLeftRaw, left.isFinite && left > 0 ? left : 0.0);
      await prefs.setDouble(
          kWidgetKeyMaxLeanRightRaw, right.isFinite && right > 0 ? right : 0.0);
    } catch (e, s) {
      _log('remember lean failed', e, s);
    }
  }

  /// Resets all data widgets to their "nothing to show" state — used when
  /// signed out or when the rider has no bikes, so a previous account's
  /// numbers don't linger on the home screen.
  Future<void> publishPlaceholders() async {
    try {
      final (l10n, _) = await _displayPrefs();
      await Future.wait([
        _save(kWidgetKeyWeeklyKm, kWidgetPlaceholderValue),
        _save(kWidgetKeyTotalKm, kWidgetPlaceholderValue),
        _save(kWidgetKeyRideCount, l10n.widgetNoData),
        _save(kWidgetKeyMonthlyKm, kWidgetPlaceholderValue),
        _save(kWidgetKeyAvgSpeed, kWidgetPlaceholderValue),
        _save(kWidgetKeyTopSpeed, kWidgetPlaceholderValue),
        _save(kWidgetKeyTotalDuration, kWidgetPlaceholderValue),
        _save(kWidgetKeyAvgScore, kWidgetPlaceholderValue),
        _save(kWidgetKeyStreakDays, l10n.widgetStreakDays(0)),
        _save(kWidgetKeyStreakDaysRaw, 0),
        _save(kWidgetKeyPeakLateralG, kWidgetPlaceholderValue),
        _save(kWidgetKeyDayLabels, 'M,T,W,T,F,S,S'),
        _save(kWidgetKeyDayRatios, '0.00,0.00,0.00,0.00,0.00,0.00,0.00'),
        _save(kWidgetKeyDayKms, '0,0,0,0,0,0,0'),
        _save(kWidgetKeyAnalyticsHasData, false),
        _save(kWidgetKeyActiveBikeName, l10n.widgetNoBike),
        _save(kWidgetKeyActiveBikeOdo, kWidgetPlaceholderValue),
        _save(kWidgetKeyLastRideSummary, l10n.noRidesYet),
        _save(kWidgetKeyLastRideDistance, kWidgetPlaceholderValue),
        _save(kWidgetKeyFuelAvgKml, kWidgetPlaceholderValue),
        _save(kWidgetKeyFuelLastKml, kWidgetPlaceholderValue),
        _save(kWidgetKeyFuelMonthSpend, kWidgetPlaceholderValue),
        _save(kWidgetKeyFuelMonthLiters, kWidgetPlaceholderValue),
        _save(kWidgetKeyFuelCostPerKm, kWidgetPlaceholderValue),
        _save(kWidgetKeyFuelLastFill, l10n.widgetNoFuelData),
        _save(kWidgetKeyFuelFillCount, l10n.fuelFillCount(0)),
        _save(kWidgetKeyFuelRecent1, ''),
        _save(kWidgetKeyFuelRecent2, ''),
        _save(kWidgetKeyFuelRecent3, ''),
        _save(kWidgetKeyFuelHasData, false),
        _save(kWidgetKeyBikeName, kWidgetPlaceholderValue),
        _save(kWidgetKeyServiceLabel, ''),
        _save(kWidgetKeyServiceSummary, l10n.widgetNoServiceData),
        _save(kWidgetKeyKmUntilDue, kWidgetPlaceholderValue),
        _save(kWidgetKeyOverdue, false),
        _save(kWidgetKeyMaintOdo, kWidgetPlaceholderValue),
        ..._saveCheckListFutures(const []),
        _save(kWidgetKeyMaxLeanLeft, kWidgetPlaceholderValue),
        _save(kWidgetKeyMaxLeanLeftRaw, 0.0),
        _save(kWidgetKeyMaxLeanRight, kWidgetPlaceholderValue),
        _save(kWidgetKeyMaxLeanRightRaw, 0.0),
        _save(kWidgetKeyLeanRating, 'STREET'),
        _save(kWidgetKeyLeanSymmetry, kWidgetPlaceholderValue),
      ]);
      // A previous account's lean figures mustn't come back on next refresh.
      await _rememberLean(0, 0);
      await refreshAllWidgets();
    } catch (e, s) {
      _log('publishPlaceholders failed', e, s);
    }
  }

  /// Re-renders every widget from whatever is already stored (re-saving
  /// the current theme first, so every update carries it).
  Future<void> refreshAllWidgets() async {
    await _saveTheme();
    await _updateMany(const [
      (android: androidStartRideWidget, ios: iosStartRideWidget),
      (android: androidStartRideDashboardWidget, ios: iosCockpitWidget),
      (android: androidRideStatsWidget, ios: iosRideStatsWidget),
      (android: androidAnalyticsWidget, ios: iosAnalyticsWidget),
      (android: androidMaintenanceWidget, ios: iosMaintenanceWidget),
      (android: androidMaintenanceOverviewWidget, ios: iosMaintenanceWidget),
      (android: androidAutoTrackingWidget, ios: iosAutoTrackingWidget),
      (android: androidApexHunterWidget, ios: iosApexHunterWidget),
      (android: androidFuelLogWidget, ios: iosFuelLogWidget),
      (android: androidFuelSummaryWidget, ios: iosFuelLogWidget),
    ]);
  }

  /// Reads the offline-first local database (the same tables the Stats hub and
  /// Maintenance screen read) and republishes all data widgets.
  ///
  /// Signed out, or DB not yet created on a fresh install, publishes
  /// placeholders instead of leaving the widget blank.
  Future<void> refreshFromLocalData() async {
    try {
      await _saveTheme();
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid == null) {
        await publishPlaceholders();
        return;
      }

      final rideRows = await _rideDao.getAllForUser(uid);
      final rides = rideRows.map(RideModel.fromMap).toList();
      final totalKm = rides.fold<double>(0, (sum, r) => sum + r.distanceKm);
      await publishRideStats(
        weeklyKm: weeklyDistanceKm(rides),
        totalKm: totalKm,
        rideCount: rides.length,
      );
      await publishAnalytics(rides);

      try {
        final prefs = await SharedPreferences.getInstance();
        final leanLeft = prefs.getDouble(kWidgetKeyMaxLeanLeftRaw) ?? 0.0;
        final leanRight = prefs.getDouble(kWidgetKeyMaxLeanRightRaw) ?? 0.0;
        await publishApexHunter(maxLeanLeft: leanLeft, maxLeanRight: leanRight);
      } catch (e, s) {
        _log('publishApexHunter in refreshFromLocalData failed', e, s);
      }

      final bikeRows = await _bikeDao.getAllForUser(uid);
      final bikes = bikeRows.map(BikeModel.fromMap).toList();
      final preferred = bikes.isEmpty ? null : _preferredBike(bikes);
      await publishActiveBike(preferred);

      final fuelRows = preferred == null
          ? const <Map<String, dynamic>>[]
          : await _fuelLogDao.getForBike(preferred.id);
      final fuelLogs = fuelRows.map(FuelLogModel.fromMap).toList();
      await publishFuelStats(bike: preferred, bikeFuelLogs: fuelLogs);

      if (preferred == null) {
        await publishMaintenanceEmpty();
        return;
      }
      await _publishMaintenanceFor(preferred);
    } catch (e, s) {
      _log('refreshFromLocalData failed', e, s);
    }
  }

  /// Refreshes home widget data directly from domain entities without hitting SQLite.
  /// Used by callers that already have state loaded in memory.
  Future<void> refreshWithData({
    required List<RideEntity> rides,
    required List<BikeEntity> bikes,
    List<FuelLogEntity> fuelLogs = const [],
    double maxLeanLeft = 0.0,
    double maxLeanRight = 0.0,
  }) async {
    try {
      await _saveTheme();
      final totalKm = rides.fold<double>(0, (sum, r) => sum + r.distanceKm);
      await publishRideStats(
        weeklyKm: weeklyDistanceKm(rides),
        totalKm: totalKm,
        rideCount: rides.length,
      );
      await publishAnalytics(rides);
      await publishApexHunter(
        maxLeanLeft: maxLeanLeft,
        maxLeanRight: maxLeanRight,
      );

      final preferred = bikes.isEmpty ? null : _preferredBike(bikes);
      await publishActiveBike(preferred);
      final bikeLogs = preferred == null
          ? const <FuelLogEntity>[]
          : fuelLogs.where((f) => f.bikeId == preferred.id).toList();
      await publishFuelStats(bike: preferred, bikeFuelLogs: bikeLogs);

      if (preferred == null) {
        await publishMaintenanceEmpty();
        return;
      }
      await _publishMaintenanceFor(preferred);
    } catch (e, s) {
      _log('refreshWithData failed', e, s);
    }
  }

  Future<void> _publishMaintenanceFor(BikeEntity bike) async {
    final (l10n, imperial) = await _displayPrefs();
    final forecasts = await _forecasts.forecastFor(bike);
    final next = nextServiceDue(forecasts, l10n);
    if (next == null) {
      await publishMaintenanceEmpty(bike: bike);
      return;
    }
    final checks = topMaintenanceChecks(forecasts, l10n, imperial: imperial);
    await publishMaintenance(
      bikeName: bike.displayName,
      nextServiceLabel: next.label,
      kmUntilDue: next.kmUntilDue ?? 0,
      overdue: next.overdue,
      daysUntilDue: next.byTime ? next.daysUntilDue : null,
      odometerText: distLabelLong(bike.currentOdometerKm, imperial),
      checks: checks,
    );
  }

  /// Maintenance widget with nothing to report yet.
  Future<void> publishMaintenanceEmpty({BikeEntity? bike}) async {
    try {
      final (l10n, imperial) = await _displayPrefs();
      await Future.wait([
        _save(kWidgetKeyBikeName,
            bike == null ? kWidgetPlaceholderValue : bike.displayName),
        _save(kWidgetKeyServiceLabel, ''),
        _save(kWidgetKeyServiceSummary, l10n.widgetNoServiceData),
        _save(kWidgetKeyKmUntilDue, kWidgetPlaceholderValue),
        _save(kWidgetKeyKmUntilDueRaw, 0.0),
        _save(kWidgetKeyOverdue, false),
        _save(
          kWidgetKeyMaintOdo,
          bike == null
              ? kWidgetPlaceholderValue
              : distLabelLong(bike.currentOdometerKm, imperial),
        ),
        ..._saveCheckListFutures(const []),
      ]);
      await _updateMany([
        (android: androidMaintenanceWidget, ios: iosMaintenanceWidget),
        (android: androidMaintenanceOverviewWidget, ios: iosMaintenanceWidget),
        (android: androidStartRideDashboardWidget, ios: iosCockpitWidget),
      ]);
    } catch (e, s) {
      _log('publishMaintenanceEmpty failed', e, s);
    }
  }

  Future<void> _updateMany(List<({String android, String ios})> targets) async {
    final seenIos = <String>{};
    for (final t in targets) {
      await _update(
        androidName: t.android,
        iOSName: seenIos.add(t.ios) ? t.ios : '',
      );
    }
  }

  /// The active bike if one is flagged, otherwise the most-ridden one — the
  /// same "which bike does the rider mean" answer the garage UI gives.
  BikeEntity _preferredBike(List<BikeEntity> bikes) {
    for (final b in bikes) {
      if (b.isActive) return b;
    }
    return bikes.reduce((a, b) => b.rideCount > a.rideCount ? b : a);
  }

  /// The rider's saved language and km/mi choice (the maintenance page's,
  /// which in-app alerts follow too). A snapshot: the widgets pick up a change
  /// on their next refresh (app start, ride save, maintenance change).
  Future<(AppLocalizations, bool)> _displayPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    return (
      await savedL10n(),
      prefs.getBool(kMaintenanceImperialPrefKey) ?? false,
    );
  }

  Future<void> _save(String key, Object? value) async {
    try {
      await HomeWidget.saveWidgetData(key, value);
    } catch (e, s) {
      _log('saveWidgetData($key) failed', e, s);
    }
  }

  Future<void> _update({
    required String androidName,
    required String iOSName,
  }) async {
    try {
      await HomeWidget.updateWidget(
        name: androidName,
        androidName: androidName,
        qualifiedAndroidName: '$_androidPackage.$androidName',
        iOSName: iOSName,
      );
    } catch (e, s) {
      _log('updateWidget($androidName) failed', e, s);
    }
  }

  void _log(String message, Object error, StackTrace stack) {
    developer.log(
      message,
      name: 'HomeWidgetService',
      error: error,
      stackTrace: stack,
    );
  }
}
