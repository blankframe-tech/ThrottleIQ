import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../../core/utils/formatters/speed_formatter.dart';
import '../../../../shared/widgets/error_view.dart';
import '../../../ride/data/gpx_ride_importer.dart';
import '../../../ride/presentation/providers/ride_recording_provider.dart';
import '../../domain/entities/bike_entity.dart';
import '../providers/garage_provider.dart';
import '../../../maintenance/presentation/providers/maintenance_provider.dart'
    show maintenanceImperialProvider;

/// "Rides on this bike": the ride list and GPX import that used to sit on
/// bike detail. Reached from the bike's Maintenance page (#313).
class BikeRidesScreen extends ConsumerWidget {
  final String bikeId;
  const BikeRidesScreen({super.key, required this.bikeId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final imperial = ref.watch(maintenanceImperialProvider);
    final bikes = ref.watch(allBikesProvider).valueOrNull ??
        ref.watch(garageProvider).valueOrNull ??
        [];
    final bike = bikes.where((b) => b.id == bikeId).firstOrNull;
    final ridesAsync = ref.watch(rideHistoryProvider(bikeId));

    return Scaffold(
      backgroundColor: context.palette.background,
      appBar: AppBar(
        title: Text(context.l10n.rideHistory),
        actions: [
          if (bike != null && !bike.isArchived)
            IconButton(
              key: const Key('bike_import_gpx'),
              icon: const Icon(Icons.file_upload_outlined),
              tooltip: context.l10n.importGpxAction,
              onPressed: () => _importGpx(context, ref, bike),
            ),
        ],
      ),
      body: ridesAsync.when(
        loading: () => Center(
            child: CircularProgressIndicator(color: context.palette.primary)),
        error: (e, _) => ErrorView(
          error: e,
          onRetry: () => ref.invalidate(rideHistoryProvider(bikeId)),
        ),
        data: (rides) {
          if (rides.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Text(context.l10n.noRidesYetThis,
                    style: TextStyle(color: context.palette.textTertiary)),
              ),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(AppDimensions.paddingMd),
            itemCount: rides.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (_, i) {
              final ride = rides[i];
              return Container(
                padding: const EdgeInsets.all(AppDimensions.paddingMd),
                decoration: BoxDecoration(
                  boxShadow: context.panelShadow,
                  color: context.palette.surface,
                  borderRadius: BorderRadius.circular(context.shape.radiusMd),
                  border: Border.all(color: context.palette.border),
                ),
                child: InkWell(
                  onTap: () => context.push('/ride/summary/${ride.id}'),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _formatDate(ride.startTime),
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: context.palette.textPrimary),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${SpeedFormatter.distanceKm(ride.distanceM, imperial: imperial)} · ${SpeedFormatter.durationFromSeconds(ride.durationSeconds ?? 0)}',
                              style: TextStyle(
                                  fontSize: 13,
                                  color: context.palette.textSecondary),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        SpeedFormatter.kmh(ride.maxSpeedKmh,
                            imperial: imperial),
                        style: TextStyle(
                            fontSize: 13,
                            color: context.palette.primaryHighlight,
                            fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  /// Saves a GPX file (e.g. history from another app) as a ride on [bike].
  Future<void> _importGpx(
      BuildContext context, WidgetRef ref, BikeEntity bike) async {
    // No type filter: neither platform knows a GPX type, so a filter would
    // grey the files out. parseGpx checks the content instead.
    final file = await openFile();
    if (file == null || !context.mounted) return;
    final l10n = context.l10n;
    String message;
    try {
      if (await file.length() > kMaxGpxBytes) {
        throw const GpxImportException(GpxImportError.tooLarge);
      }
      final ride = await GpxRideImporter().importGpx(
          userId: bike.userId, bikeId: bike.id, gpx: await file.readAsString());
      message = l10n.gpxImportedMessage(SpeedFormatter.distanceKm(
          ride.distanceM,
          imperial: ref.read(maintenanceImperialProvider)));
      ref.invalidate(rideHistoryProvider(bike.id));
      ref.invalidate(garageProvider);
      ref.invalidate(allBikesProvider);
    } on GpxImportException catch (e) {
      message = switch (e.reason) {
        GpxImportError.tooLarge => l10n.gpxImportTooLarge,
        GpxImportError.notGpx => l10n.gpxImportNotGpx,
        GpxImportError.noTrack => l10n.gpxImportNoTrack,
        GpxImportError.overlapsRide => l10n.gpxImportOverlapsRide,
      };
    } catch (e) {
      // e.g. a binary file that isn't UTF-8 text.
      debugPrint('[BikeRides] GPX import failed: $e');
      message = l10n.gpxImportNotGpx;
    }
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  String _formatDate(DateTime dt) {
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
      'Dec'
    ];
    return '${dt.day} ${months[dt.month - 1]} ${dt.year}';
  }
}
