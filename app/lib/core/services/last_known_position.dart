import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

/// Where a map opens when nothing says where the rider is.
const worldViewCenter = LatLng(20, 0);
const worldViewZoom = 1.0;

/// Where this phone last had a fix, to open a map on before GPS answers. It
/// may be old: never show or save it as the rider's own position. Null when
/// there is none, or no location permission (this never asks for it).
Future<LatLng?> lastKnownPosition() async {
  try {
    final fix = await Geolocator.getLastKnownPosition();
    return fix == null ? null : LatLng(fix.latitude, fix.longitude);
  } on Exception {
    return null;
  }
}
