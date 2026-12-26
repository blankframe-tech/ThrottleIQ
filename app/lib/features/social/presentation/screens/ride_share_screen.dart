import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:latlong2/latlong.dart';

import '../../../../core/cloud/outbox_service.dart';
import '../../../../core/services/cloudinary_upload_service.dart'
    show kMaxUploadImageEdge;
import '../../../../core/cloud/ride_track_loader.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../shared/widgets/editorial.dart';
import '../../../../shared/widgets/ride_route_map.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../garage/presentation/providers/garage_provider.dart';
import '../../../ride/presentation/providers/ride_recording_provider.dart';
import '../../../ride/presentation/widgets/ride_image_share.dart';
import '../../domain/entities/shared_ride_entity.dart';
import '../providers/ride_feed_provider.dart';
import '../../../../core/utils/error_reporter.dart';
import '../widgets/ride_media_collage.dart';
import '../../../../core/i18n/l10n_context.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/analytics/analytics_service.dart';
import '../../../../core/utils/image_pick.dart';

const _captionMaxLength = 280;

/// (value stored on the post, label, description). The value is what is
/// written to Firestore and matched by the rules, so it never changes with the
/// rider's language; only the label and description shown here do.
List<(String, String, String)> _audienceOptions(AppLocalizations l10n) => [
      ('public', l10n.audiencePublic, l10n.anyoneThrottleiq),
      // "Anyone who follows you", not "Followers": following needs no
      // approval and counts retroactively (issues §90.D8).
      ('followers', l10n.audienceAnyFollower, l10n.peopleWhoFollow),
      ('mutual', l10n.audienceMutual, l10n.ridersFollowEachOther),
    ];

/// End-of-ride share step: up to [kMaxRidePhotos] photos + audience tier,
/// reached from
/// [RideSummaryScreen]'s Share button. Re-derives the ride/polyline/bike
/// itself (rather than threading them through the router) the same way
/// RideSummaryScreen does.
class RideShareScreen extends ConsumerStatefulWidget {
  final String rideId;
  const RideShareScreen({super.key, required this.rideId});

  @override
  ConsumerState<RideShareScreen> createState() => _RideShareScreenState();
}

class _RideShareScreenState extends ConsumerState<RideShareScreen> {
  List<LatLng> _polyline = [];
  // What the feed will show: trimmed at both ends, like the post itself.
  List<LatLng> _preview = const [];
  late final Future<void> _polylineLoad;

  /// Local file paths of the picked photos, in the order they'll appear on the
  /// feed card. Never longer than [kMaxRidePhotos] — see [_pickImages].
  final List<String> _imagePaths = [];

  // Followers, not public, by default: the shared map hides the ride's ends
  // only approximately, so reaching everyone is an explicit choice.
  String _audience = 'followers';
  bool _sharing = false;
  final _captionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _polylineLoad = _loadPolyline();
  }

  @override
  void dispose() {
    _captionController.dispose();
    super.dispose();
  }

  Future<void> _loadPolyline() async {
    try {
      final points = await RideTrackLoader.load(widget.rideId);
      if (!mounted) return;
      setState(() {
        _polyline = points
            .map((p) => LatLng(
                (p['lat'] as num).toDouble(), (p['lng'] as num).toDouble()))
            .toList();
      });
      unawaited(_loadPreview(_polyline));
    } catch (e, st) {
      // Never fails: _share awaits this, and a ride can post without a map.
      reportSilently(e, st, where: 'social.rideShare.loadTrack');
    }
  }

  Future<void> _loadPreview(List<LatLng> track) async {
    final uid = ref.read(currentUserProvider)?.uid;
    if (uid == null) return;
    try {
      final trimmed = await trimmedRouteForImage(uid, track);
      if (mounted) setState(() => _preview = trimmed);
    } catch (e, st) {
      // No route line is the safe preview; never draw the untrimmed track.
      reportSilently(e, st, where: 'social.rideShare.preview');
    }
  }

  /// Picks photos, keeping the total at or under [kMaxRidePhotos].
  ///
  /// The picker's own `limit` is only a hint (platforms are free to ignore
  /// it), so the cap is enforced again here and the rider is told plainly
  /// what was dropped rather than silently losing a photo they chose.
  Future<void> _pickImages() async {
    final remaining = kMaxRidePhotos - _imagePaths.length;
    if (remaining <= 0) {
      _showCapMessage(context.l10n.canAddUpPhotos(kMaxRidePhotos));
      return;
    }

    final picker = ImagePicker();
    final picked = (await ignoreActivePicker(picker.pickMultiImage(
            imageQuality: 80,
            maxWidth: kMaxUploadImageEdge.toDouble(),
            maxHeight: kMaxUploadImageEdge.toDouble(),
            limit: remaining)) ??
        const []);
    if (picked.isEmpty || !mounted) return;

    final accepted = picked.take(remaining).map((x) => x.path).toList();
    setState(() => _imagePaths.addAll(accepted));

    if (picked.length > remaining) {
      _showCapMessage(
          context.l10n.onlyPhotosPerRide(kMaxRidePhotos, remaining));
    }
  }

  void _showCapMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _share() async {
    final user = ref.read(currentUserProvider);
    if (user == null) return;

    final caption = _captionController.text.trim();

    setState(() => _sharing = true);
    try {
      // Read before the first await: ref is unusable once the screen is gone.
      final outbox = ref.read(outboxServiceProvider);
      // allBikesProvider: a ride on an archived bike still names its bike.
      final bikesFuture = ref.read(allBikesProvider.future);
      // Awaited, not peeked: straight after "End ride + Share" nothing has
      // loaded this ride yet, and the first tap used to do nothing.
      final ride = await ref.read(rideDetailProvider(widget.rideId).future);
      if (ride == null) return;
      await _polylineLoad;
      final bikes = await bikesFuture;
      final bike = bikes.where((b) => b.id == ride.bikeId).firstOrNull;

      // Handed to the outbox rather than written straight to Firestore. The
      // rider's intent is on disk before this returns, so a share started with
      // no signal is never lost and never hangs — it posts on the next sync.
      // Photo uploads are part of the queued operation (the local file paths
      // travel with it), which is why nothing is uploaded here first: an
      // upload that succeeded while the Firestore write didn't would otherwise
      // have to be redone, orphaning the first copy.
      final deliveredNow = await outbox.enqueueShareRide(
        rideId: ride.id,
        userId: user.uid,
        userName: user.displayName ?? 'Rider',
        userPhotoUrl: user.photoURL ?? '',
        bikeId: ride.bikeId,
        bikeName: bike?.displayName ?? 'Unknown Bike',
        bikeType: bike?.cc != null ? '${bike!.cc}cc' : 'Motorcycle',
        rideDate: ride.startTime,
        distanceKm: ride.distanceKm,
        durationSeconds: ride.durationSeconds ?? 0,
        movingSeconds: ride.movingSeconds,
        maxSpeedKmh: ride.maxSpeedKmh,
        polyline: _polyline,
        audience: _audience,
        localPhotoPaths: _imagePaths,
        caption: caption.isEmpty ? null : caption,
        hardBrakeCount: ride.hardBrakeCount,
        rapidAccelCount: ride.rapidAccelCount,
        highJerkCount: ride.highJerkCount,
      );

      // Counted at the rider's intent (queued), not delivery: a share made offline is still a share.
      AnalyticsService.instance.log(AnalyticsEvent.rideShared);
      if (!mounted) return;
      if (deliveredNow) {
        // Both lists outlive this screen and would not show the new post.
        ref.invalidate(rideFeedNotifierProvider);
        ref.invalidate(myRidesProvider);
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(deliveredNow
              ? context.l10n.rideShared
              : context.l10n.savedWellPostIt),
        ),
      );
      context.go('/home/social');
    } catch (e) {
      // Reaching here now means something local failed (the queue write
      // itself), not a network problem — those are absorbed by the outbox.
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.failedShareRide(e))),
      );
    } finally {
      if (mounted) setState(() => _sharing = false);
    }
  }

  /// Empty state = one big "add photos" panel (the pre-multi-photo look).
  /// Once something is picked it becomes a thumbnail row with a remove button
  /// per photo and an add tile that disappears at the cap, so the limit is
  /// visible in the UI rather than only surfacing as an error.
  Widget _buildPhotoPicker() {
    if (_imagePaths.isEmpty) {
      return GestureDetector(
        onTap: _pickImages,
        child: Container(
          height: 180,
          decoration: BoxDecoration(
            boxShadow: context.panelShadow,
            color: context.palette.surface,
            borderRadius: BorderRadius.circular(context.shape.radiusXl),
            border: Border.all(color: context.palette.border),
          ),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.add_a_photo_outlined,
                    color: context.palette.textTertiary, size: 32),
                const SizedBox(height: 8),
                Text(context.l10n.addUpRideBike(kMaxRidePhotos),
                    style: TextStyle(
                        color: context.palette.textSecondary, fontSize: 13)),
              ],
            ),
          ),
        ),
      );
    }

    const tile = 104.0;
    // Scrolls rather than wraps: three tiles plus the add tile can exceed a
    // narrow phone's content width, and an overflow stripe in the share sheet
    // is worse than a nudge-to-scroll.
    return SizedBox(
      height: tile,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          for (var i = 0; i < _imagePaths.length; i++) ...[
            SizedBox(
              width: tile,
              height: tile,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(context.shape.radiusXl),
                    child: Image.file(File(_imagePaths[i]), fit: BoxFit.cover),
                  ),
                  Align(
                    alignment: AlignmentDirectional.topEnd,
                    child: Padding(
                      padding: const EdgeInsets.all(4),
                      child: GestureDetector(
                        onTap: () => setState(() => _imagePaths.removeAt(i)),
                        child: const CircleAvatar(
                          radius: 12,
                          backgroundColor: Colors.black54,
                          child:
                              Icon(Icons.close, size: 14, color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
          ],
          if (_imagePaths.length < kMaxRidePhotos)
            GestureDetector(
              onTap: _pickImages,
              child: Container(
                width: tile,
                height: tile,
                decoration: BoxDecoration(
                  boxShadow: context.panelShadow,
                  color: context.palette.surface,
                  borderRadius: BorderRadius.circular(context.shape.radiusXl),
                  border: Border.all(color: context.palette.border),
                ),
                child: Icon(Icons.add_photo_alternate_outlined,
                    color: context.palette.textTertiary, size: 26),
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.background,
      appBar: AppBar(
        backgroundColor: context.palette.background,
        title: Text(context.l10n.shareRide),
        leading: IconButton(
          tooltip: context.l10n.close,
          icon: const Icon(Icons.close),
          // Pop when there's somewhere to pop to; the "End ride + Share"
          // path arrives via context.go, so fall back to this ride's summary
          // rather than wiping the stack to the Record tab.
          onPressed: () => context.canPop()
              ? context.pop()
              : context.go('/ride/summary/${widget.rideId}'),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.paddingMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            EditorialLabel(context.l10n.captionLabel),
            const SizedBox(height: 10),
            TextField(
              controller: _captionController,
              maxLines: 3,
              maxLength: _captionMaxLength,
              textCapitalization: TextCapitalization.sentences,
              style:
                  TextStyle(color: context.palette.textPrimary, fontSize: 14),
              decoration: InputDecoration(
                hintText: context.l10n.saySomethingAboutThis,
                hintStyle: TextStyle(
                    color: context.palette.textTertiary, fontSize: 14),
                counterStyle: TextStyle(
                    color: context.palette.textTertiary, fontSize: 11),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                EditorialLabel(context.l10n.photosOptional),
                const Spacer(),
                Text('${_imagePaths.length}/$kMaxRidePhotos',
                    style: TextStyle(
                        color: context.palette.textTertiary, fontSize: 12)),
              ],
            ),
            const SizedBox(height: 10),
            _buildPhotoPicker(),
            const SizedBox(height: 24),
            // The post's media exactly as the feed card will lay it out: the
            // route map as the lead tile, collaged with the picked photos.
            EditorialLabel(context.l10n.sharePreviewLabel),
            const SizedBox(height: 10),
            RideMediaCollage(
              map: RideRouteMap(polyline: _preview, radius: 0),
              photoCount: _imagePaths.length,
              photoBuilder: (_, i) =>
                  Image.file(File(_imagePaths[i]), fit: BoxFit.cover),
            ),
            const SizedBox(height: 24),
            EditorialLabel(context.l10n.whoCanSeeThis),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final option in _audienceOptions(context.l10n))
                  GestureDetector(
                    onTap: () => setState(() => _audience = option.$1),
                    child: EditorialPill(
                      option.$2,
                      filled: _audience == option.$1,
                      tone: _audience == option.$1
                          ? PillTone.accent
                          : PillTone.neutral,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              _audienceOptions(context.l10n)
                  .firstWhere((o) => o.$1 == _audience)
                  .$3,
              style:
                  TextStyle(fontSize: 12, color: context.palette.textTertiary),
            ),
            const SizedBox(height: 4),
            Text(
              context.l10n.routeEndsHiddenNote,
              style:
                  TextStyle(fontSize: 12, color: context.palette.textTertiary),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: _sharing ? null : _share,
              child: _sharing
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: Colors.white),
                    )
                  : Text(context.l10n.shareAction),
            ),
          ],
        ),
      ),
    );
  }
}
