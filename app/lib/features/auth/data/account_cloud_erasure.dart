import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:throttleiq/core/utils/error_reporter.dart';

/// Delete account on the Spark plan (no Cloud Functions): removes what
/// firestore.rules lets the owner delete, most sensitive first. Best effort,
/// one step failing never stops the others.
///
/// Kept on purpose for the by-hand deletion (account_deletion_runbook.md),
/// which finds and verifies the rider by them: `users/{uid}` (hidden here),
/// `private/account`, `emailLookup`, the username and `cloudinaryAssets`.
Future<void> eraseAccountCloudData(
  FirebaseFirestore db,
  String uid, {
  required Future<void> Function(String rideId) deleteSharedRide,
}) async {
  final user = db.collection('users').doc(uid);

  Future<void> step(String label, Future<void> Function() run) async {
    try {
      await run();
    } catch (e, st) {
      reportSilently(e, st, where: 'auth.eraseCloud.$label');
    }
  }

  Future<void> deleteAll(String label, Query<Map<String, dynamic>> query,
          {String? keepId}) =>
      step(label, () async {
        final docs =
            (await query.get()).docs.where((d) => d.id != keepId).toList();
        for (var i = 0; i < docs.length; i += 400) {
          final batch = db.batch();
          for (final doc in docs.skip(i).take(400)) {
            batch.delete(doc.reference);
          }
          await batch.commit();
        }
      });

  await step('hideProfile', () async {
    if (!(await user.get()).exists) return;
    await user.set({
      'visibility': 'private',
      'bikesVisibility': 'private',
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  });
  await deleteAll(
      'rideLinks', db.collection('rideLinks').where('userId', isEqualTo: uid));
  await step('sharedRides', () async {
    final shared =
        await db.collection('rides').where('userId', isEqualTo: uid).get();
    for (final ride in shared.docs) {
      await step('sharedRide', () => deleteSharedRide(ride.id));
    }
  });
  // Medical card, privacy-zone anchors, maintenance settings backups.
  await deleteAll('private', user.collection('private'), keepId: 'account');
  await deleteAll('emergencyContacts', user.collection('emergencyContacts'));
  final follows = db.collection('follows');
  await deleteAll('following', follows.where('followerUid', isEqualTo: uid));
  await deleteAll('followers', follows.where('followeeUid', isEqualTo: uid));
  for (final name in const [
    'routes',
    'bikes',
    'maintenance',
    'bikeNotes',
    'receipts',
    'fuelLogs',
    'impactEvents',
    'falseCrashPositives',
    'notifications',
    'blocks',
  ]) {
    await deleteAll(name, user.collection(name));
  }
  // Rides go last and a few at a time: they are by far the slowest, and the
  // caller gives up waiting after a timeout.
  await step('rides', () async {
    final rides = (await user.collection('rides').get()).docs;
    for (var i = 0; i < rides.length; i += 10) {
      await Future.wait(rides.skip(i).take(10).map((ride) async {
        await deleteAll('track', ride.reference.collection('track'));
        await deleteAll('jamLabels', ride.reference.collection('jamLabels'));
        await step('ride', () => ride.reference.delete());
      }));
    }
  });
}
