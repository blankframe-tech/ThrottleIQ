import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:latlong2/latlong.dart';

import '../../../../core/services/cloudinary_upload_service.dart';
import '../../domain/entities/ride_comment_entity.dart';
import '../../domain/entities/shared_ride_entity.dart';
import '../../domain/utilities/privacy_zone_clipper.dart';
import '../models/ride_share_model.dart';
import 'follow_repository.dart';
import 'ride_link_repository.dart';
import '../../domain/utilities/privacy_zone_salt.dart';
import 'package:throttleiq/core/cloud/parse_docs.dart';
import 'package:throttleiq/core/cloud/vote_batch.dart';
import 'package:throttleiq/core/utils/error_reporter.dart';
import 'package:throttleiq/core/utils/num_cast.dart';
import 'package:throttleiq/core/cloud/write_ack.dart';

/// Comments fetched per page by [RideShareRepository.getComments].
const int kRideCommentsPageSize = 30;

class RideShareRepository {
  static RideShareRepository _instance = RideShareRepository._internal();

  @visibleForTesting
  static set instanceForTest(RideShareRepository fake) => _instance = fake;

  factory RideShareRepository() => _instance;

  RideShareRepository._internal() : _firestore = FirebaseFirestore.instance;

  @visibleForTesting
  RideShareRepository.withFirestore(this._firestore);

  final FirebaseFirestore _firestore;
  // Late so a test repo on a fake Firestore never builds them (they reach
  // for FirebaseFirestore.instance).
  late final CloudinaryUploadService _uploadService = CloudinaryUploadService();
  late final FollowRepository _followRepository = FollowRepository();
  late final PrivacyZoneSalt _privacySalt =
      PrivacyZoneSalt(firestore: _firestore);

  /// Uploads a rider-taken ride/bike photo (via Cloudinary — see
  /// [CloudinaryUploadService]) and returns its public URL.
  ///
  /// One call per photo: a ride can carry up to [kMaxRidePhotos], and the
  /// composer uploads them through this same path so multi-photo shares use
  /// no new storage path or credentials.
  Future<String> uploadRidePhoto(String uid, String rideId, File file) {
    return _uploadService.upload(file, folder: 'rideShares/$uid');
  }

  /// Shares a ride and applies privacy zones.
  ///
  /// [audience] is `public` / `followers` / `mutual`. Firestore rules can't
  /// run a per-doc follow-graph lookup for a list query, so for the latter
  /// two we materialize the visible uid set into `allowedUserIds` right now
  /// (a snapshot at share time — new followers don't retroactively gain
  /// access, which is the accepted trade-off documented in HANDOFF_V2.md §3).
  Future<String> shareRide({
    required String rideId,
    required String userId,
    required String userName,
    required String userPhotoUrl,
    required String bikeId,
    required String bikeName,
    required String bikeType,
    required DateTime rideDate,
    required double distanceKm,
    required int durationSeconds,
    int? movingSeconds,
    required double maxSpeedKmh,
    required List<LatLng> polyline,
    required String? mapSnapshotUrl,
    required String audience,
    List<String> photoUrls = const [],
    String? routeId,
    String? caption,
    int? hardBrakeCount,
    int? rapidAccelCount,
    int? highJerkCount,
  }) async {
    // Apply privacy-zone clipping (drops every point inside the rider's
    // hidden circle around either end, at least 200 m and up to ~1.6 km from
    // it, to hide home/work). On a short or near-home ride the clip can consume the whole
    // track — that must NOT block sharing (this was the "share throws an
    // error" bug). Instead we share with NO route line at all, which is the
    // privacy-safe outcome anyway: the ride still posts, the feed card just
    // shows stats without a map trace. Then thinned to <= 1,000 points so a
    // long ride can't approach the 1 MiB doc limit or bloat every feed read.
    final (startSeed, endSeed) = await _privacySalt.seedsFor(userId, polyline);
    final clippedPolyline = PrivacyZoneClipper.clipForSharing(
      polyline,
      seed: startSeed,
      endSeed: endSeed,
    );

    final allowedUserIds = switch (audience) {
      'followers' => await _followRepository.getFollowers(userId),
      'mutual' => await _followRepository.getMutuals(userId),
      _ => const <String>[],
    };

    final sharedRide = RideShareModel(
      id: rideId,
      userId: userId,
      userName: userName,
      userPhotoUrl: userPhotoUrl,
      bikeId: bikeId,
      bikeName: bikeName,
      bikeType: bikeType,
      rideDate: rideDate,
      distanceKm: distanceKm,
      durationSeconds: durationSeconds,
      movingSeconds: movingSeconds,
      maxSpeedKmh: maxSpeedKmh,
      polyline: clippedPolyline,
      mapSnapshotUrl: mapSnapshotUrl,
      comments: 0,
      createdAt: DateTime.now(),
      audience: audience,
      allowedUserIds: allowedUserIds,
      routeId: routeId,
      // Re-normalized here rather than trusted from the caller: the cap is a
      // data invariant of a shared ride, not a UI rule, so it holds even if a
      // future caller skips the composer.
      photoUrls: normalizeRidePhotoUrls(photoUrls),
      caption: caption,
      hardBrakeCount: hardBrakeCount,
      rapidAccelCount: rapidAccelCount,
      highJerkCount: highJerkCount,
    );

    final docRef = _firestore.collection('rides').doc(rideId);
    final existing = await docRef.get();

    final data = sharedRide.toFirestore();
    if (existing.exists) {
      // Don't wipe engagement accumulated since the ride was first shared.
      data.remove('comments');
      data.remove('upvotes');
      data.remove('downvotes');
    }
    try {
      await docRef.set(data, SetOptions(merge: true));
    } on FirebaseException catch (e) {
      // Rules from before `movingSeconds` refuse the whole share for it: post
      // without it, and the average covers the whole ride as it used to.
      if (e.code != 'permission-denied' ||
          data.remove('movingSeconds') == null) {
        rethrow;
      }
      await docRef.set(data, SetOptions(merge: true));
    }
    await _syncLinkPhotos(rideId);

    return rideId;
  }

  /// Patches a previously shared ride's bike name/type after the rider
  /// corrects which bike the ride was actually on (see `ChangeBikeControl`
  /// and `RideAttribution.confirm`). The share is a denormalized snapshot
  /// taken at share time — without this, a bike correction would silently
  /// stop at the local ride row, leaving an already-posted card showing the
  /// wrong bike forever.
  ///
  /// `update()` throwing `not-found` just means this ride was never shared,
  /// which is the common case, not an error worth surfacing to the rider.
  Future<void> updateSharedRideBikeInfo(
    String rideId, {
    required String bikeId,
    required String bikeName,
    required String bikeType,
  }) async {
    try {
      await _firestore.collection('rides').doc(rideId).update({
        'bikeId': bikeId,
        'bikeName': bikeName,
        'bikeType': bikeType,
      });
    } on FirebaseException catch (e) {
      if (e.code == 'not-found') return;
      rethrow;
    }
  }

  /// Owner edit of a shared ride's caption and photos — nothing else on the
  /// post changes. [photoUrls] is re-capped here (same invariant as
  /// [shareRide]) and mirrored into the legacy `photoUrl` field.
  Future<void> updateSharedRideContent(
    String rideId, {
    required String? caption,
    required List<String> photoUrls,
  }) async {
    final urls = normalizeRidePhotoUrls(photoUrls);
    final trimmed = caption?.trim() ?? '';
    await ackOrQueued(_firestore.collection('rides').doc(rideId).update({
      'caption': trimmed.isEmpty ? null : trimmed,
      'photoUrls': urls,
      'photoUrl': urls.isEmpty ? null : urls.first,
    }));
    await _syncLinkPhotos(rideId);
  }

  late final RideLinkRepository _links = RideLinkRepository(_firestore);

  /// The post itself is saved by now, so a failure here never undoes it.
  Future<void> _syncLinkPhotos(String rideId) async {
    try {
      await _links.syncPhotos(rideId);
    } catch (e, st) {
      reportSilently(e, st, where: 'rideShare.syncLinkPhotos');
    }
  }

  /// Gets a shared ride by ID.
  Future<SharedRideEntity?> getSharedRide(String rideId) async {
    final doc = await _firestore.collection('rides').doc(rideId).get();
    if (!doc.exists || doc.data() == null) return null;

    final model = RideShareModel.fromFirestore(
      doc.data()!,
      doc.id,
    );
    final hydrated = await _hydrate([model.toEntity()]);
    return hydrated.firstOrNull;
  }

  /// Public rides (for discovery). Lines up with the `audience == 'public'`
  /// clause of `rideVisibleTo()` in firestore.rules.
  /// [before] is a cursor: pass the `createdAt` of the oldest ride already
  /// shown to get the next page. Without it the feed was capped at one page
  /// forever — three 20-document queries merged client-side, no cursor, no
  /// "load more", so the social half of the app simply ended at ~60 posts
  /// (issues §83.20).
  Future<List<SharedRideEntity>> getPublicRides({
    int limit = 20,
    DateTime? before,
    bool hydrateVotes = true,
  }) async {
    var q = _firestore
        .collection('rides')
        .where('audience', isEqualTo: 'public')
        .orderBy('createdAt', descending: true);
    if (before != null) q = q.startAfter([Timestamp.fromDate(before)]);
    final entities = _toEntities(await q.limit(limit).get());
    if (!hydrateVotes) return entities;
    return _hydrate(entities);
  }

  /// Public rides authored by [uids] — the real backing query for the
  /// "Following" chip, as one result list PER `whereIn` chunk.
  ///
  /// That chip used to filter the already-fetched 20-ride public page against
  /// the follow graph on the client, which meant a rider following 30 people
  /// whose posts weren't in the 20 most recent public rides saw an EMPTY
  /// "Following" feed while those 30 people were actively posting (§83.20).
  ///
  /// `whereIn` caps at 30 values, so the follow list is chunked; each chunk
  /// is returned as its own list because each is an independently paged feed
  /// source (`mergeFeedSources` judges "full page" per source). Each chunk
  /// carries `audience == 'public'`, which is what lets firestore.rules'
  /// `rideVisibleTo` prove the query without any per-author lookup — see
  /// [getSharedToMe] for the same constraint spelled out. Served by the
  /// (userId, audience, createdAt) composite index.
  Future<List<List<SharedRideEntity>>> getPublicRidesByAuthorChunks(
    List<List<String>> authorChunks, {
    int limit = 20,
    DateTime? before,
  }) async {
    final snaps = await Future.wait([
      for (final chunk in authorChunks)
        if (chunk.isNotEmpty)
          () {
            var q = _firestore
                .collection('rides')
                .where('userId', whereIn: chunk)
                .where('audience', isEqualTo: 'public')
                .orderBy('createdAt', descending: true);
            if (before != null) q = q.startAfter([Timestamp.fromDate(before)]);
            return q.limit(limit).get();
          }(),
    ]);
    return [for (final snap in snaps) _toEntities(snap)];
  }

  /// One followed author's `followers` (and, when they follow back,
  /// `mutual`) rides — the live follow-graph query (issues §88.1).
  ///
  /// Rules allow a follower to see 'followers' posts and a mutual follower to
  /// see 'mutual' posts, but ONLY when the query pins a single author via
  /// `userId == author`: a `whereIn` across authors can't be proven against
  /// `rideVisibleTo`'s exists() clauses. So this stays one query per author,
  /// but — unlike the old fan-out, which also re-fetched the author's PUBLIC
  /// rides here at the full page limit (up to 20 reads × every followed
  /// author, issues §90.A1) — it asks only for restricted audiences with a
  /// small limit (`kRestrictedPerAuthorLimit`). Public rides come from
  /// [getPublicRidesByAuthorChunks].
  ///
  /// [audiences] must be `['followers']` or `['followers', 'mutual']` (see
  /// `restrictedAudiencesFor`) — never `public`, and never `mutual` for an
  /// author who doesn't follow the viewer back, or the rules reject the
  /// whole query.
  Future<List<SharedRideEntity>> getRestrictedRidesByAuthor(
    String author, {
    required List<String> audiences,
    int limit = 5,
    DateTime? before,
  }) async {
    var q = _firestore
        .collection('rides')
        .where('userId', isEqualTo: author)
        .where('audience', whereIn: audiences)
        .orderBy('createdAt', descending: true);
    if (before != null) q = q.startAfter([Timestamp.fromDate(before)]);
    return _toEntities(await q.limit(limit).get());
  }

  /// Rides materialized as visible to the signed-in rider (followers/mutual
  /// shares). Lines up with the `allowedUserIds arrayContains me` clause —
  /// AND its `audience in ['followers','mutual']` co-condition. Firestore
  /// can't prove a rule's AND'd condition true unless the query itself is
  /// constrained on it too: `rideVisibleTo()`'s matching branch is
  /// `audience in ['followers','mutual'] && uid in allowedUserIds`, so a
  /// query filtered ONLY on `allowedUserIds` (no explicit `audience` filter)
  /// can't be statically verified against that branch — Firestore rejects
  /// the whole query with permission-denied, even though every real
  /// document actually matching would pass (allowedUserIds is only ever
  /// populated when audience is followers/mutual, but that's an app-level
  /// write-time invariant, not something the query itself asserts). Adding
  /// the explicit audience filter here makes the query prove what the rule
  /// needs, matching firestore.indexes.json's composite index.
  Future<List<SharedRideEntity>> getSharedToMe(
    String uid, {
    int limit = 20,
    DateTime? before,
    bool hydrateVotes = true,
  }) async {
    var q = _firestore
        .collection('rides')
        .where('allowedUserIds', arrayContains: uid)
        .where('audience', whereIn: ['followers', 'mutual']).orderBy(
            'createdAt',
            descending: true);
    if (before != null) q = q.startAfter([Timestamp.fromDate(before)]);
    final entities = _toEntities(await q.limit(limit).get());
    if (!hydrateVotes) return entities;
    return _hydrate(entities);
  }

  /// The signed-in rider's own shared rides, regardless of audience. Lines
  /// up with the `userId == me` (always-visible-to-owner) clause.
  Future<List<SharedRideEntity>> getMyRides(
    String uid, {
    int limit = 20,
    DateTime? before,
    bool hydrateVotes = true,
  }) async {
    var q = _firestore
        .collection('rides')
        .where('userId', isEqualTo: uid)
        .orderBy('createdAt', descending: true);
    if (before != null) q = q.startAfter([Timestamp.fromDate(before)]);
    final entities = _toEntities(await q.limit(limit).get());
    if (!hydrateVotes) return entities;
    return _hydrate(entities);
  }

  List<SharedRideEntity> _toEntities(QuerySnapshot<Map<String, dynamic>> snap) {
    return parseEachDoc(snap.docs,
        (doc) => RideShareModel.fromFirestore(doc.data(), doc.id).toEntity(),
        where: 'social.parseSharedRide');
  }

  /// Hydrates the signed-in rider's vote state onto each ride — an
  /// entity-only field never stored on the ride doc itself.
  ///
  /// One `get()` per ride. That is a real cost (issues §83.20): the feed fans
  /// out to four queries whose results overlap heavily, so hydrating inside
  /// each query meant the same ride's vote was fetched up to four times per
  /// page. The `hydrateVotes: false` flag lets the feed opt out and call
  /// [hydrateVotesFor] ONCE on the
  /// merged, de-duplicated page instead — see `RideFeedNotifier._fetchPage`.
  ///
  /// A ride with no votes at all is skipped, and the rest are fetched with
  /// one query ([hydrateWith], [getMyVotes], issues §104.3).
  Future<List<SharedRideEntity>> _hydrate(
      List<SharedRideEntity> entities) async {
    final currentUserId = FirebaseAuth.instance.currentUser?.uid;
    if (currentUserId == null) return entities;
    return hydrateWith(entities, (ids) => getMyVotes(ids, currentUserId));
  }

  /// Puts [getVotes]'s answer on each ride, without asking about rides whose
  /// tallies are both 0: `vote()` bumps a tally in the same batch that
  /// writes the vote doc, so such a ride has no vote from anyone. Most feed
  /// rides have none.
  @visibleForTesting
  static Future<List<SharedRideEntity>> hydrateWith(
    List<SharedRideEntity> rides,
    Future<Map<String, int>> Function(List<String> rideIds) getVotes,
  ) async {
    final voted = [
      for (final ride in rides)
        if (ride.upvotes != 0 || ride.downvotes != 0) ride.id,
    ];
    final votes = voted.isEmpty ? const <String, int>{} : await getVotes(voted);
    return [for (final ride in rides) ride.copyWith(myVote: votes[ride.id])];
  }

  /// Set once the collection-group vote query is refused (rules not deployed
  /// yet, or a missing index), so later pages don't pay for the refusal.
  bool _voteQueryRefused = false;

  /// [uid]'s votes on [rideIds], keyed by ride id (rides without one are
  /// absent): [queryMyVotes], or one [getMyVote] per ride (2 reads each)
  /// while the rules refuse that query.
  Future<Map<String, int>> getMyVotes(List<String> rideIds, String uid) async {
    if (!_voteQueryRefused) {
      final votes = await queryMyVotes(_firestore, rideIds, uid);
      if (votes != null) return votes;
      _voteQueryRefused = true;
    }
    final values = await Future.wait(rideIds.map((id) => getMyVote(id, uid)));
    return {
      for (var i = 0; i < rideIds.length; i++)
        if (values[i] != null) rideIds[i]: values[i]!,
    };
  }

  /// One `collectionGroup('votes')` query on the vote docs' full paths per
  /// 30 rides: max(1, votes found) reads each. Null when the query is
  /// refused (rules not deployed yet, or a missing index).
  @visibleForTesting
  static Future<Map<String, int>?> queryMyVotes(
    FirebaseFirestore firestore,
    List<String> rideIds,
    String uid,
  ) async {
    final votes = <String, int>{};
    try {
      for (var i = 0; i < rideIds.length; i += 30) {
        final snap = await firestore
            .collectionGroup('votes')
            .where(FieldPath.documentId, whereIn: [
          for (final id in rideIds.skip(i).take(30)) 'rides/$id/votes/$uid',
        ]).get();
        for (final doc in snap.docs) {
          final value = doc.data()['value'];
          if (value is int) votes[doc.reference.parent.parent!.id] = value;
        }
      }
    } on FirebaseException catch (e) {
      if (e.code == 'permission-denied' || e.code == 'failed-precondition') {
        return null;
      }
      rethrow;
    }
    return votes;
  }

  /// Public entry point for the merged-page hydration described on [_hydrate].
  Future<List<SharedRideEntity>> hydrateVotesFor(
          List<SharedRideEntity> rides) =>
      _hydrate(rides);

  /// The signed-in rider's own vote on a ride, if any (1 upvote / -1
  /// downvote), read from `votes/{uid}`.
  Future<int?> getMyVote(String rideId, String uid) async {
    final doc = await _firestore
        .collection('rides')
        .doc(rideId)
        .collection('votes')
        .doc(uid)
        .get();
    return doc.data()?['value'] as int?;
  }

  /// Casts, changes, or clears a vote. [value] is 1 (upvote) or -1
  /// (downvote); calling it again with the same value toggles the vote off.
  /// A batch, so it queues offline: see [castVote].
  Future<void> vote(String rideId, String uid, int value) =>
      castVote(_firestore.collection('rides').doc(rideId), uid, value);

  /// Adds a comment to a ride.
  Future<String> addComment({
    required String rideId,
    required String userId,
    required String userName,
    required String userPhotoUrl,
    required String text,
  }) async {
    final rideRef = _firestore.collection('rides').doc(rideId);
    final commentRef = rideRef.collection('comments').doc();

    final comment = {
      'id': commentRef.id,
      'rideId': rideId,
      'userId': userId,
      'userName': userName,
      'userPhotoUrl': userPhotoUrl,
      'text': text,
      'createdAt': FieldValue.serverTimestamp(),
      // Display only (issue #157): createdAt is when it reached the server.
      'writtenAt': Timestamp.now(),
      'updatedAt': null,
    };

    // Both writes go in ONE atomic batch, and the bump carries the new
    // comment's id, so firestore.rules can require that the `comments` tally
    // only moves when a matching comment doc is actually created in the same
    // commit (issues §24.7). A batch, not a transaction: it queues offline or
    // once the daily quota is spent and lands later (issue #152), like
    // forum replies.
    final batch = _firestore.batch()
      ..set(commentRef, comment)
      ..update(rideRef, {
        'comments': FieldValue.increment(1),
        'lastCommentId': commentRef.id,
      });
    await ackOrQueued(batch.commit());

    return commentRef.id;
  }

  /// Gets the newest [limit] comments for a ride, newest first.
  ///
  /// Bounded (issues §90.A8): this used to read every comment on every
  /// expand of a feed card. [before] pages further back from the
  /// `createdAt` of the oldest comment already shown.
  Future<List<RideCommentEntity>> getComments(
    String rideId, {
    int limit = kRideCommentsPageSize,
    DateTime? before,
  }) async {
    var q = _firestore
        .collection('rides')
        .doc(rideId)
        .collection('comments')
        .orderBy('createdAt', descending: true);
    if (before != null) q = q.startAfter([Timestamp.fromDate(before)]);
    // A comment still queued on this phone has no server time yet (issue
    // #152): read the local estimate, and fall back to now if even that is
    // missing.
    final querySnapshot = await q.limit(limit).get(const GetOptions(
        serverTimestampBehavior: ServerTimestampBehavior.estimate));

    return parseEachDoc(
        querySnapshot.docs, (doc) => commentFromDoc(rideId, doc),
        where: 'social.parseComment');
  }

  /// One comment doc as an entity. A `get()` overlays this phone's queued
  /// writes on the result, so a comment still waiting to upload is in the
  /// list with [RideCommentEntity.hasPendingWrites] set (issue #158).
  @visibleForTesting
  static RideCommentEntity commentFromDoc(
      String rideId, DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;
    return RideCommentEntity(
      id: doc.id,
      rideId: rideId,
      userId: data['userId'] as String,
      userName: asOrNull<String>(data['userName']) ?? '',
      userPhotoUrl: asOrNull<String>(data['userPhotoUrl']) ?? '',
      text: asOrNull<String>(data['text']) ?? '',
      createdAt:
          asOrNull<Timestamp>(data['createdAt'])?.toDate() ?? DateTime.now(),
      updatedAt: asOrNull<Timestamp>(data['updatedAt'])?.toDate(),
      writtenAt: asOrNull<Timestamp>(data['writtenAt'])?.toDate(),
      hasPendingWrites: doc.metadata.hasPendingWrites,
    );
  }

  /// Deletes every ride [uid] has shared from [bikeId], with their comments
  /// and votes. Used when a bike's shared rides are removed on archive or
  /// purge. Returns how many were deleted.
  Future<int> deleteSharedRidesForBike(String uid, String bikeId) async {
    final snap = await _firestore
        .collection('rides')
        .where('userId', isEqualTo: uid)
        .where('bikeId', isEqualTo: bikeId)
        .get();
    for (final doc in snap.docs) {
      await deleteSharedRide(doc.id);
    }
    return snap.docs.length;
  }

  /// Deletes a shared ride.
  Future<void> deleteSharedRide(String rideId) async {
    // First: the comments read below is refused for a ride that was only
    // shared by link and never posted.
    await _links.delete(rideId);
    final docRef = _firestore.collection('rides').doc(rideId);

    // Fire every comment delete at once rather than awaiting them one at a
    // time — a popular ride with many comments used to stall proportionally
    // to that count.
    // Listed while the ride still exists (the read rule checks it), deleted
    // after it: firestore.rules lets a comment go without a `comments` -1
    // only once its ride is gone (critique 2026-10-27 #1).
    // Votes too: a re-share reuses the ride id, and a left-over vote would
    // then "toggle off" against a zero tally (S1-8).
    final comments = await docRef.collection('comments').get();
    final votes = await docRef.collection('votes').get();
    await ackOrQueued(docRef.delete());
    await ackOrQueued(Future.wait([
      for (final doc in [...comments.docs, ...votes.docs])
        doc.reference.delete(),
    ]));
  }
}
