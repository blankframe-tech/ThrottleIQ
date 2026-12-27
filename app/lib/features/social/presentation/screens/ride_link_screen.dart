import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart' show FirebaseException;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../../core/utils/firebase_error_mapper.dart';
import '../../../maintenance/presentation/providers/maintenance_provider.dart'
    show maintenanceImperialProvider;
import '../../../ride/presentation/widgets/ride_image_share.dart';
import '../../data/repositories/ride_link_repository.dart';
import '../../domain/entities/shared_ride_entity.dart';
import '../providers/ride_feed_provider.dart';
import 'shared_ride_detail_screen.dart';

/// The full post when this rider may see one, else what the link itself holds.
final _rideLinkProvider = FutureProvider.autoDispose
    .family<({SharedRideEntity? post, RideLinkData? link}), String>(
        (ref, rideId) async {
  try {
    final post =
        await ref.watch(rideShareRepositoryProvider).getSharedRide(rideId);
    if (post != null) return (post: post, link: null);
  } on FirebaseException catch (e) {
    // Posted to followers only: the link still shows the ride picture.
    if (e.code != 'permission-denied') rethrow;
  }
  final link = await ref.watch(rideLinkRepositoryProvider).get(rideId);
  return (post: null, link: link);
});

/// Where a shared ride link (`/ride/<id>`) opens in the app.
class RideLinkScreen extends ConsumerWidget {
  final String rideId;

  const RideLinkScreen({super.key, required this.rideId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final result = ref.watch(_rideLinkProvider(rideId));
    final post = result.valueOrNull?.post;
    if (post != null) {
      return SharedRideDetailScreen(rideId: rideId, initialRide: post);
    }
    return Scaffold(
      appBar: AppBar(title: Text(l10n.rideDetails)),
      body: result.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => _message(context, mapFirestoreError(e, l10n)),
        data: (r) {
          final link = r.link;
          if (link == null) return _message(context, l10n.rideNotFoundRemoved);
          return ListView(
            children: [
              FittedBox(
                child: RideCard(
                  ride: link.ride,
                  route: link.route,
                  score: link.score,
                  imperial: ref.watch(maintenanceImperialProvider),
                  link: null,
                ),
              ),
              for (final url in link.photoUrls)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: CachedNetworkImage(imageUrl: url),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _message(BuildContext context, String text) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(text,
              textAlign: TextAlign.center,
              style: TextStyle(color: context.palette.textSecondary)),
        ),
      );
}
