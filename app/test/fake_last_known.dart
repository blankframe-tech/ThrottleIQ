import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';

/// A phone with no location permission yet, and maybe an old fix. Asking for
/// permission, or for a new fix, fails the test.
class FakeLastKnown extends GeolocatorPlatform {
  FakeLastKnown._(this.last);

  final Position? last;

  static void install(double? lat, double? lng) {
    final original = GeolocatorPlatform.instance;
    addTearDown(() => GeolocatorPlatform.instance = original);
    GeolocatorPlatform.instance = FakeLastKnown._(lat == null
        ? null
        : Position(
            latitude: lat,
            longitude: lng!,
            timestamp: DateTime(2026),
            accuracy: 30,
            altitude: 0,
            altitudeAccuracy: 0,
            heading: 0,
            headingAccuracy: 0,
            speed: 0,
            speedAccuracy: 0));
  }

  @override
  Future<Position?> getLastKnownPosition(
          {bool forceLocationManager = false}) async =>
      last;

  @override
  Future<LocationPermission> checkPermission() async =>
      LocationPermission.deniedForever;

  @override
  Future<LocationPermission> requestPermission() =>
      throw TestFailure('asked for location permission');

  @override
  Future<Position> getCurrentPosition({LocationSettings? locationSettings}) =>
      throw TestFailure('asked for a new fix');
}
