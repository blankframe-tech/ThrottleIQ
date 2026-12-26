import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../domain/calculators/fuel_units.dart';
import '../providers/fuel_provider.dart';
import '../providers/maintenance_provider.dart'
    show maintenanceImperialProvider;
import 'forecast_text.dart' show shortDate;
import 'maintenance_format.dart';

/// Fuel summary for one bike: average km/L and the last fill-up, with a way
/// to log one and into the full fuel log. Sits on the bike's Maintenance page.
class FuelRow extends ConsumerWidget {
  final String bikeId;
  const FuelRow({super.key, required this.bikeId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final logs = ref.watch(fuelLogsProvider(bikeId)).valueOrNull;
    final summary = ref.watch(fuelSummaryProvider(bikeId));
    final last = logs?.firstOrNull;
    final imperial = ref.watch(maintenanceImperialProvider);
    final unit = efficiencyUnitLabel(l10n, imperial);
    final String line;
    if (last == null) {
      line = l10n.fuelCardNone(unit);
    } else if (summary?.avgKmPerLiter != null) {
      line = l10n.fuelCardSummary(
          FuelUnits.efficiency(summary!.avgKmPerLiter!, imperial)
              .toStringAsFixed(1),
          shortDate(context, last.filledAt),
          unit);
    } else {
      line = l10n.fuelCardLastOnly(shortDate(context, last.filledAt));
    }
    return Container(
      key: const Key('bikeFuelCard'),
      padding: const EdgeInsets.fromLTRB(16, 14, 8, 6),
      decoration: BoxDecoration(
        boxShadow: context.panelShadow,
        color: context.palette.surface,
        borderRadius: BorderRadius.circular(context.shape.radiusLg),
        border: Border.all(color: context.palette.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.local_gas_station_outlined,
                  size: 20, color: context.palette.primary),
              const SizedBox(width: 8),
              Text(l10n.fuelTitle,
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: context.palette.textPrimary)),
            ],
          ),
          const SizedBox(height: 6),
          Text(line,
              style: TextStyle(
                  fontSize: 14, color: context.palette.textSecondary)),
          Wrap(
            alignment: WrapAlignment.end,
            children: [
              TextButton(
                style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
                onPressed: () =>
                    context.push('/home/maintenance/fuel/add?bikeId=$bikeId'),
                child: Text(l10n.fuelAddTitle),
              ),
              TextButton.icon(
                style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
                onPressed: () =>
                    context.push('/home/maintenance/fuel?bikeId=$bikeId'),
                icon: const Icon(Icons.arrow_forward, size: 18),
                label: Text(l10n.viewAll),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
