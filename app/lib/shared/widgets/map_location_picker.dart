import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../../core/theme/app_theme_context.dart';
import 'app_tile_layer.dart';
import '../../core/i18n/l10n_context.dart';

/// A "drop a pin" location picker: the map pans freely underneath a fixed
/// center pin (the same interaction pattern Google/Uber use for pin-drop) —
/// simpler and more reliable than drag-a-marker gestures in `flutter_map`
/// without extra plugins. Reports the panned-to point via [onLocationChanged]
/// as the map moves.
class MapLocationPicker extends StatefulWidget {
  final LatLng initialCenter;
  final double initialZoom;

  /// The point under the pin, and the zoom it was picked at.
  final void Function(LatLng center, double zoom) onLocationChanged;
  final double height;

  const MapLocationPicker({
    super.key,
    required this.initialCenter,
    this.initialZoom = 15,
    required this.onLocationChanged,
    this.height = 220,
  });

  @override
  State<MapLocationPicker> createState() => _MapLocationPickerState();
}

class _MapLocationPickerState extends State<MapLocationPicker> {
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(context.shape.radiusXl),
      child: SizedBox(
        height: widget.height,
        child: Stack(
          alignment: Alignment.center,
          children: [
            FlutterMap(
              options: MapOptions(
                initialCenter: widget.initialCenter,
                initialZoom: widget.initialZoom,
                onPositionChanged: (camera, hasGesture) =>
                    widget.onLocationChanged(camera.center, camera.zoom),
              ),
              children: const [
                AppTileLayer(),
              ],
            ),
            // Fixed center pin — the map moves, this stays put. Offset up by
            // half its height so the pin's *tip* (not its center) marks the
            // picked point, matching how a real map pin reads.
            Padding(
              padding: const EdgeInsets.only(bottom: 32),
              child: Icon(Icons.location_pin,
                  size: 40, color: context.palette.primary),
            ),
            IgnorePointer(
              child: Container(
                alignment: Alignment.bottomCenter,
                padding: const EdgeInsets.only(bottom: 8),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius:
                        BorderRadius.circular(context.shape.radiusFull),
                  ),
                  child: Text(context.l10n.dragMapMovePin,
                      style:
                          const TextStyle(color: Colors.white, fontSize: 11)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
