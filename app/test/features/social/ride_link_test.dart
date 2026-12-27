import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:throttleiq/features/ride/domain/entities/ride_entity.dart';
import 'package:throttleiq/features/social/data/repositories/ride_link_repository.dart';
import 'package:throttleiq/features/social/data/repositories/ride_share_repository.dart';
import 'package:throttleiq/features/social/domain/utilities/ride_link.dart';

void main() {
  const photo = 'https://res.cloudinary.com/vjvcigkt/a.jpg';
  final ride = RideEntity(
    id: 'r1',
    userId: 'u1',
    bikeId: 'b1',
    startTime: DateTime(2026, 12, 26, 8),
    distanceM: 38600,
    durationSeconds: 6000,
    movingSeconds: 5160,
    avgSpeedMs: 7.5,
  );
  // 1 km north, then about 0.5 km east.
  const route = [
    LatLng(23.80, 90.40),
    LatLng(23.809, 90.40),
    LatLng(23.809, 90.405),
  ];

  test('parses its own links and nothing else', () {
    expect(parseRideUri(Uri.parse(buildRideLink('r-1'))), 'r-1');
    expect(parseRideUri(Uri.parse('throttleiq://ride/r-1')), 'r-1');
    for (final other in [
      'throttleiq://startride',
      'throttleiq://u/r-1',
      'https://evil.example/ride/r-1',
      'https://throttleiqfb.web.app/ride/',
      'https://throttleiqfb.web.app/ride/a%2Fb',
      'https://throttleiqfb.web.app/live/r-1',
    ]) {
      expect(parseRideUri(Uri.parse(other)), isNull, reason: other);
    }
  });

  test('a saved link holds the picture, not the place, name or bike', () async {
    final db = FakeFirebaseFirestore();
    final links = RideLinkRepository(db);
    await links.save(ride, route: route, score: 90);

    final raw = (await db.doc('rideLinks/r1').get()).data()!;
    expect(raw['route'], [0, 1000, 0, 0, isA<int>(), 0]);
    expect(raw.keys, isNot(contains('bikeId')));
    expect(raw.toString(), isNot(contains('90.4')));

    final back = (await links.get('r1'))!;
    expect(back.ride.distanceKm, 38.6);
    expect(back.ride.avgSpeedKmh, 27);
    expect(back.score, 90);
    expect(back.route.length, 3);
    // Still north first, then east.
    expect(back.route[1].latitude, greaterThan(back.route[0].latitude));
    expect(back.route[2].longitude, greaterThan(back.route[1].longitude));
    expect(back.photoUrls, isEmpty);
    expect(await links.get('nope'), isNull);
  });

  test('a very long route stays small', () {
    final shape = RideLinkRepository.encodeRouteShape(
        [for (var i = 0; i < 5000; i++) LatLng(23 + i * 1e-4, 90)]);
    expect(shape.length, lessThanOrEqualTo(700));
    expect(shape.sublist(shape.length - 2), [0, 0]);
  });

  test('photos show only while the ride is posted publicly', () async {
    final db = FakeFirebaseFirestore();
    final links = RideLinkRepository(db);
    Future<void> post(String audience) => db.doc('rides/r1').set({
          'userId': 'u1',
          'audience': audience,
          'photoUrls': [photo],
        });

    // Never shared by link: posting makes none.
    await post('public');
    await links.syncPhotos('r1');
    expect(await links.get('r1'), isNull);

    await links.save(ride, route: route, score: 90);
    expect((await links.get('r1'))!.photoUrls, [photo]);
    await post('followers');
    await links.syncPhotos('r1');
    expect((await links.get('r1'))!.photoUrls, isEmpty);
  });

  test('removing the post removes the link', () async {
    final db = FakeFirebaseFirestore();
    await RideLinkRepository(db).save(ride, route: route, score: 90);
    await RideShareRepository.withFirestore(db).deleteSharedRide('r1');
    expect((await db.doc('rideLinks/r1').get()).exists, isFalse);
  });
}
