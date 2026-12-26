import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_theme_context.dart';
import '../../../../l10n/app_localizations.dart';
import '../providers/auto_tracking_provider.dart';
import '../../domain/calculators/daily_ride_summary.dart';
import '../providers/daily_ride_summary_provider.dart';
import 'recording_gate.dart';
import '../../../../core/i18n/l10n_context.dart';
import '../../../maintenance/presentation/providers/maintenance_provider.dart'
    show maintenanceImperialProvider;
import '../../../maintenance/presentation/widgets/maintenance_format.dart';

/// Settings control for automatic ride detection.
///
/// The battery figure in the subtitle is deliberate and specific. Riders are a
/// technical, sceptical audience and "uses some battery" reads as evasion;
/// naming the number is what makes the ask credible. It is also honest — the
/// idle cost really is a few percent a day, because detection runs on platform
/// activity recognition and never polls GPS. See auto_tracking_plan.md
/// (`DOCS/For Devs and Contributors/architecture/`).
class AutoTrackingTile extends ConsumerWidget {
  const AutoTrackingTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final enabled = ref.watch(autoTrackingEnabledProvider);

    final isIos = defaultTargetPlatform == TargetPlatform.iOS;
    final isEnabled = enabled.valueOrNull ?? false;

    return Container(
      decoration: BoxDecoration(
        boxShadow: context.panelShadow,
        color: context.palette.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: context.palette.border),
      ),
      child: Material(
        color: Colors.transparent,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SwitchListTile(
              value: isEnabled,
              onChanged: enabled.isLoading
                  ? null
                  : (value) => _toggle(context, ref, value),
              title: Text(
                l10n.autoTrackingTileTitle,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(l10n.autoTrackingTileSubtitle),
              secondary: Icon(Icons.motorcycle, color: context.palette.primary),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            ),
            if (isIos && isEnabled)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: context.palette.attention.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                        color:
                            context.palette.attention.withValues(alpha: 0.3)),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.info_outline,
                          size: 16, color: context.palette.attention),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          l10n.iosAutoTrackingAdvisory,
                          style: TextStyle(
                            fontSize: 12,
                            color: context.palette.textPrimary,
                            height: 1.3,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            if (isEnabled) const _TodaySummaryRow(),
            const Divider(height: 1),
            InkWell(
              // Detected rides are ride rows in the Rides list now (#261).
              key: const Key('auto-tracking-see-rides'),
              onTap: () => context.push('/rides/all'),
              borderRadius:
                  const BorderRadius.vertical(bottom: Radius.circular(12)),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Row(
                  children: [
                    Icon(Icons.history,
                        size: 18, color: context.palette.textSecondary),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10n.autoTrackingSeeRides,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: context.palette.textPrimary,
                        ),
                      ),
                    ),
                    Icon(Icons.chevron_right,
                        size: 18, color: context.palette.textTertiary),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _toggle(BuildContext context, WidgetRef ref, bool value) async {
    final notifier = ref.read(autoTrackingEnabledProvider.notifier);

    if (!value) {
      await notifier.disable();
      return;
    }

    // Play's background-location disclosure comes before enable() asks for
    // "Allow all the time" (B4).
    if (!await ensureBackgroundLocationDisclosure(context)) return;
    final failure = await notifier.enable();
    if (failure == null || !context.mounted) return;

    // Enabling can fail for reasons the rider can act on (services off,
    // permission refused), so the failure is surfaced rather than the switch
    // silently springing back with no explanation.
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_message(l10n, failure)),
        duration: const Duration(seconds: 10),
        persist: false,
        // iOS never prompts a second time (While In Use -> Always), so the
        // app's settings page is the only way to fix a permission.
        action: switch (failure) {
          AutoTrackingEnableFailure.permissionDenied ||
          AutoTrackingEnableFailure.alwaysPermissionRequired =>
            SnackBarAction(
              label: l10n.settingsCaps,
              onPressed: () => Geolocator.openAppSettings(),
            ),
          AutoTrackingEnableFailure.locationServicesOff ||
          AutoTrackingEnableFailure.startFailed =>
            null,
        },
      ),
    );
  }

  String _message(AppLocalizations l10n, AutoTrackingEnableFailure failure) {
    switch (failure) {
      case AutoTrackingEnableFailure.locationServicesOff:
        return l10n.autoTrackingLocationServicesOffMessage;
      case AutoTrackingEnableFailure.permissionDenied:
        return l10n.autoTrackingPermissionDeniedMessage;
      case AutoTrackingEnableFailure.alwaysPermissionRequired:
        return l10n.autoTrackingAlwaysPermissionRequiredMessage;
      case AutoTrackingEnableFailure.startFailed:
        return l10n.autoTrackingStartFailedMessage;
    }
  }
}

/// Today's ride summary, under the switch while auto-tracking is on.
///
/// The day's count covers manual rides and the ones the rider didn't record,
/// with jam-split fragments merged (see `daily_ride_summary.dart`); finished
/// detected rides also appear in the Rides list (`AutoRidePromoter`).
class _TodaySummaryRow extends ConsumerWidget {
  const _TodaySummaryRow();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(dailyRideSummaryProvider).valueOrNull;
    if (summary == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Divider(height: 1),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.today, size: 18, color: context.palette.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${l10n.autoSummaryTodayTitle} · '
                      '${l10n.autoSummaryRides(summary.rideCount)}',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: context.palette.textPrimary,
                      ),
                    ),
                    if (!summary.isEmpty) ...[
                      const SizedBox(height: 2),
                      _DailySummaryDetails(summary: summary),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// "Only watch during these hours" control, shown directly under
/// [AutoTrackingTile] and only while auto-tracking is actually on — picking
/// a window for a feature that's off has nothing to attach to yet.
///
/// Not localized (unlike the tile above it): this Settings screen is
/// otherwise the one fully-localized screen in the app, but adding a new
/// feature's copy to both `app_en.arb` and `app_bn.arb` — with a real,
/// reviewed Bangla translation rather than a placeholder — is out of scope
/// for this change. Tracked as a gap, not silently skipped.
class AutoTrackingScheduleTile extends ConsumerWidget {
  const AutoTrackingScheduleTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trackingOn =
        ref.watch(autoTrackingEnabledProvider).valueOrNull ?? false;
    if (!trackingOn) return const SizedBox.shrink();

    final schedule = ref.watch(autoTrackingScheduleProvider).valueOrNull;
    if (schedule == null) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.only(top: 8),
      decoration: BoxDecoration(
        boxShadow: context.panelShadow,
        color: context.palette.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: context.palette.border),
      ),
      child: Material(
        color: Colors.transparent,
        child: Column(
          children: [
            SwitchListTile(
              value: schedule.enabled,
              onChanged: (value) => ref
                  .read(autoTrackingScheduleProvider.notifier)
                  .setEnabled(value),
              title: Text(context.l10n.activeHours,
                  style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text(schedule.enabled
                  ? context.l10n.onlyWatchingRidesBetween(
                      _formatMinutes(schedule.startMinutes),
                      _formatMinutes(schedule.endMinutes))
                  : context.l10n.watchingRidesAllDay),
              secondary: Icon(Icons.schedule, color: context.palette.primary),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            ),
            if (schedule.enabled) ...[
              const Divider(height: 1),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: Row(
                  children: [
                    Expanded(
                      child: _TimeField(
                        label: context.l10n.fromLabel,
                        minutes: schedule.startMinutes,
                        onPicked: (picked) => _updateWindow(context, ref,
                            start: picked, end: schedule.endMinutes),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _TimeField(
                        label: context.l10n.untilLabel,
                        minutes: schedule.endMinutes,
                        onPicked: (picked) => _updateWindow(context, ref,
                            start: schedule.startMinutes, end: picked),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _updateWindow(
    BuildContext context,
    WidgetRef ref, {
    required int start,
    required int end,
  }) async {
    if (start >= end) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(context.l10n.startTimeMustBe),
      ));
      return;
    }
    await ref.read(autoTrackingScheduleProvider.notifier).setWindow(start, end);
  }

  static String _formatMinutes(int minutes) {
    final time = TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60);
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }
}

class _TimeField extends StatelessWidget {
  final String label;
  final int minutes;
  final ValueChanged<int> onPicked;
  const _TimeField(
      {required this.label, required this.minutes, required this.onPicked});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: () async {
        final picked = await showTimePicker(
          context: context,
          initialTime: TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60),
        );
        if (picked != null) onPicked(picked.hour * 60 + picked.minute);
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label,
              style:
                  TextStyle(fontSize: 11, color: context.palette.textTertiary)),
          Text(AutoTrackingScheduleTile._formatMinutes(minutes)),
        ],
      ),
    );
  }
}

/// The stats lines of one [DailyRideSummary]: distance, ride time and jam
/// time, plus how many rides weren't recorded. The "Today" row
/// of the auto-tracking tile.
class _DailySummaryDetails extends ConsumerWidget {
  const _DailySummaryDetails({required this.summary});

  final DailyRideSummary summary;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final imperial = ref.watch(maintenanceImperialProvider);
    final style = TextStyle(fontSize: 12, color: context.palette.textSecondary);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          l10n.autoSummaryStats(
            inRiderUnit(summary.distanceM / 1000, imperial).toStringAsFixed(1),
            summary.rideSeconds ~/ 60,
            summary.jamSeconds ~/ 60,
            distanceUnitLabel(l10n, imperial),
          ),
          style: style,
        ),
        if (summary.detectedRideCount > 0)
          Text(l10n.autoSummaryNotRecorded(summary.detectedRideCount),
              style: style),
      ],
    );
  }
}
