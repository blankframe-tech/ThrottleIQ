import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/features/auth/data/account_cloud_erasure.dart';

/// Delete account removes what the owner may delete and keeps what the
/// by-hand deletion needs to find and verify the rider.
void main() {
  test('erases the rider, leaves others and the runbook records', () async {
    final db = FakeFirebaseFirestore();
    final gone = [
      'users/u1/rides/r1',
      'users/u1/rides/r1/track/c1',
      'users/u1/bikes/b1',
      'users/u1/emergencyContacts/e1',
      'users/u1/private/medical',
      'users/u1/private/privacy',
      'users/u1/private/maintenanceSettings_b1',
      for (var i = 2; i <= 25; i++) 'users/u1/rides/r$i',
      'follows/u1_u2',
      'follows/u2_u1',
    ];
    const kept = [
      'users/u1/private/account',
      'users/u2/bikes/b1',
      'follows/u2_u3',
      'rides/theirs',
    ];
    for (final path in [...gone, ...kept]) {
      await db.doc(path).set({
        'followerUid': path.split('/').last.split('_').first,
        'followeeUid': path.split('_').last,
        'userId': 'u2',
      });
    }
    await db.doc('users/u1').set({'visibility': 'public', 'username': 'me'});
    await db.doc('rides/mine').set({'userId': 'u1'});
    await db.doc('rideLinks/mine').set({'userId': 'u1'});
    await db.doc('rideLinks/theirs').set({'userId': 'u2'});

    final shared = <String>[];
    await eraseAccountCloudData(db, 'u1',
        deleteSharedRide: (id) async => shared.add(id));

    expect(shared, ['mine']);
    expect((await db.collection('rideLinks').get()).docs.map((d) => d.id),
        ['theirs']);
    for (final path in gone) {
      expect((await db.doc(path).get()).exists, isFalse, reason: path);
    }
    for (final path in kept) {
      expect((await db.doc(path).get()).exists, isTrue, reason: path);
    }
    final profile = (await db.doc('users/u1').get()).data()!;
    expect(profile['visibility'], 'private');
    expect(profile['username'], 'me');
  });

  test('one failing step does not stop the rest', () async {
    final db = FakeFirebaseFirestore();
    await db.doc('rides/mine').set({'userId': 'u1'});
    await db.doc('users/u1/bikes/b1').set({'name': 'x'});
    await eraseAccountCloudData(db, 'u1',
        deleteSharedRide: (_) async => throw StateError('denied'));
    expect((await db.doc('users/u1/bikes/b1').get()).exists, isFalse);
  });
}
