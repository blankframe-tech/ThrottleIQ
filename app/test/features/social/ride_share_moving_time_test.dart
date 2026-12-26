import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/features/social/data/repositories/ride_share_repository.dart';

/// Firestore rules that refuse the first [denials] writes to a ride.
class _Rules extends FakeFirebaseFirestore {
  _Rules(this.denials);
  int denials;

  @override
  // ignore: strict_raw_type, type_annotate_public_apis
  Future<void> maybeThrowSecurityException(String path, method) async {
    if ('$method'.endsWith('write') && denials-- > 0) {
      throw FirebaseException(
          plugin: 'cloud_firestore', code: 'permission-denied');
    }
  }
}

void main() {
  Future<Map<String, dynamic>?> share(FakeFirebaseFirestore db,
      {int? moving = 1800}) async {
    await RideShareRepository.withFirestore(db).shareRide(
      rideId: 'r1',
      userId: 'u1',
      userName: 'A',
      userPhotoUrl: '',
      bikeId: 'b1',
      bikeName: 'FZ',
      bikeType: '150cc',
      rideDate: DateTime(2026, 12, 1),
      distanceKm: 10,
      durationSeconds: 3600,
      movingSeconds: moving,
      maxSpeedKmh: 45,
      polyline: const [],
      mapSnapshotUrl: null,
      audience: 'public',
    );
    return (await db.collection('rides').doc('r1').get()).data();
  }

  test('a share carries its moving time, never above the duration', () async {
    expect((await share(_Rules(0)))!['movingSeconds'], 1800);
    expect((await share(_Rules(0), moving: 3601))!['movingSeconds'], 3600);
    expect(
        await share(_Rules(0), moving: null), isNot(contains('movingSeconds')));
  });

  test('rules that refuse the new field still get the post, without it',
      () async {
    final data = await share(_Rules(1));
    expect(data!['distanceKm'], 10);
    expect(data, isNot(contains('movingSeconds')));
  });

  test('a share refused for another reason still fails', () async {
    await expectLater(share(_Rules(2)), throwsA(isA<FirebaseException>()));
    await expectLater(
        share(_Rules(1), moving: null), throwsA(isA<FirebaseException>()));
  });
}
