import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/features/social/data/repositories/group_ride_repository.dart';
import 'package:throttleiq/features/social/domain/entities/group_ride_entity.dart';
import 'package:throttleiq/features/social/domain/utilities/group_ride_liveness.dart';

/// Refuses the ride read the way the rules do for a finished ride.
class _EndedRideRepo extends GroupRideRepository {
  _EndedRideRepo(super.fs) : super.withFirestore();

  @override
  Future<GroupRideEntity?> getGroupRidePreview(String groupRideId) async =>
      throw FirebaseException(
          plugin: 'cloud_firestore', code: 'permission-denied');
}

void main() {
  late FakeFirebaseFirestore fs;
  late GroupRideRepository repo;

  setUp(() {
    fs = FakeFirebaseFirestore();
    repo = GroupRideRepository.withFirestore(fs);
  });

  Future<Map<String, dynamic>> ride(String id) async =>
      (await fs.doc('groupRides/$id').get()).data()!;

  Future<String> create() => repo.createGroupRide(
        creatorId: 'c',
        creatorName: 'C',
        name: 'Ride',
        startTime: DateTime.now(),
        status: 'active',
      );

  Future<void> accept(String id, String uid) => repo.acceptInvitation(
      groupRideId: id, userId: uid, userName: uid, userPhotoUrl: '');

  test('a heartbeat not yet confirmed by the server does not look abandoned',
      () async {
    final old = DateTime.now().subtract(const Duration(hours: 6));
    await fs.doc('groupRides/g').set({
      'creatorId': 'c',
      'creatorName': 'C',
      'name': 'Tour',
      'startTime': old,
      'createdAt': old,
      'status': 'active',
      'memberIds': ['c'],
      'lastActiveAt': null,
    });

    final got = (await repo.watchActiveGroupRidesForUser('c').first).single;

    expect(isGroupRideLive(got, now: DateTime.now()), isTrue);
  });

  test('ten friends are all invited, and one can still join by code', () async {
    final id = await create();
    await repo.inviteUsers(groupRideId: id, invitees: [
      for (var i = 0; i < 10; i++)
        GroupRideInvitee(userId: 'f$i', userName: 'F$i'),
    ]);

    expect((await ride(id))['invitedIds'], hasLength(10));
    expect((await fs.collection('groupRides/$id/members').get()).docs,
        hasLength(11));

    await accept(id, 'f0');
    await repo.joinByCode(
      code: (await ride(id))['joinCode'] as String,
      userId: 'stranger',
      userName: 'S',
      userPhotoUrl: '',
    );
    expect((await ride(id))['memberIds'], ['c', 'f0', 'stranger']);
  });

  test('tapping an invite a second time writes nothing', () async {
    final id = await create();
    await repo.inviteUsers(
        groupRideId: id,
        invitees: const [GroupRideInvitee(userId: 'f', userName: 'F')]);
    await accept(id, 'f');
    await fs.doc('groupRides/$id/members/f').update({'userName': 'kept'});

    await accept(id, 'f');

    final row = await fs.doc('groupRides/$id/members/f').get();
    expect(row.data()!['userName'], 'kept');
  });

  test('the code of a finished ride says it has ended', () async {
    await fs.doc('groupRideJoinCodes/ABC234').set({'groupRideId': 'g'});

    expect(
      () => _EndedRideRepo(fs).findRideByJoinCode('ABC234'),
      throwsA(isA<GroupRideJoinException>()
          .having((e) => e.kind, 'kind', GroupRideJoinFailure.alreadyEnded)),
    );
  });

  test('a removed rider accepting the old invite is told so, not "ended"',
      () async {
    final id = await create();
    await repo.inviteUsers(
        groupRideId: id,
        invitees: const [GroupRideInvitee(userId: 'f', userName: 'F')]);
    await accept(id, 'f');
    await repo.removeMember(groupRideId: id, userId: 'f');

    await expectLater(
      accept(id, 'f'),
      throwsA(isA<GroupRideJoinException>()
          .having((e) => e.kind, 'kind', GroupRideJoinFailure.removed)),
    );
    expect((await ride(id))['memberIds'], ['c']);
  });
}
