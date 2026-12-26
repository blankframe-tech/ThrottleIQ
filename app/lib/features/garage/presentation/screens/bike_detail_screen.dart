import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../../shared/widgets/stat_card.dart';
import '../../../maintenance/presentation/screens/maintenance_screen.dart';
import '../providers/garage_provider.dart';
import '../widgets/bike_photo.dart';
import '../widgets/bike_remove_dialogs.dart';
import '../../../../core/utils/formatters/speed_formatter.dart';
import '../../../maintenance/presentation/providers/maintenance_provider.dart'
    show maintenanceImperialProvider;
import '../../../maintenance/presentation/widgets/maintenance_format.dart';

/// What `/home/profile/:bikeId` opens. A live or hibernated bike lands on its
/// Maintenance page (#313); only an archived bike (opened from the garage's
/// "Archived bikes" section) keeps this small view: unarchive, delete now,
/// export.
class BikeDetailScreen extends ConsumerWidget {
  final String bikeId;
  const BikeDetailScreen({super.key, required this.bikeId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final imperial = ref.watch(maintenanceImperialProvider);
    // allBikesProvider, not garageProvider: garage leaves archived and
    // hibernated bikes out. Falls back to the garage while that list loads.
    final bikes = ref.watch(allBikesProvider).valueOrNull ??
        ref.watch(garageProvider).valueOrNull ??
        [];
    final bike = bikes.where((b) => b.id == bikeId).firstOrNull;

    if (bike == null) {
      return Scaffold(
        body: Center(
            child: Text(context.l10n.bikeNotFound,
                style: TextStyle(color: context.palette.textSecondary))),
      );
    }
    if (!bike.isArchived) return MaintenanceScreen(bikeId: bikeId);

    return Scaffold(
      backgroundColor: context.palette.background,
      appBar: AppBar(
        title: Text(context.l10n.archived(bike.displayName)),
        actions: [
          IconButton(
            icon: const Icon(Icons.ios_share),
            tooltip: context.l10n.downloadLocalCopy,
            onPressed: () => exportBike(context, ref, bike),
          ),
          IconButton(
            icon: const Icon(Icons.unarchive_outlined),
            tooltip: context.l10n.unarchiveBike,
            onPressed: () => unarchiveBikeWithSnack(context, ref, bikeId),
          ),
          IconButton(
            key: const Key('bike-delete-now'),
            icon: Icon(Icons.delete_forever_outlined,
                color: context.palette.danger),
            tooltip: context.l10n.deleteNowAction,
            onPressed: () => deleteBikeNow(context, ref, bike),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.paddingMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // BikePhoto, not a DecorationImage: a saved path can point at a
            // file that no longer exists, and only its errorBuilder falls back.
            ClipRRect(
              borderRadius: BorderRadius.circular(context.shape.radiusLg),
              child: BikePhoto(
                imagePath: bike.imagePath,
                width: double.infinity,
                height: 140,
                iconSize: 56,
              ),
            ),
            const SizedBox(height: 16),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.6,
              children: [
                StatCard(
                  label: context.l10n.totalDistance,
                  value: inRiderUnit(bike.totalDistanceKm, imperial)
                      .toStringAsFixed(1),
                  unit: SpeedFormatter.distanceUnit(imperial),
                  icon: Icons.route,
                  isPrimary: true,
                ),
                StatCard(
                  label: context.l10n.totalRides,
                  value: '${bike.rideCount}',
                  icon: Icons.flag_outlined,
                  valueColor: context.palette.primaryHighlight,
                  isPrimary: true,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
