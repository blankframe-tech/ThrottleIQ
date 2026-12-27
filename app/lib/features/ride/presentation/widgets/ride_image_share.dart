import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:latlong2/latlong.dart' show LatLng;
import 'package:path_provider/path_provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/analytics/analytics_service.dart';
import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/services/home_widget_service.dart'
    show formatKm, formatSpeed;
import '../../../../core/theme/app_theme_context.dart';
import '../../../../core/utils/error_reporter.dart';
import '../../../../core/utils/formatters/speed_formatter.dart';
import '../../../../shared/widgets/editorial.dart';
import '../../../../shared/widgets/riding_score_badge.dart';
import '../../../maintenance/presentation/providers/maintenance_provider.dart'
    show maintenanceImperialProvider;
import '../../../social/data/repositories/ride_link_repository.dart';
import '../../../social/domain/utilities/privacy_zone_clipper.dart';
import '../../../social/domain/utilities/privacy_zone_salt.dart';
import '../../../social/domain/utilities/ride_link.dart';
import '../../domain/entities/ride_entity.dart';

/// Stands in for the ride's own link when that could not be saved: the
/// install page, tagged so installs from shared rides can be counted.
const String kRideImageInstallUrl =
    'https://www.blankframe.tech/throttle-iq/install/?c=ride';

/// The route drawn on a ride image: trimmed exactly like a shared ride's, so
/// the picture never leads back to where the rider started or stopped.
Future<List<LatLng>> trimmedRouteForImage(
  String userId,
  List<LatLng> polyline, {
  PrivacyZoneSalt? salt,
}) async {
  // Stored seeds or a throw: a random decoy per image would hide a different
  // circle each time, and two circles around one home narrow it down.
  final (start, end) = await (salt ?? PrivacyZoneSalt()).storedSeedsFor(
      userId, polyline,
      readTimeout: const Duration(seconds: 5));
  return PrivacyZoneClipper.clipForSharing(polyline, seed: start, endSeed: end);
}

/// Preview of the ride image with its share button. [route] must come from
/// [trimmedRouteForImage].
class RideImageSheet extends ConsumerStatefulWidget {
  final RideEntity ride;
  final Future<List<LatLng>> route;
  final int score;

  const RideImageSheet({
    super.key,
    required this.ride,
    required this.route,
    required this.score,
  });

  static Future<void> show(
    BuildContext context, {
    required RideEntity ride,
    required List<LatLng> polyline,
    required int score,
  }) {
    final route = trimmedRouteForImage(ride.userId, polyline)
        .catchError((Object e, StackTrace st) {
      // No route line rather than an untrimmed one.
      reportSilently(e, st, where: 'rideImage.trim');
      return <LatLng>[];
    });
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => RideImageSheet(ride: ride, route: route, score: score),
    );
  }

  @override
  ConsumerState<RideImageSheet> createState() => _RideImageSheetState();
}

class _RideImageSheetState extends ConsumerState<RideImageSheet> {
  final GlobalKey _cardKey = GlobalKey();
  final GlobalKey _shareButtonKey = GlobalKey();
  bool _sharing = false;
  late String _link = buildRideLink(widget.ride.id);

  Future<void> _share() async {
    if (_sharing) return;
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    setState(() => _sharing = true);
    try {
      try {
        await ref
            .read(rideLinkRepositoryProvider)
            .save(widget.ride, route: await widget.route, score: widget.score);
      } catch (e, st) {
        // The picture still goes out, with a link that works.
        reportSilently(e, st, where: 'rideImage.link');
        if (!mounted) return;
        setState(() => _link = kRideImageInstallUrl);
        await WidgetsBinding.instance.endOfFrame;
      }
      final boundary =
          _cardKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
      if (boundary == null) throw StateError('ride card not laid out');
      final image = await boundary.toImage(pixelRatio: 3);
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      if (bytes == null) throw StateError('PNG encode failed');
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/throttleiq_ride.png');
      await file.writeAsBytes(bytes.buffer.asUint8List(), flush: true);
      if (!mounted) return;

      Rect? origin;
      final box =
          _shareButtonKey.currentContext?.findRenderObject() as RenderBox?;
      if (box != null && box.hasSize) {
        origin = box.localToGlobal(Offset.zero) & box.size;
      }
      final result = await Share.shareXFiles(
        [XFile(file.path, mimeType: 'image/png')],
        text: _link == kRideImageInstallUrl
            ? l10n.statsShareGetApp(_link)
            : l10n.rideShareText(_link),
        sharePositionOrigin: origin,
      );
      if (result.status != ShareResultStatus.dismissed) {
        unawaited(
            AnalyticsService.instance.log(AnalyticsEvent.rideImageShared));
      }
    } catch (e, st) {
      reportNonFatal(e, st, reason: 'ride image share');
      // A snack bar would sit under the sheet, so close it first.
      if (mounted) navigator.pop();
      messenger.showSnackBar(SnackBar(content: Text(l10n.exportFailedMessage)));
    } finally {
      if (mounted) setState(() => _sharing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final imperial = ref.watch(maintenanceImperialProvider);
    return FutureBuilder<List<LatLng>>(
      future: widget.route,
      builder: (context, snapshot) {
        final ready = snapshot.connectionState == ConnectionState.done;
        return SingleChildScrollView(
          // Edge-to-edge (Android 15): keep Share above the navigation bar.
          padding: const EdgeInsets.all(16) +
              EdgeInsets.only(bottom: MediaQuery.viewPaddingOf(context).bottom),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (!ready)
                const Padding(
                  padding: EdgeInsets.all(48),
                  child: CircularProgressIndicator(),
                )
              else
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: RepaintBoundary(
                    key: _cardKey,
                    // The exported picture must not depend on the phone's
                    // text size.
                    child: MediaQuery(
                      data: MediaQuery.of(context)
                          .copyWith(textScaler: TextScaler.noScaling),
                      child: RideCard(
                        ride: widget.ride,
                        route: snapshot.data ?? const [],
                        score: widget.score,
                        imperial: imperial,
                        link: _link,
                      ),
                    ),
                  ),
                ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  key: _shareButtonKey,
                  onPressed: ready && !_sharing ? _share : null,
                  icon: const Icon(Icons.ios_share, size: 18),
                  label: Text(context.l10n.shareAction),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// The ride picture. [link] is what its QR opens; null leaves the QR out.
class RideCard extends StatelessWidget {
  final RideEntity ride;
  final List<LatLng> route;
  final int score;
  final bool imperial;
  final String? link;

  const RideCard({
    super.key,
    required this.ride,
    required this.route,
    required this.score,
    required this.imperial,
    required this.link,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.palette;
    final date = DateFormat.yMMMEd(Localizations.localeOf(context).toString())
      ..useNativeDigits = false;
    final moving = ride.movingSeconds ?? 0;

    return Container(
      width: 360,
      color: p.background,
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('ThrottleIQ', style: display(context, 24, color: p.textPrimary)),
          Text(date.format(ride.startTime),
              style: TextStyle(fontSize: 13, color: p.textSecondary)),
          if (route.length > 1) ...[
            const SizedBox(height: 12),
            SizedBox(
              height: 200,
              child: CustomPaint(painter: RideRoutePainter(route, p.primary)),
            ),
          ],
          const SizedBox(height: 12),
          Row(
            children: [
              _stat(context, formatKm(ride.distanceKm, imperial: imperial),
                  l10n.distanceLower),
              _stat(
                context,
                SpeedFormatter.durationFromSeconds(
                    moving > 0 ? moving : (ride.durationSeconds ?? 0)),
                moving > 0 ? l10n.movingStatLabel : l10n.durationStatLabel,
              ),
              _stat(context, formatSpeed(ride.avgSpeedKmh, imperial: imperial),
                  l10n.avgSpeed),
            ],
          ),
          const SizedBox(height: 12),
          RidingScoreBadge(score: score),
          if (link case final link?) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                QrImageView(
                  data: link,
                  size: 76,
                  backgroundColor: Colors.white,
                  padding: const EdgeInsets.all(5),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                      link == kRideImageInstallUrl
                          ? 'blankframe.tech/throttle-iq/\ninstall/?c=ride'
                          : l10n.rideCardScanHint,
                      style: TextStyle(fontSize: 12, color: p.textSecondary)),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _stat(BuildContext context, String value, String label) => Expanded(
        child: Column(
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(value,
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: context.palette.textPrimary)),
            ),
            // One casing for every stat (the strings differ; Bangla has none).
            Text(label.toLowerCase(),
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 11, color: context.palette.textSecondary)),
          ],
        ),
      );
}

/// The route as a bare line: no map, no names, no coordinates. North is up and
/// the shape keeps its proportions.
@visibleForTesting
class RideRoutePainter extends CustomPainter {
  final List<LatLng> points;
  final Color color;

  const RideRoutePainter(this.points, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    // A degree of longitude is shorter than one of latitude.
    final k = math.cos(points.first.latitude * math.pi / 180);
    final xs = [for (final p in points) p.longitude * k];
    final ys = [for (final p in points) -p.latitude];
    final minX = xs.reduce(math.min), maxX = xs.reduce(math.max);
    final minY = ys.reduce(math.min), maxY = ys.reduce(math.max);
    const inset = 6.0;
    final span = math.max(
      (maxX - minX) / (size.width - 2 * inset),
      (maxY - minY) / (size.height - 2 * inset),
    );
    if (span <= 0) return;
    Offset at(int i) => Offset(
          size.width / 2 + (xs[i] - (minX + maxX) / 2) / span,
          size.height / 2 + (ys[i] - (minY + maxY) / 2) / span,
        );
    final path = Path()..moveTo(at(0).dx, at(0).dy);
    for (var i = 1; i < points.length; i++) {
      path.lineTo(at(i).dx, at(i).dy);
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(RideRoutePainter old) =>
      old.points != points || old.color != color;
}
