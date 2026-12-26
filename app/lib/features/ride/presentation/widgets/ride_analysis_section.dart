import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/services/currency.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../../core/utils/formatters/money.dart';
import '../../../../core/utils/formatters/speed_formatter.dart';
import '../../../../shared/widgets/editorial.dart';
import '../../../../shared/widgets/gforce_friction_circle.dart';
import '../../../garage/presentation/providers/garage_provider.dart';
import '../../../maintenance/domain/calculators/ride_fuel.dart';
import '../../../maintenance/presentation/providers/maintenance_provider.dart';
import '../../domain/calculators/ride_analysis.dart';
import '../../domain/calculators/speed_segments.dart';
import '../../domain/entities/ride_entity.dart';
import '../../../maintenance/domain/calculators/fuel_units.dart';
import '../../../maintenance/presentation/widgets/maintenance_format.dart';

/// Cornering, speed mix, skill radar and traffic cost for a finished ride.
/// Anything the ride didn't measure is left out, not shown as zero.
class RideAnalysisSection extends ConsumerWidget {
  final RideEntity ride;
  final RideAnalysis analysis;

  const RideAnalysisSection(
      {super.key, required this.ride, required this.analysis});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final imperial = ref.watch(maintenanceImperialProvider);
    final distance = inRiderUnit(ride.distanceKm, imperial);
    final distanceUnit = distanceUnitLabel(l10n, imperial);
    // The speed bands' edges, 5, 50 and 90 km/h.
    final (low, mid, high) = imperial ? (3, 31, 56) : (5, 50, 90);
    final skills = skillScoresFor(ride, analysis);
    final axes = <(String, int)>[
      if (skills.braking != null) (l10n.skillBraking, skills.braking!),
      if (skills.throttle != null) (l10n.skillThrottle, skills.throttle!),
      if (skills.cornering != null) (l10n.skillCornering, skills.cornering!),
      if (skills.pace != null) (l10n.skillPace, skills.pace!),
      if (skills.speed != null) (l10n.skillSpeed, skills.speed!),
    ];
    final trace = [
      for (final r in analysis.readings)
        if (r != null) (r.lateralG, r.longitudinalG ?? 0.0),
    ];
    String deg(double? v) => v == null ? '—' : '${v.round()}°';
    String g(double? v) => v == null ? '—' : '${v.toStringAsFixed(2)} g';
    String pct(double v) => '${(v * 100).round()}%';
    final corners = analysis.corners;
    final harsh = <(String, int)>[
      (l10n.hardBrakesStatLabel, ride.hardBrakeCount),
      (l10n.rapidAccelStatLabel, ride.rapidAccelCount),
      (l10n.highJerkStatLabel, ride.highJerkCount),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (ride.maxLeanDeg != null || ride.peakBrakeG != null)
          _card(context, l10n.analysisCorneringTitle, [
            _row(context, l10n.analysisMaxLean, deg(ride.maxLeanDeg)),
            if (ride.maxLeanLeftDeg != null)
              _row(context, l10n.analysisLeanLeftRight,
                  '${deg(ride.maxLeanLeftDeg)} / ${deg(ride.maxLeanRightDeg)}'),
            _row(context, l10n.analysisPeakLateral, g(ride.peakLateralG)),
            _row(context, l10n.analysisPeakBrake, g(ride.peakBrakeG)),
            _row(context, l10n.analysisPeakAccel, g(ride.peakAccelG)),
            if (trace.isNotEmpty) ...[
              const SizedBox(height: 8),
              Center(child: _scatter(context, trace)),
            ],
          ]),
        if (analysis.bandSeconds.values.any((s) => s > 0))
          _card(context, l10n.analysisSpeedMixTitle, [
            for (final (band, label) in [
              (
                SpeedBand.idle,
                imperial ? l10n.speedBandStoppedMph : l10n.speedBandStopped
              ),
              (SpeedBand.normal, l10n.speedBandUrban(low, mid)),
              (SpeedBand.brisk, l10n.speedBandBrisk(mid, high)),
              (SpeedBand.hard, l10n.speedBandHighway(high)),
            ]) ...[
              _row(context, label,
                  '${pct(analysis.timeShare(band))} · ${pct(analysis.distanceShare(band))}'),
              LinearProgressIndicator(value: analysis.timeShare(band)),
              const SizedBox(height: 6),
            ],
          ]),
        if (corners.total > 0)
          _card(context, l10n.analysisCornersTitle, [
            _row(context, l10n.analysisCornersTotal, '${corners.total}'),
            _row(context, l10n.analysisCornersLeftRight,
                '${corners.left} / ${corners.right}'),
            if (ride.distanceKm >= 1)
              _row(context, l10n.analysisCornersPerKm(distanceUnit),
                  (corners.total / distance).toStringAsFixed(1)),
            _row(context, l10n.analysisLeaningShare, pct(corners.leaningShare)),
            _row(context, l10n.analysisLongestTurn,
                SpeedFormatter.durationFromSeconds(corners.longest.inSeconds)),
            _row(context, l10n.analysisTrailBrake,
                '${analysis.trailBrakeCount}'),
          ]),
        if (axes.length >= 3)
          _card(context, l10n.analysisSkillsTitle, [
            SizedBox(height: 200, child: _radar(context, axes)),
            for (final (label, score) in axes) _row(context, label, '$score'),
          ]),
        if (ride.distanceM >= 1000)
          _card(context, l10n.analysisPer100Title(distanceUnit), [
            for (final (label, count) in harsh)
              _row(
                  context,
                  label,
                  (imperial
                          ? count / distance * 100
                          : per100Km(count, ride.distanceM)!)
                      .toStringAsFixed(1)),
          ]),
        if (analysis.maxGradePercent != null &&
            analysis.climbRateMPerMin != null)
          _card(context, l10n.analysisClimbTitle, [
            _row(context, l10n.analysisMaxGrade,
                '${analysis.maxGradePercent!.toStringAsFixed(1)}%'),
            _row(context, l10n.analysisClimbRate,
                '${analysis.climbRateMPerMin!.toStringAsFixed(0)} m/min'),
          ]),
        _jamCost(context, ref),
      ],
    );
  }

  /// Fuel idled away while stopped: jam time × idle burn × the bike's price.
  Widget _jamCost(BuildContext context, WidgetRef ref) {
    final jam = ride.jamSeconds;
    if (jam == null || jam < 60 || ride.bikeId.isEmpty) {
      return const SizedBox.shrink();
    }
    final cc = ref
        .watch(garageProvider)
        .valueOrNull
        ?.where((b) => b.id == ride.bikeId)
        .firstOrNull
        ?.cc;
    final price = ref
        .watch(effectiveRunningCostProvider(ride.bikeId))
        .valueOrNull
        ?.fuelPricePerLitre;
    final litres = jam / 3600 * idleLitresPerHour(cc);
    final l10n = context.l10n;
    final imperial = ref.watch(maintenanceImperialProvider);
    final gallons = FuelUnits.gallons(imperial);
    return _card(context, l10n.analysisJamCostTitle, [
      _row(context, l10n.analysisJamFuel,
          '${FuelUnits.volume(litres, imperial).toStringAsFixed(2)} ${gallons ? l10n.unitGallon : 'L'}'),
      if (price != null)
        _row(
            context,
            l10n.analysisJamMoney,
            money(litres * price, ref.watch(currencyProvider),
                taka: (v) => '${v.round()}')),
    ]);
  }

  Widget _scatter(BuildContext context, List<(double, double)> trace) {
    final peak = trace.reduce((a, b) =>
        a.$1 * a.$1 + a.$2 * a.$2 >= b.$1 * b.$1 + b.$2 * b.$2 ? a : b);
    return GForceFrictionCircle(
      size: 220,
      lateralG: peak.$1,
      longitudinalG: peak.$2,
      maxG: math.max(1.0, math.max(peak.$1.abs(), peak.$2.abs())),
      trace: trace,
      subtitle: context.l10n.gForcePeakLabel,
    );
  }

  Widget _radar(BuildContext context, List<(String, int)> axes) {
    final color = context.palette.primary;
    const clear = Colors.transparent;
    return RadarChart(
      RadarChartData(
        dataSets: [
          RadarDataSet(
            dataEntries: [
              for (final (_, score) in axes)
                RadarEntry(value: score.toDouble()),
            ],
            borderColor: color,
            fillColor: color.withValues(alpha: 0.2),
          ),
          // Invisible 0 and 100 rings pin the scale to the full range.
          for (final v in [0.0, 100.0])
            RadarDataSet(
              dataEntries: [for (final _ in axes) RadarEntry(value: v)],
              borderColor: clear,
              fillColor: clear,
              entryRadius: 0,
            ),
        ],
        getTitle: (i, angle) => RadarChartTitle(text: axes[i].$1),
        titleTextStyle:
            TextStyle(fontSize: 11, color: context.palette.textSecondary),
        ticksTextStyle: const TextStyle(fontSize: 0, color: clear),
        radarShape: RadarShape.polygon,
      ),
    );
  }

  Widget _card(BuildContext context, String title, List<Widget> children) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: EditorialCard(
          radius: context.shape.radiusLg,
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              EditorialLabel(title),
              const SizedBox(height: 8),
              ...children,
            ],
          ),
        ),
      );

  Widget _row(BuildContext context, String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(
          children: [
            Expanded(
              child: Text(label,
                  style: TextStyle(color: context.palette.textSecondary)),
            ),
            Text(value,
                style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: context.palette.textPrimary)),
          ],
        ),
      );
}

/// The radar's scores for one ride; shared with the PDF report.
SkillScores skillScoresFor(RideEntity ride, RideAnalysis analysis) {
  return SkillScores.of(
    distanceM: ride.distanceM,
    hardBrakes: ride.hardBrakeCount,
    rapidAccels: ride.rapidAccelCount,
    overspeeds: ride.overspeedCount,
    maxLeanLeftDeg: ride.maxLeanLeftDeg,
    maxLeanRightDeg: ride.maxLeanRightDeg,
    speedVariation: analysis.speedVariation,
  );
}
