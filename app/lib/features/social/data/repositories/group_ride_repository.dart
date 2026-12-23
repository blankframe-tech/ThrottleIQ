import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:latlong2/latlong.dart';

import '../../domain/entities/group_ride_entity.dart';
import '../../domain/utilities/group_ride_join_code.dart';
import '../../domain/utilities/group_ride_liveness.dart';
import '../../domain/utilities/group_ride_members.dart';
import '../models/group_ride_model.dart';
import 'package:throttleiq/core/cloud/write_ack.dart';
import 'package:throttleiq/core/utils/error_reporter.dart';

/// Thrown by [GroupRideRepository.joinByCode] with a message fit to show the
/// rider verbatim — "wrong/expired code" and "ride is full" are both real,
/// distinct outcomes a rider should be told apart from a generic failure.
/// Why a join attempt was refused.
///
/// The UI localizes from this rather than from [GroupRideJoinException.message]
/// — a repository has no `BuildContext` and can't produce Bangla. Same shape
/// as `recordingErrorText` in `ride/presentation/widgets/recording_gate.dart`:
/// the English text stays as a diagnostic, the enum is what the screen reads.
enum GroupRideJoinFailure { badCode, alreadyEnded, full, removed }

class GroupRideJoinException implements Exception {
  final GroupRideJoinFailure kind;

  /// English, for logs and `toString()`. Never shown to a rider — see [kind].
  final String message;

  const GroupRideJoinException(this.kind, this.message);

  @override
  String toString() => message;
}

/// What [GroupRideRepository.joinByCode] hands back on success.
///
/// Carries [creatorId] alongside the [groupRideId] the caller already needed
/// to navigate, so the join sheet can fire
/// `NotificationRepository.notifyGroupRideJoined` at the ride's creator
/// without a second read — [joinByCode] already has the ride entity in hand
/// at the point it succeeds.
class GroupRideJoinResult {
  final String groupRideId;
  final String creatorId;

  const GroupRideJoinResult({
    required this.groupRideId,
    required this.creatorId,
  });
}

/// One rider picked in the "Ride with friends" friend picker, carried into
/// [GroupRideRepository.createGroupRide] so their name/avatar are written to
/// their member document as a *pending* entry straight away. Without this the
/// map's member list could only say "someone hasn't joined yet" — the name
/// wouldn't exist anywhere until they accepted.
class GroupRideInvitee {
  final String userId;
  final String userName;
  final String userPhotoUrl;

  const GroupRideInvitee({
    required this.userId,
    required this.userName,
    this.userPhotoUrl = '',
  });
}

class GroupRideRepository {
  static final GroupRideRepository _instance = GroupRideRepository._internal();

  factory GroupRideRepository() => _instance;

  GroupRideRepository._internal() : _firestore = FirebaseFirestore.instance;

  @visibleForTesting
  GroupRideRepository.withFirestore(this._firestore);

  final FirebaseFirestore _firestore;

  DocumentReference<Map<String, dynamic>> _rideRef(String groupRideId) =>
      _firestore.collection('groupRides').doc(groupRideId);

  /// One document per rider at `groupRides/{id}/members/{uid}`.
  ///
  /// The roster used to be an array of maps on the parent document. Rules
  /// cannot project a field out of an array of maps, so the rule permitting an
  /// invitee to accept could only bound the array's length — the accepting
  /// rider could rewrite everybody else's name in the same write. As
  /// documents, the rule is exactly expressible: the `{uid}` wildcard is
  /// pinned to `request.auth.uid`, the same shape `memberLocations/{uid}`
  /// already uses.
  CollectionReference<Map<String, dynamic>> _membersRef(String groupRideId) =>
      _rideRef(groupRideId).collection('members');

  /// A listener sees this device's own heartbeat before the server does, with
  /// the server timestamp still null. That means "just now"; read as "never",
  /// the creator's device ends every ride older than the liveness cutoff.
  GroupRideEntity _rideFrom(Map<String, dynamic> data, String id) =>
      GroupRideModel.fromFirestore({
        ...data,
        if (data.containsKey('lastActiveAt') && data['lastActiveAt'] == null)
          'lastActiveAt': DateTime.now(),
      }, id)
          .toEntity();

  /// Creates a new group ride with only its creator on it.
  ///
  /// Friends are added by [inviteUsers] afterwards: the rules look up two block
  /// documents per invitee and allow 20 lookups per batch, so ride and invites
  /// in one batch was refused at 10 friends.
  Future<String> createGroupRide({
    required String creatorId,
    required String creatorName,
    String creatorPhotoUrl = '',
    required String name,
    String? description,
    required DateTime startTime,
    String? routeId,
    List<LatLng>? routePolyline,
    String status = 'planned',
    int maxParticipants = 20,
  }) async {
    final groupRideRef = _firestore.collection('groupRides').doc();
    final now = DateTime.now();
    final joinCode = generateGroupRideJoinCode();

    final groupRide = GroupRideModel(
      id: groupRideRef.id,
      creatorId: creatorId,
      creatorName: creatorName,
      name: name,
      description: description,
      startTime: startTime,
      routeId: routeId,
      routePolyline: routePolyline,
      status: status,
      memberIds: [creatorId],
      createdAt: now,
      maxParticipants: maxParticipants,
      joinCode: joinCode,
    );

    // One batch: a ride must never exist without its creator on the roster,
    // and a roster must never exist without its ride.
    final batch = _firestore.batch();
    batch.set(groupRideRef, groupRide.toFirestore());
    batch.set(
      groupRideRef.collection('members').doc(creatorId),
      GroupRideMemberModel(
        userId: creatorId,
        userName: creatorName,
        userPhotoUrl: creatorPhotoUrl,
        joinedAt: now,
        status: 'joined',
      ).toDocument(),
    );
    // The code→id lookup lives in its own top-level collection, keyed by the
    // code itself, so `joinByCode` can resolve it with a single `get` on a
    // document id the rider already typed in — see firestore.rules'
    // `groupRideJoinCodes` block for why that's safe without a `list` rule.
    batch.set(_firestore.collection('groupRideJoinCodes').doc(joinCode), {
      'groupRideId': groupRideRef.id,
      'createdAt': FieldValue.serverTimestamp(),
    });
    await ackOrQueued(batch.commit());

    return groupRideRef.id;
  }

  /// Live view of one group ride's roster.
  ///
  /// Separate from [watchGroupRide] because it's a separate document set —
  /// callers that need both combine them with `mergeGroupRideMembers`, which
  /// also folds in the inline roster of rides created before this collection
  /// existed.
  Stream<List<GroupRideMember>> watchGroupRideMembers(String groupRideId) {
    return _membersRef(groupRideId).snapshots().map(
          (snapshot) => snapshot.docs
              .map((doc) =>
                  GroupRideMemberModel.fromDocument(doc.data(), doc.id)
                      .toEntity())
              .toList(),
        );
  }

  /// One-shot read of the members subcollection.
  Future<List<GroupRideMember>> getGroupRideMembers(String groupRideId) async {
    final snapshot = await _membersRef(groupRideId).get();
    return snapshot.docs
        .map((doc) =>
            GroupRideMemberModel.fromDocument(doc.data(), doc.id).toEntity())
        .toList();
  }

  /// Live view of one group ride — members joining, statuses flipping.
  ///
  /// Emits `null` if the ride is deleted while someone still has the map
  /// open, rather than erroring the stream.
  Stream<GroupRideEntity?> watchGroupRide(String groupRideId) {
    return _firestore
        .collection('groupRides')
        .doc(groupRideId)
        .snapshots()
        .map((doc) {
      final data = doc.data();
      if (!doc.exists || data == null) return null;
      return _rideFrom(data, doc.id);
    });
  }

  /// Live view of every **active** group ride the signed-in rider currently
  /// belongs to — what powers the Social feed's "Riding Now" strip.
  ///
  /// `memberIds` array-contains [uid] is the same field `firestore.rules`
  /// already checks per-document for `get`/roster access; the `list` rule for
  /// this collection was extended to allow exactly this shape (array-contains
  /// on the caller's own uid, `status == 'active'`), never an unfiltered
  /// query — see the rules comment on `groupRides`' `allow list`.
  Stream<List<GroupRideEntity>> watchActiveGroupRidesForUser(String uid) {
    return _firestore
        .collection('groupRides')
        .where('memberIds', arrayContains: uid)
        .where('status', isEqualTo: 'active')
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => _rideFrom(doc.data(), doc.id)).toList());
  }

  /// Gets a group ride by ID, roster included.
  Future<GroupRideEntity?> getGroupRide(String groupRideId) async {
    final doc = await _rideRef(groupRideId).get();
    if (!doc.exists) return null;

    final ride = GroupRideModel.fromFirestore(doc.data()!, doc.id).toEntity();
    return ride.copyWith(
      members: mergeGroupRideMembers(
        legacy: ride.members,
        fromSubcollection: await getGroupRideMembers(groupRideId),
      ),
    );
  }

  /// Ride-doc-only read, deliberately not [getGroupRide]: that method also
  /// reads the `members` subcollection, which stays invite/member-only in
  /// firestore.rules. A rider previewing a ride before joining by code only
  /// has `get` access to the ride document itself (rules' `allow get`
  /// carve-out for `status == 'active'`), so this is the one call the
  /// "confirm join" screen can actually make.
  Future<GroupRideEntity?> getGroupRidePreview(String groupRideId) async {
    final doc = await _rideRef(groupRideId).get();
    if (!doc.exists) return null;
    return GroupRideModel.fromFirestore(doc.data()!, doc.id).toEntity();
  }

  /// Resolves a rider-typed join code to the ride it points at, or `null` if
  /// the code is unknown. Two reads: the code lookup, then the ride preview —
  /// both cheap `get`s on a specific document id, never a `list` query.
  Future<GroupRideEntity?> findRideByJoinCode(String code) async {
    final normalized = normalizeGroupRideJoinCode(code);
    final lookup =
        await _firestore.collection('groupRideJoinCodes').doc(normalized).get();
    final groupRideId = lookup.data()?['groupRideId'] as String?;
    if (groupRideId == null) return null;
    try {
      return await getGroupRidePreview(groupRideId);
    } on FirebaseException catch (e) {
      // Only an active ride is readable by a non-member (firestore.rules), so
      // a refusal here means the code's ride is over.
      if (e.code != 'permission-denied') rethrow;
      throw const GroupRideJoinException(
          GroupRideJoinFailure.alreadyEnded, 'This ride has already ended.');
    }
  }

  /// Joins an active ride by its shareable code (see
  /// `group_ride_join_code.dart`) — the door in for a rider nobody has
  /// invited, e.g. someone met at a fuel stop mid-ride.
  ///
  /// Throws [GroupRideJoinException] with a rider-facing message on every
  /// refusal (unknown code, ride not active, ride full, already joined)
  /// rather than a generic failure, since these are all real, distinguishable
  /// outcomes worth telling apart on the confirm screen.
  Future<GroupRideJoinResult> joinByCode({
    required String code,
    required String userId,
    required String userName,
    required String userPhotoUrl,
  }) async {
    final ride = await findRideByJoinCode(code);
    if (ride == null) {
      throw const GroupRideJoinException(
          GroupRideJoinFailure.badCode, "That code doesn't match a ride.");
    }
    // Liveness, not just `status`: a ride nobody closed out (creator's app
    // killed mid-ride) is still `active` on the server but long over.
    if (!isGroupRideLive(ride, now: DateTime.now())) {
      throw const GroupRideJoinException(
          GroupRideJoinFailure.alreadyEnded, 'This ride has already ended.');
    }
    if (ride.memberIds.contains(userId)) {
      return GroupRideJoinResult(
          groupRideId: ride.id, creatorId: ride.creatorId);
    }
    if (ride.memberIds.length >= ride.maxParticipants) {
      throw const GroupRideJoinException(
          GroupRideJoinFailure.full, 'This ride is full.');
    }

    final rideRef = _rideRef(ride.id);
    final memberRef = _membersRef(ride.id).doc(userId);

    await _firestore.runTransaction((txn) async {
      final rideSnap = await txn.get(rideRef);
      final data = rideSnap.data();
      if (!rideSnap.exists || data == null || data['status'] != 'active') {
        throw const GroupRideJoinException(
            GroupRideJoinFailure.alreadyEnded, 'This ride has already ended.');
      }
      final memberIds = (data['memberIds'] as List<dynamic>?) ?? const [];
      if (memberIds.contains(userId)) return;
      // Kicked by the creator (removeMember): the rules would refuse the
      // write anyway (§90.D4); saying so beats a bare permission error.
      final bannedIds = (data['bannedIds'] as List<dynamic>?) ?? const [];
      if (bannedIds.contains(userId)) {
        throw const GroupRideJoinException(GroupRideJoinFailure.removed,
            'The ride creator removed you from this ride.');
      }
      final cap = (data['maxParticipants'] as num?)?.toInt() ?? 20;
      if (memberIds.length >= cap) {
        throw const GroupRideJoinException(
            GroupRideJoinFailure.full, 'This ride is full.');
      }

      txn.update(rideRef, {
        'memberIds': FieldValue.arrayUnion([userId]),
      });
      txn.set(
        memberRef,
        GroupRideMemberModel(
          userId: userId,
          userName: userName,
          userPhotoUrl: userPhotoUrl,
          joinedAt: DateTime.now(),
          status: 'joined',
        ).toDocument(),
      );
    });

    return GroupRideJoinResult(groupRideId: ride.id, creatorId: ride.creatorId);
  }

  /// Gets upcoming group rides.
  Future<List<GroupRideEntity>> getUpcomingGroupRides({
    int limit = 20,
  }) async {
    final now = DateTime.now();
    final querySnapshot = await _firestore
        .collection('groupRides')
        .where('status', isEqualTo: 'planned')
        .where('startTime', isGreaterThan: now)
        .orderBy('startTime', descending: false)
        .limit(limit)
        .get();

    return querySnapshot.docs
        .map((doc) =>
            GroupRideModel.fromFirestore(doc.data(), doc.id).toEntity())
        .toList();
  }

  /// Gets group rides created by a specific user.
  Future<List<GroupRideEntity>> getUserGroupRides(String userId) async {
    final querySnapshot = await _firestore
        .collection('groupRides')
        .where('creatorId', isEqualTo: userId)
        .orderBy('startTime', descending: true)
        .get();

    return querySnapshot.docs
        .map((doc) =>
            GroupRideModel.fromFirestore(doc.data(), doc.id).toEntity())
        .toList();
  }

  /// Invites riders to a group ride.
  ///
  /// Writes three things per invitee, in batches of 8: the invitation marker at
  /// `invitations/{uid}` (the to-do the notification acts on), a `pending`
  /// member document so the roster can name them before they accept, and their
  /// uid on the parent's `invitedIds` — which is what firestore.rules read to
  /// let them see the ride at all.
  ///
  /// Takes [GroupRideInvitee]s rather than bare uids because the roster entry
  /// needs a name; a uid alone would put "Rider" on the map. Only the ride's
  /// creator may call this — the rules refuse anyone else on all three writes.
  ///
  /// The member documents are written with `merge` so re-inviting somebody
  /// tops up their name rather than resetting fields it doesn't know about.
  ///
  /// A rider the rules refuse (a block either way) is left out; the rest of
  /// the group is still invited.
  Future<void> inviteUsers({
    required String groupRideId,
    required List<GroupRideInvitee> invitees,
  }) async {
    // 1 ride lookup + 2 block lookups per rider, against a limit of 20.
    const perBatch = 8;
    for (var i = 0; i < invitees.length; i += perBatch) {
      final chunk = invitees.skip(i).take(perBatch).toList();
      try {
        await _inviteBatch(groupRideId, chunk);
      } on FirebaseException catch (e) {
        if (e.code != 'permission-denied') rethrow;
        for (final invitee in chunk) {
          try {
            await _inviteBatch(groupRideId, [invitee]);
          } on FirebaseException catch (e, st) {
            if (e.code != 'permission-denied') rethrow;
            reportSilently(e, st, where: 'groupRide.inviteRefused');
          }
        }
      }
    }
  }

  Future<void> _inviteBatch(
    String groupRideId,
    List<GroupRideInvitee> invitees,
  ) async {
    final rideRef = _rideRef(groupRideId);
    final batch = _firestore.batch();

    for (final invitee in invitees) {
      batch.set(rideRef.collection('invitations').doc(invitee.userId), {
        'userId': invitee.userId,
        'status': 'pending',
        'invitedAt': FieldValue.serverTimestamp(),
      });
      batch.set(
        _membersRef(groupRideId).doc(invitee.userId),
        {
          'userId': invitee.userId,
          'userName': invitee.userName,
          'userPhotoUrl': invitee.userPhotoUrl,
          'joinedAt': DateTime.now(),
          'status': 'pending',
        },
        SetOptions(merge: true),
      );
    }

    batch.update(rideRef, {
      'invitedIds': FieldValue.arrayUnion([for (final i in invitees) i.userId]),
    });

    await ackOrQueued(batch.commit());
  }

  /// Accepts a group ride invitation: flips the rider's own member document to
  /// `joined`, adds them to `memberIds` (which is what the firestore rules
  /// gate location writes on) and clears them from `invitedIds`.
  ///
  /// The rider writes only `members/{their own uid}` and the two flat uid
  /// arrays — never anybody else's roster entry. That is the whole point of
  /// members being documents: while the roster was an array of maps on the
  /// parent, a rule could bound its *size* but not its contents, so accepting
  /// an invitation was enough to rewrite every other rider's display name.
  ///
  /// Still a transaction, and it still never puts
  /// `FieldValue.serverTimestamp()` into the payload — the earlier version put
  /// one inside an `arrayUnion`, which Firestore rejects outright, so it threw
  /// before writing anything.
  ///
  /// Idempotent: accepting twice (double-tapping the notification) leaves the
  /// original `joinedAt` alone, so the second tap changes nothing.
  Future<void> acceptInvitation({
    required String groupRideId,
    required String userId,
    required String userName,
    required String userPhotoUrl,
  }) async {
    final rideRef = _rideRef(groupRideId);
    final memberRef = _membersRef(groupRideId).doc(userId);

    await _firestore.runTransaction((txn) async {
      // Every read has to precede every write in a Firestore transaction.
      final DocumentSnapshot<Map<String, dynamic>> rideSnap;
      try {
        rideSnap = await txn.get(rideRef);
      } on FirebaseException catch (e) {
        // An invitee can read any ride that isn't over (firestore.rules).
        if (e.code != 'permission-denied') rethrow;
        throw const GroupRideJoinException(
            GroupRideJoinFailure.alreadyEnded, 'This ride has already ended.');
      }
      if (!rideSnap.exists) return;
      // Already on the ride (the notification tapped again): no update clause
      // in the rules lets an uninvited member re-write the arrays.
      final joined = rideSnap.data()?['memberIds'];
      if (joined is List && joined.contains(userId)) return;
      final banned = rideSnap.data()?['bannedIds'];
      if (banned is List && banned.contains(userId)) {
        throw const GroupRideJoinException(GroupRideJoinFailure.removed,
            'The ride creator removed you from this ride.');
      }
      final existing = (await txn.get(memberRef)).data();

      final entry = GroupRideMemberModel(
        userId: userId,
        userName: userName,
        userPhotoUrl: userPhotoUrl,
        // A plain DateTime, not serverTimestamp() — see doc comment.
        joinedAt: DateTime.now(),
        status: 'joined',
        currentLat: (existing?['currentLat'] as num?)?.toDouble(),
        currentLng: (existing?['currentLng'] as num?)?.toDouble(),
      ).toDocument();

      // Keep the moment they *first* joined rather than the moment of the
      // repeat tap.
      if (existing?['status'] == 'joined' && existing?['joinedAt'] != null) {
        entry['joinedAt'] = existing!['joinedAt'];
      }
      entry['lastLocationUpdate'] = existing?['lastLocationUpdate'];

      txn.set(memberRef, entry);
      txn.update(rideRef, {
        'memberIds': FieldValue.arrayUnion([userId]),
        'invitedIds': FieldValue.arrayRemove([userId]),
      });
    });

    // Best-effort: the invite doc is only a to-do marker, and losing the race
    // to delete it must not make a successful join look like a failure.
    try {
      await ackOrQueued(rideRef.collection('invitations').doc(userId).delete());
    } catch (_) {/* already gone, or rules raced us */}
  }

  /// Declines a group ride invitation — marks the rider's own member document
  /// `declined` and drops them from `invitedIds` so they lose read access.
  ///
  /// Merged rather than overwritten: the name and avatar on that document were
  /// written by the ride's creator at invite time and this caller doesn't have
  /// them, so a full set would blank out the roster entry it is only meant to
  /// restatus.
  Future<void> declineInvitation({
    required String groupRideId,
    required String userId,
  }) async {
    final rideRef = _rideRef(groupRideId);
    final memberRef = _membersRef(groupRideId).doc(userId);

    await _firestore.runTransaction((txn) async {
      final snap = await txn.get(rideRef);
      if (!snap.exists) return;

      txn.set(
        memberRef,
        {'userId': userId, 'status': 'declined'},
        SetOptions(merge: true),
      );
      txn.update(rideRef, {
        'invitedIds': FieldValue.arrayRemove([userId]),
      });
    });

    try {
      await ackOrQueued(rideRef.collection('invitations').doc(userId).delete());
    } catch (_) {/* already gone */}
  }

  /// Every rider's live position in one document, keyed by uid:
  /// `{<uid>: {lat, lng, timestamp}}` (issues §104.2). Members poll it with
  /// one `get()` per tick instead of listening to `memberLocations`, where
  /// every rider's write was billed to every member's listener (N² reads
  /// per tick).
  DocumentReference<Map<String, dynamic>> _positionsRef(String groupRideId) =>
      _rideRef(groupRideId).collection('positions').doc('all');

  /// Updates a member's live location. With [shared] it also goes into the
  /// shared positions doc, in the same batch.
  Future<void> updateMemberLocation({
    required String groupRideId,
    required String userId,
    required double lat,
    required double lng,
    bool shared = false,
  }) async {
    final position = {
      'lat': lat,
      'lng': lng,
      'timestamp': FieldValue.serverTimestamp(),
    };
    final legacy =
        _rideRef(groupRideId).collection('memberLocations').doc(userId);
    if (!shared) {
      await ackOrQueued(legacy.set({'userId': userId, ...position}));
      return;
    }
    // shortcut: build 29 maps only listen to memberLocations, so it is still
    // written; drop it once config/app.minBuild passes this release.
    await ackOrQueued((_firestore.batch()
          ..set(legacy, {'userId': userId, ...position})
          ..set(_positionsRef(groupRideId), {userId: position},
              SetOptions(merge: true)))
        .commit());
  }

  /// One poll of the live positions: the shared doc, plus the
  /// `memberLocations` docs of [memberIds] missing from it (riders on builds
  /// that only write there, or who haven't published yet). Throws
  /// `permission-denied` while the deployed rules don't know the shared doc.
  Future<Map<String, Map<String, dynamic>>> fetchLivePositions(
    String groupRideId,
    Iterable<String> memberIds,
  ) async {
    final snap = await _positionsRef(groupRideId).get();
    final shared = <String, Map<String, dynamic>>{
      for (final e in (snap.data() ?? const <String, dynamic>{}).entries)
        if (e.value is Map) e.key: Map<String, dynamic>.from(e.value as Map),
    };
    final missing = memberIds.toSet().difference(shared.keys.toSet()).toList();
    if (missing.isEmpty) return shared;
    // whereIn takes at most 30 values; a ride holds at most 20 riders.
    final legacy = await _rideRef(groupRideId)
        .collection('memberLocations')
        .where(FieldPath.documentId, whereIn: missing.take(30).toList())
        .get();
    return {..._locationsFrom(legacy.docs), ...shared};
  }

  /// Gets live member locations.
  Future<Map<String, Map<String, dynamic>>> getMemberLocations(
    String groupRideId,
  ) async {
    final querySnapshot = await _firestore
        .collection('groupRides')
        .doc(groupRideId)
        .collection('memberLocations')
        .get();

    return _locationsFrom(querySnapshot.docs);
  }

  /// Shared by [getMemberLocations] and [streamMemberLocations].
  ///
  /// Keys off the *document id* rather than the `userId` field: the two are
  /// always the same (locations are written at `memberLocations/{uid}`, which
  /// is also what the security rules pin writes to), and the field can be
  /// missing on a partially-written document — which used to key the map to
  /// `null` and blow up the whole snapshot.
  Map<String, Map<String, dynamic>> _locationsFrom(
    List<QueryDocumentSnapshot<Map<String, dynamic>>> docs,
  ) {
    final locations = <String, Map<String, dynamic>>{};
    for (final doc in docs) {
      final data = doc.data();
      if (data['lat'] == null || data['lng'] == null) continue;
      locations[doc.id] = {
        'lat': data['lat'],
        'lng': data['lng'],
        'timestamp': data['timestamp'],
      };
    }
    return locations;
  }

  /// Streams live member locations.
  Stream<Map<String, Map<String, dynamic>>> streamMemberLocations(
    String groupRideId,
  ) {
    return _firestore
        .collection('groupRides')
        .doc(groupRideId)
        .collection('memberLocations')
        .snapshots()
        .map((snapshot) => _locationsFrom(snapshot.docs));
  }

  /// Sends one push-to-talk clip to `groupRides/{id}/voiceNotes/{noteId}`.
  ///
  /// Create-only — firestore.rules refuses update/delete on this
  /// collection entirely, so a sent clip can never be edited or retracted.
  /// Only a joined member (not merely an invitee) may call this; the rules
  /// enforce that independently of this method.
  Future<void> sendVoiceNote({
    required String groupRideId,
    required String senderId,
    required String senderName,
    required String senderPhotoUrl,
    required String audioUrl,
    required int durationMs,
  }) async {
    final model = VoiceNoteModel(
      id: '',
      senderId: senderId,
      senderName: senderName,
      senderPhotoUrl: senderPhotoUrl,
      audioUrl: audioUrl,
      durationMs: durationMs,
    );
    await ackOrQueued(_rideRef(groupRideId).collection('voiceNotes').add({
      ...model.toDocument(),
      'createdAt': FieldValue.serverTimestamp(),
    }));
  }

  /// Live view of a group ride's most recent [limit] voice notes, oldest
  /// first.
  ///
  /// Bounded (issues §90.A8): the only consumer, the group map, plays just
  /// the notes sent after it opened and marks everything older as seen, so
  /// re-reading a long ride's whole voice history on every (re)open bought
  /// nothing.
  Stream<List<VoiceNoteEntity>> watchVoiceNotes(
    String groupRideId, {
    int limit = 20,
  }) {
    return _rideRef(groupRideId)
        .collection('voiceNotes')
        .orderBy('createdAt', descending: true)
        .limit(limit)
        .snapshots()
        .map((snapshot) => snapshot.docs.reversed
            .map((doc) =>
                VoiceNoteModel.fromDocument(doc.data(), doc.id).toEntity())
            .toList());
  }

  /// One-shot read of the rides [watchActiveGroupRidesForUser] streams —
  /// same query shape, so the same `list` rule and index serve it.
  Future<List<GroupRideEntity>> getActiveGroupRidesForUser(String uid) async {
    final snapshot = await _firestore
        .collection('groupRides')
        .where('memberIds', arrayContains: uid)
        .where('status', isEqualTo: 'active')
        .get();
    return snapshot.docs.map((doc) => _rideFrom(doc.data(), doc.id)).toList();
  }

  /// Marks the ride as still under way (`lastActiveAt` → now).
  ///
  /// Creator-only: firestore.rules' update clause 1 lets the creator write
  /// any field but `creatorId`; every other clause is pinned to the uid
  /// arrays, so a member's heartbeat would be refused. The creator is the
  /// right source anyway — the ride ends when they leave.
  Future<void> heartbeat(String groupRideId) async {
    await ackOrQueued(_rideRef(groupRideId)
        .update({'lastActiveAt': FieldValue.serverTimestamp()}));
  }

  /// Heartbeats every active ride [uid] created. Called periodically while
  /// the creator is recording, so a ride stays "live" even while the creator
  /// sits on the ride cockpit rather than the group map.
  Future<void> heartbeatCreatedRides(String uid) async {
    final rides = await getActiveGroupRidesForUser(uid);
    await Future.wait([
      for (final ride in rides)
        if (ride.creatorId == uid) heartbeat(ride.id),
    ]);
  }

  /// Closes out every active group ride [uid] is on, because [uid] just
  /// finished (or discarded) their recording.
  ///
  /// Nothing used to do this. Ending a ride from the cockpit only stopped the
  /// local recorder; the only code that ever set `status: completed` was the
  /// group map's Leave button. So every normally-finished group ride stayed
  /// `active` forever and kept matching the Social feed's "Riding Now" query.
  ///
  /// The creator's rides are ended outright (they're the ride's anchor —
  /// same as [leaveGroupRide] does for them); on anyone else's ride [uid]
  /// simply leaves, so the rest of the group keeps riding. Best-effort per
  /// ride: one refused write must not stop the rest.
  Future<void> finishGroupRidesForUser(String uid) async {
    final rides = await getActiveGroupRidesForUser(uid);
    await Future.wait([
      for (final ride in rides)
        (ride.creatorId == uid
                ? endGroupRide(ride.id)
                : leaveGroupRide(groupRideId: ride.id, userId: uid))
            .catchError((Object _) {}),
    ]);
  }

  /// Starts a group ride (changes status to active).
  Future<void> startGroupRide(String groupRideId) async {
    await _firestore
        .collection('groupRides')
        .doc(groupRideId)
        .update({'status': 'active'});
  }

  /// Ends a group ride (changes status to completed) and erases every
  /// member's last position, so a finished ride keeps nobody's location.
  Future<void> endGroupRide(String groupRideId) async {
    await _firestore
        .collection('groupRides')
        .doc(groupRideId)
        .update(_endedFields());
    await _erasePositions(groupRideId);
  }

  /// Deletes the shared positions doc and every `memberLocations` doc. The
  /// creator may delete both (firestore.rules). Best-effort: the ride has
  /// already ended, and rules deployed before this build refuse the
  /// `memberLocations` deletes.
  Future<void> _erasePositions(String groupRideId) async {
    final rideRef = _rideRef(groupRideId);
    try {
      final legacy = await rideRef.collection('memberLocations').get();
      await Future.wait([
        ackOrQueued(_positionsRef(groupRideId).delete()),
        for (final doc in legacy.docs) ackOrQueued(doc.reference.delete()),
      ]);
    } catch (e, st) {
      // Offline or refused: the ride is ended either way.
      reportSilently(e, st, where: 'groupRide.erasePositions');
    }
  }

  /// What ending a ride writes. `endedAt` is informational (nothing reads it
  /// yet); `status` is what takes the ride out of every "active" query.
  Map<String, dynamic> _endedFields() => {
        'status': 'completed',
        'endedAt': FieldValue.serverTimestamp(),
      };

  /// A rider removing *themselves* from a ride they joined ("Leave").
  ///
  /// Distinct from [removeMember] (a creator kicking someone) because the
  /// firestore rules treat the two very differently: self-removal is allowed
  /// for any joined member, kicking is creator-only. Also drops their live
  /// location (their `memberLocations` doc and their key in the shared
  /// positions doc), so nobody keeps their last position.
  ///
  /// The creator leaving would orphan the ride, so for them this ends it
  /// instead (status → completed) and erases every position, as
  /// [endGroupRide] does.
  Future<void> leaveGroupRide({
    required String groupRideId,
    required String userId,
  }) async {
    final rideRef = _rideRef(groupRideId);

    // A batch, not a transaction: it queues with no signal, where a
    // transaction fails and the rider stayed on the ride.
    final data = (await rideRef.get()).data();
    if (data == null) return;
    final ended = data['creatorId'] == userId;

    final batch = _firestore.batch();
    if (ended) {
      batch.update(rideRef, _endedFields());
    } else {
      // Their own member and location documents and their own uid. The
      // location delete is in the same batch because rules check it against
      // the ride as it was, while the rider is still a member — afterwards
      // rules older than this build refuse it.
      batch.delete(_membersRef(groupRideId).doc(userId));
      batch.delete(rideRef.collection('memberLocations').doc(userId));
      batch.update(rideRef, {
        'memberIds': FieldValue.arrayRemove([userId]),
      });
    }
    await ackOrQueued(batch.commit());

    if (ended) return _erasePositions(groupRideId);
    // Not in the batch: rules older than this build refuse removing a
    // key from the shared doc, and that must not block leaving.
    try {
      await ackOrQueued(
          _positionsRef(groupRideId).update({userId: FieldValue.delete()}));
    } catch (_) {/* never published here, or older rules */}
  }

  /// The creator removing somebody else from a ride ("kick"). See
  /// [leaveGroupRide] for the self-removal path, which the rules treat
  /// differently.
  ///
  /// Also strips the rider from the parent's legacy inline `members` array if
  /// this ride has one: the creator is the only caller who is allowed to
  /// rewrite that array, so a ride created before the roster moved to its own
  /// subcollection can still be tidied up here.
  Future<void> removeMember({
    required String groupRideId,
    required String userId,
  }) async {
    final rideRef = _rideRef(groupRideId);

    await _firestore.runTransaction((txn) async {
      final snap = await txn.get(rideRef);
      if (!snap.exists) return;

      final legacy = (snap.data()?['members'] as List<dynamic>?)
          ?.map((m) => Map<String, dynamic>.from(m as Map))
          .where((m) => m['userId'] != userId)
          .toList();

      txn.delete(_membersRef(groupRideId).doc(userId));
      txn.update(rideRef, {
        // memberIds/invitedIds must never drift from the roster —
        // firestore.rules read them, not the member documents, to decide who
        // may write locations.
        'memberIds': FieldValue.arrayRemove([userId]),
        'invitedIds': FieldValue.arrayRemove([userId]),
        // A kick is final for this ride: firestore.rules refuses a
        // join-by-code from anyone listed here (issues §90.D4). Without it
        // the kicked rider could simply re-enter the code.
        'bannedIds': FieldValue.arrayUnion([userId]),
        if (legacy != null) 'members': legacy,
      });
    });

    // Their last position goes too, so the group stops seeing it.
    try {
      await Future.wait([
        ackOrQueued(rideRef.collection('memberLocations').doc(userId).delete()),
        ackOrQueued(
            _positionsRef(groupRideId).update({userId: FieldValue.delete()})),
      ]);
    } catch (_) {/* nothing published yet, or older rules */}
  }

  /// Deletes a group ride and everything hanging off it.
  Future<void> deleteGroupRide(String groupRideId) async {
    final docRef = _rideRef(groupRideId);

    // Fetch every subcollection concurrently, then fire every delete at
    // once — sequential await-per-doc used to stall proportionally to
    // member/invite/voice-note count.
    const subcollections = [
      'memberLocations',
      'positions',
      'invitations',
      'members',
      'voiceNotes',
    ];
    final snapshots = await Future.wait(
      subcollections.map((name) => docRef.collection(name).get()),
    );
    await Future.wait([
      for (final snapshot in snapshots)
        for (final doc in snapshot.docs) doc.reference.delete(),
    ]);

    // Delete the group ride
    await docRef.delete();
  }
}
