import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';

import '../../core/theme/app_theme_context.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/utils/formatters/speed_formatter.dart';
import 'app_tile_layer.dart';
import '../../core/i18n/l10n_context.dart';
import '../../features/ride/domain/calculators/speed_segments.dart';
import '../../features/ride/presentation/speed_band_style.dart';
import '../../features/maintenance/presentation/providers/maintenance_provider.dart'
    show maintenanceImperialProvider;

/// Dedicated full-screen interactive route map explorer.
///
/// Gives riders a large map canvas to pinch-zoom, pan, zoom in/out with
/// dedicated buttons, recenter, and tap on route waypoints to inspect
/// coordinates and progression details.
///
/// Generalized off `SharedRideEntity` (it started life inside the social
/// shared-ride-detail screen) so both a shared post and a rider's own
/// private ride summary can push the same explorer — see
/// `DOCS/Handoff for agents and Todos/issues_fixed.md`'s "why does the
/// social ride detail look cooler" note.
class FullScreenRouteMapScreen extends ConsumerStatefulWidget {
  final List<LatLng> polyline;

  /// Per-point speeds, index-paired with [polyline]. Empty (or mismatched)
  /// draws one primary-colour line instead of speed bands.
  final List<double> speedsMs;
  final String title;
  final String subtitle;
  final double distanceKm;
  final int durationSeconds;
  final double maxSpeedKmh;
  final double avgSpeedKmh;

  const FullScreenRouteMapScreen({
    super.key,
    required this.polyline,
    this.speedsMs = const [],
    required this.title,
    required this.subtitle,
    required this.distanceKm,
    required this.durationSeconds,
    required this.maxSpeedKmh,
    required this.avgSpeedKmh,
  });

  @override
  ConsumerState<FullScreenRouteMapScreen> createState() =>
      _FullScreenRouteMapScreenState();
}

class _FullScreenRouteMapScreenState
    extends ConsumerState<FullScreenRouteMapScreen> {
  final MapController _controller = MapController();
  LatLng? _selectedPoint;
  int? _selectedPointIndex;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _recenter() {
    if (widget.polyline.isEmpty) return;
    _controller.fitCamera(
      CameraFit.coordinates(
        coordinates: widget.polyline,
        padding: const EdgeInsets.fromLTRB(40, 90, 40, 220),
        maxZoom: 16,
      ),
    );
  }

  void _zoomIn() {
    try {
      final currentZoom = _controller.camera.zoom;
      _controller.move(
          _controller.camera.center, (currentZoom + 1).clamp(1.0, 18.0));
    } catch (_) {/* controller not attached to a map yet */}
  }

  void _zoomOut() {
    try {
      final currentZoom = _controller.camera.zoom;
      _controller.move(
          _controller.camera.center, (currentZoom - 1).clamp(1.0, 18.0));
    } catch (_) {/* controller not attached to a map yet */}
  }

  void _onMapTap(TapPosition tapPosition, LatLng point) {
    if (widget.polyline.isEmpty) return;
    const distance = Distance();
    int closestIndex = 0;
    double minDistance = double.infinity;
    for (int i = 0; i < widget.polyline.length; i++) {
      final d = distance.as(LengthUnit.Meter, point, widget.polyline[i]);
      if (d < minDistance) {
        minDistance = d;
        closestIndex = i;
      }
    }
    setState(() {
      _selectedPoint = widget.polyline[closestIndex];
      _selectedPointIndex = closestIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    final imperial = ref.watch(maintenanceImperialProvider);
    final polyline = widget.polyline;
    final start = polyline.isNotEmpty ? polyline.first : null;
    final finish = polyline.length > 1 ? polyline.last : null;
    final speedSegments = buildSpeedSegments(polyline, widget.speedsMs);

    return Scaffold(
      backgroundColor: context.palette.background,
      body: Stack(
        children: [
          // 1. Full-screen FlutterMap
          FlutterMap(
            mapController: _controller,
            options: MapOptions(
              initialCenter: polyline.first,
              initialZoom: 13,
              initialCameraFit: CameraFit.coordinates(
                coordinates: polyline,
                padding: const EdgeInsets.fromLTRB(40, 90, 40, 220),
                maxZoom: 16,
              ),
              interactionOptions: const InteractionOptions(
                flags: InteractiveFlag.all,
              ),
              onTap: _onMapTap,
            ),
            children: [
              const AppTileLayer(),
              if (polyline.length > 1)
                PolylineLayer(
                  polylines: speedSegments.isNotEmpty
                      ? [
                          for (final segment in speedSegments)
                            Polyline(
                              points: segment.points,
                              color: segment.band.color(context),
                              strokeWidth: 5.0,
                            ),
                        ]
                      : [
                          Polyline(
                            points: polyline,
                            color: context.palette.primary,
                            strokeWidth: 5.0,
                          ),
                        ],
                ),
              MarkerLayer(
                markers: [
                  if (start != null)
                    Marker(
                      point: start,
                      width: 60,
                      height: 60,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 4, vertical: 2),
                            decoration: BoxDecoration(
                              color: context.palette.success,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              context.l10n.startCaps,
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                          Icon(Icons.location_on,
                              color: context.palette.success, size: 24),
                        ],
                      ),
                    ),
                  if (finish != null)
                    Marker(
                      point: finish,
                      width: 60,
                      height: 60,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 4, vertical: 2),
                            decoration: BoxDecoration(
                              color: context.palette.danger,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              context.l10n.finishCaps,
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                          Icon(Icons.flag,
                              color: context.palette.danger, size: 24),
                        ],
                      ),
                    ),
                  if (_selectedPoint != null)
                    Marker(
                      point: _selectedPoint!,
                      width: 36,
                      height: 36,
                      child: Icon(Icons.navigation,
                          color: context.palette.warning, size: 28),
                    ),
                ],
              ),
            ],
          ),

          // 2. Top Bar
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor:
                        context.palette.surface.withValues(alpha: 0.9),
                    child: IconButton(
                      tooltip: context.l10n.back,
                      icon: Icon(Icons.arrow_back,
                          color: context.palette.textPrimary),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        boxShadow: context.panelShadow,
                        color: context.palette.surface.withValues(alpha: 0.9),
                        borderRadius:
                            BorderRadius.circular(context.shape.radiusFull),
                        border: Border.all(color: context.palette.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            widget.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: context.palette.textPrimary,
                            ),
                          ),
                          Text(
                            widget.subtitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                fontSize: 11,
                                color: context.palette.textSecondary),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  CircleAvatar(
                    backgroundColor:
                        context.palette.surface.withValues(alpha: 0.9),
                    child: IconButton(
                      tooltip: context.l10n.close,
                      icon:
                          Icon(Icons.close, color: context.palette.textPrimary),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 3. Floating Zoom & Recenter controls
          Positioned(
            right: 16,
            bottom: 210,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                FloatingActionButton.small(
                  heroTag: 'fullscreen_zoom_in',
                  key: const Key('fullscreen_zoom_in_button'),
                  backgroundColor:
                      context.palette.surface.withValues(alpha: 0.9),
                  foregroundColor: context.palette.textPrimary,
                  tooltip: context.l10n.zoomIn,
                  onPressed: _zoomIn,
                  child: const Icon(Icons.add, size: 20),
                ),
                const SizedBox(height: 8),
                FloatingActionButton.small(
                  heroTag: 'fullscreen_zoom_out',
                  key: const Key('fullscreen_zoom_out_button'),
                  backgroundColor:
                      context.palette.surface.withValues(alpha: 0.9),
                  foregroundColor: context.palette.textPrimary,
                  tooltip: context.l10n.zoomOut,
                  onPressed: _zoomOut,
                  child: const Icon(Icons.remove, size: 20),
                ),
                const SizedBox(height: 8),
                FloatingActionButton.small(
                  heroTag: 'fullscreen_recenter',
                  key: const Key('fullscreen_recenter_button'),
                  backgroundColor:
                      context.palette.surface.withValues(alpha: 0.9),
                  foregroundColor: context.palette.textPrimary,
                  tooltip: context.l10n.recenterRoute,
                  onPressed: _recenter,
                  child: const Icon(Icons.my_location, size: 18),
                ),
              ],
            ),
          ),

          // 4. Selected waypoint callout badge (if tapped)
          if (_selectedPoint != null && _selectedPointIndex != null)
            Positioned(
              top: 80,
              left: 20,
              right: 20,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: context.palette.surface.withValues(alpha: 0.95),
                  borderRadius: BorderRadius.circular(context.shape.radiusMd),
                  border:
                      Border.all(color: context.palette.warning, width: 1.5),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withValues(alpha: 0.15),
                        blurRadius: 8),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(Icons.place, color: context.palette.warning, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            context.l10n.waypoint(
                                _selectedPointIndex! + 1, polyline.length),
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: context.palette.textPrimary,
                            ),
                          ),
                          Text(
                            'Lat: ${_selectedPoint!.latitude.toStringAsFixed(5)}, Lng: ${_selectedPoint!.longitude.toStringAsFixed(5)}',
                            style: TextStyle(
                                fontSize: 11,
                                color: context.palette.textSecondary),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: context.l10n.close,
                      icon: const Icon(Icons.close, size: 16),
                      padding: EdgeInsets.zero,
                      constraints:
                          const BoxConstraints(minWidth: 24, minHeight: 24),
                      onPressed: () => setState(() {
                        _selectedPoint = null;
                        _selectedPointIndex = null;
                      }),
                    ),
                  ],
                ),
              ),
            ),

          // 5. Bottom Route Telemetry & Action Card
          Positioned(
            left: 16,
            right: 16,
            bottom: 24,
            child: Container(
              padding: const EdgeInsets.all(AppDimensions.paddingMd),
              decoration: BoxDecoration(
                color: context.palette.surface.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(context.shape.radiusLg),
                border: Border.all(color: context.palette.border),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _telemetryMini(
                          context.l10n.distanceLabel,
                          SpeedFormatter.km(widget.distanceKm,
                              imperial: imperial)),
                      _telemetryMini(
                          context.l10n.duration,
                          SpeedFormatter.durationFromSeconds(
                              widget.durationSeconds)),
                      _telemetryMini(
                          context.l10n.maxSpeed,
                          SpeedFormatter.kmh(widget.maxSpeedKmh,
                              imperial: imperial)),
                      _telemetryMini(
                          context.l10n.avgSpeed,
                          SpeedFormatter.kmh(widget.avgSpeedKmh,
                              imperial: imperial)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Container(height: 1, color: context.palette.border),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(Icons.info_outline,
                          size: 14, color: context.palette.textTertiary),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          context.l10n.gpsPointsTapRoute(polyline.length),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              fontSize: 11,
                              color: context.palette.textTertiary),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _telemetryMini(String label, String value) {
    return Column(
      children: [
        Text(value,
            style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: context.palette.textPrimary)),
        const SizedBox(height: 2),
        Text(label,
            style:
                TextStyle(fontSize: 10, color: context.palette.textSecondary)),
      ],
    );
  }
}
