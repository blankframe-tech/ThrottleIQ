import 'package:flutter/material.dart';

import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../../shared/widgets/bug_report_sheet.dart';
import '../../domain/entities/ride_entity.dart';

/// The small "Auto-detected" mark on the ride detail screen (#261). Tapping it
/// opens the bug report sheet with the ride's id and times attached, so a
/// wrong detection can be reported. Renders nothing for a recorded ride.
class AutoDetectedBadge extends StatelessWidget {
  const AutoDetectedBadge({super.key, required this.ride});

  final RideEntity ride;

  @override
  Widget build(BuildContext context) {
    if (!ride.isAuto) return const SizedBox.shrink();
    final l10n = context.l10n;
    final color = context.palette.textSecondary;
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Tooltip(
          message: l10n.autoDetectedReportHint,
          child: ActionChip(
            key: const Key('auto-detected-badge'),
            avatar: Icon(Icons.auto_awesome, size: 16, color: color),
            label: Text(l10n.autoDetectedBadge),
            labelStyle: TextStyle(fontSize: 12, color: color),
            visualDensity: VisualDensity.compact,
            onPressed: () => BugReportSheet.show(context, details: {
              'kind': 'auto_detected_ride',
              'rideId': ride.id,
              'start': ride.startTime.toUtc().toIso8601String(),
              'end': ride.endTime?.toUtc().toIso8601String(),
              'distanceM': ride.distanceM,
            }),
          ),
        ),
      ),
    );
  }
}
