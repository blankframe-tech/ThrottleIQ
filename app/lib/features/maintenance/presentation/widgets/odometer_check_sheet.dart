import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/database/daos/bike_dao.dart';
import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../../core/utils/error_reporter.dart';
import '../../../../shared/widgets/editorial.dart';
import '../../../garage/domain/entities/bike_entity.dart';
import '../../../garage/presentation/providers/garage_provider.dart';
import '../../domain/calculators/maintenance_forecast.dart';
import '../providers/maintenance_provider.dart';
import 'maintenance_format.dart';
import 'odometer_sync_sheet.dart';

enum _OdometerCheckChoice { yesRight, fixIt, notNow }

/// Bottom sheet that periodically asks the rider if [bike]'s current
/// odometer reading matches their dash, showing auto-detected distance added
/// since the last check.
class OdometerCheckSheet extends ConsumerWidget {
  final BikeEntity bike;
  final double creditedKm;
  final DateTime Function() clock;

  const OdometerCheckSheet({
    super.key,
    required this.bike,
    required this.creditedKm,
    this.clock = DateTime.now,
  });

  static bool _sheetOpen = false;

  static String promptPrefKey(String bikeId) =>
      'odometer_check_prompted_$bikeId';

  static Future<DateTime?> lastPromptedAt(String bikeId) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(promptPrefKey(bikeId));
    return raw == null ? null : DateTime.tryParse(raw);
  }

  static Future<void> markPrompted(String bikeId, DateTime at) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(promptPrefKey(bikeId), at.toIso8601String());
  }

  /// Checks [needsOdometerCheck] for [bike] and presents [OdometerCheckSheet]
  /// if due, respecting the per-bike 24-hour prompt cooldown.
  static Future<void> maybePrompt(
    BuildContext context,
    WidgetRef ref,
    BikeEntity bike, {
    DateTime Function() clock = DateTime.now,
    BikeDao? bikeDao,
  }) async {
    if (_sheetOpen ||
        bike.odometerKm == null ||
        bike.isArchived ||
        bike.isHibernated) {
      return;
    }
    final now = clock();
    final lastPrompt = await lastPromptedAt(bike.id);
    if (!needsOdometerCheck(bike, now, lastPromptAt: lastPrompt)) return;
    if (!context.mounted) return;

    var creditedKm = 0.0;
    try {
      final since = bike.odometerConfirmedAt ?? bike.createdAt;
      creditedKm = await (bikeDao ?? BikeDao()).creditedKmSince(bike.id, since);
    } catch (e, st) {
      // Tests without an initialized database default safely to 0 delta.
      reportSilently(e, st, where: 'odometer_check_sheet.creditedKm');
    }
    if (!context.mounted || _sheetOpen) return;

    await show(context, bike: bike, creditedKm: creditedKm, clock: clock);
  }

  /// Opens the sheet unconditionally (used directly in tests or after [maybePrompt]
  /// passes).
  static Future<void> show(
    BuildContext context, {
    required BikeEntity bike,
    required double creditedKm,
    DateTime Function() clock = DateTime.now,
  }) async {
    if (_sheetOpen) return;
    _sheetOpen = true;
    _OdometerCheckChoice? choice;
    try {
      choice = await showModalBottomSheet<_OdometerCheckChoice>(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (_) => OdometerCheckSheet(
          bike: bike,
          creditedKm: creditedKm,
          clock: clock,
        ),
      );
    } finally {
      _sheetOpen = false;
    }

    if (choice == null || choice == _OdometerCheckChoice.fixIt) {
      await markPrompted(bike.id, clock());
    }
    if (choice == _OdometerCheckChoice.fixIt && context.mounted) {
      await OdometerSyncSheet.show(context, bike);
    }
  }

  Future<void> _onYesRight(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    final palette = context.palette;
    final label = context.l10n.odometerConfirmedToast;
    await ref
        .read(garageProvider.notifier)
        .confirmOdometer(bike.id, at: clock());
    if (!context.mounted) return;
    Navigator.of(context).pop(_OdometerCheckChoice.yesRight);
    messenger.showSnackBar(
      SnackBar(
        backgroundColor: palette.surfaceVariant,
        content: Row(
          children: [
            Icon(Icons.check_circle, color: palette.success, size: 18),
            const SizedBox(width: 8),
            Text(label, style: TextStyle(color: palette.textPrimary)),
          ],
        ),
      ),
    );
  }

  Future<void> _onNotNow(BuildContext context) async {
    await markPrompted(bike.id, clock());
    if (!context.mounted) return;
    Navigator.of(context).pop(_OdometerCheckChoice.notNow);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final imperial = ref.watch(maintenanceImperialProvider);
    final reading = distLabelLong(bike.currentOdometerKm, imperial);
    final l10n = context.l10n;
    final palette = context.palette;
    final baseStyle = display(context, 18);
    final idx = l10n.odometerCheckQuestion(reading).indexOf(reading);
    final questionText = l10n.odometerCheckQuestion(reading);

    return Container(
      padding: EdgeInsets.fromLTRB(
        AppDimensions.paddingMd,
        16,
        AppDimensions.paddingMd,
        16 + MediaQuery.of(context).viewInsets.bottom,
      ),
      decoration: BoxDecoration(
        boxShadow: context.panelShadow,
        color: palette.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        border: Border.all(color: palette.border),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: palette.border,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: palette.primary.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.speed, color: palette.primary, size: 20),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      bike.displayName,
                      style: TextStyle(
                        fontSize: 12,
                        color: palette.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    RichText(
                      text: idx >= 0
                          ? TextSpan(
                              style: baseStyle,
                              children: [
                                TextSpan(text: questionText.substring(0, idx)),
                                TextSpan(
                                  text: reading,
                                  style: baseStyle.copyWith(
                                    fontWeight: FontWeight.w800,
                                    color: palette.primary,
                                  ),
                                ),
                                TextSpan(
                                  text: questionText
                                      .substring(idx + reading.length),
                                ),
                              ],
                            )
                          : TextSpan(text: questionText, style: baseStyle),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            creditedKm >= 0.5
                ? l10n.odometerCheckCreditsNote(
                    distLabelLong(creditedKm, imperial),
                  )
                : l10n.odometerCheckPromptHint,
            style: TextStyle(
              fontSize: 13,
              color: palette.textSecondary,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 20),
          FilledButton(
            key: const Key('odometerCheckYesRight'),
            onPressed: () => _onYesRight(context, ref),
            child: Text(l10n.odometerCheckYesRight),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  key: const Key('odometerCheckFixIt'),
                  onPressed: () =>
                      Navigator.of(context).pop(_OdometerCheckChoice.fixIt),
                  child: Text(l10n.odometerCheckFixIt),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextButton(
                  key: const Key('odometerCheckNotNow'),
                  onPressed: () => _onNotNow(context),
                  child: Text(l10n.odometerCheckNotNow),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
