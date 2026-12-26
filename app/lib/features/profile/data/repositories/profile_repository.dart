import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:crypto/crypto.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import '../../../../core/services/cloudinary_upload_service.dart';
import '../../../../core/utils/photo_url_policy.dart';
import '../../../garage/data/models/bike_model.dart';
import '../../../stats/data/badge_stats_counter.dart';
import '../../../garage/domain/entities/bike_entity.dart';
import '../../domain/bike_visibility.dart';
import '../../domain/entities/user_profile_entity.dart';
import '../models/user_profile_model.dart';
import 'package:throttleiq/core/cloud/parse_docs.dart';
import 'package:throttleiq/core/cloud/write_ack.dart';
import 'package:throttleiq/core/utils/num_cast.dart';
import 'package:throttleiq/core/utils/error_reporter.dart';
import 'package:throttleiq/features/profile/domain/rider_names.dart';

/// Doc id of `emailLookup/{id}`: lowercase hex SHA-256 of the trimmed,
/// lowercased email. firestore.rules recomputes it from the token email, and
/// the migration script and rules tests use the same formula.
String emailLookupId(String email) =>
    sha256.convert(utf8.encode(email.trim().toLowerCase())).toString();

/// Reads/writes the public `users/{uid}` profile doc, handles unique @username
/// reservation, avatar uploads, and rider search (by name, username prefix or
/// exact email).
class ProfileRepository {
  static final ProfileRepository _instance = ProfileRepository._internal();
  factory ProfileRepository() => _instance;
  ProfileRepository._internal() : _firestore = FirebaseFirestore.instance;

  /// For tests: a repository over a fake Firestore.
  @visibleForTesting
  ProfileRepository.withFirestore(this._firestore);

  final FirebaseFirestore _firestore;
  late final CloudinaryUploadService _uploadService = CloudinaryUploadService();

  CollectionReference<Map<String, dynamic>> get _users =>
      _firestore.collection('users');

  /// `usernames/{lowercaseHandle}` → { uid }. A reservation collection that
  /// makes @handles globally unique and gives an O(1) handle→uid lookup for
  /// exact search without exposing the whole users collection.
  CollectionReference<Map<String, dynamic>> get _usernames =>
      _firestore.collection('usernames');

  /// `emailLookup/{emailLookupId}` → { uid }: find-by-email without the
  /// address on the public profile (B2, critique 2026-10-14).
  CollectionReference<Map<String, dynamic>> get _emailLookup =>
      _firestore.collection('emailLookup');

  /// firestore.rules refuses a `users` list query above this many docs.
  static const int usersPageLimit = 20;

  Future<UserProfileEntity?> getProfile(String uid) async {
    final doc = await _users.doc(uid).get();
    if (!doc.exists) return null;
    return UserProfileModel.fromFirestore(doc.data()!, uid);
  }

  Stream<UserProfileEntity?> watchProfile(String uid) {
    return _users.doc(uid).snapshots().map(
          (doc) => doc.exists
              ? UserProfileModel.fromFirestore(doc.data()!, uid)
              : null,
        );
  }

  /// Idempotently seeds the profile doc from the FirebaseAuth user. Safe to
  /// call on every login / onboarding — uses merge so it never clobbers
  /// nickname/bio/username the rider set later, and only fills the counters on
  /// first creation.
  ///
  /// Also stamps `visibility: 'public'` on a doc that has none: rider search
  /// and suggestions only list profiles whose `visibility == 'public'`
  /// (firestore.rules, issues §90.A4), and a legacy doc without the field
  /// would otherwise never show up in search again.
  ///
  /// The email is NOT written to the public doc any more (B2): a legacy copy
  /// is stripped, and [_saveEmail] writes the owner-only
  /// `private/account` doc and the `emailLookup` entry. `photoUrl` is only
  /// seeded when it is on an allow-listed host (§90.D10), so an unexpected
  /// avatar host can't fail the whole profile write.
  ///
  /// First creation also adds the rider to `stats/badges.totalRiders`, in
  /// the same batch as the profile write (BadgeStatsCounter). Only when the
  /// server confirmed the doc is missing: a cache miss offline could be a
  /// profile that already exists. If that batch is rejected (rules not
  /// deployed yet), the profile is written alone and the app-start
  /// self-count registers the rider later.
  Future<void> ensureProfile(User user) async {
    final ref = _users.doc(user.uid);
    final snap = await ref.get();
    final existing = snap.data() ?? const {};
    final authPhoto = user.photoURL;
    final savedName = existing['displayName'];
    // The name the rider saved wins over the sign-in provider's (PR-6).
    final name = savedName is String && savedName.isNotEmpty
        ? savedName
        : user.displayName ?? '';
    final fields = <String, Object?>{
      'displayName': name,
      'nameSearch':
          nameSearchKeys(name, asOrNull<String>(existing['nickname'])),
      if (authPhoto != null &&
          existing['photoUrl'] == null &&
          isAllowedPhotoUrl(authPhoto))
        'photoUrl': authPhoto,
      if (existing.containsKey('email')) 'email': FieldValue.delete(),
      if (existing.containsKey('emailLower')) 'emailLower': FieldValue.delete(),
      if (existing['visibility'] == null) 'visibility': 'public',
      if (!snap.exists) ...{
        'followerCount': 0,
        'followingCount': 0,
        'createdAt': FieldValue.serverTimestamp(),
      },
      'updatedAt': FieldValue.serverTimestamp(),
    };
    var written = false;
    if (!snap.exists && !snap.metadata.isFromCache) {
      try {
        // A queued (unacked) batch still gets the plain set below: if the
        // batch is refused later, the profile must exist anyway.
        written = await ackOrQueued(
          BadgeStatsCounter(firestore: _firestore).commit(
            BadgeStatsBatches.riderRegistration(
              user.uid,
              profileFields: fields,
            ),
          ),
        );
      } on FirebaseException catch (e) {
        if (e.code != 'permission-denied') rethrow;
      }
    }
    if (!written) await ackOrQueued(ref.set(fields, SetOptions(merge: true)));
    await _saveEmail(user);
  }

  /// Keeps the rider's email owner-only at `users/{uid}/private/account` and
  /// registers `emailLookup/{emailLookupId}` so others can find them by it.
  /// Separate writes, and permission errors are swallowed: rules that predate
  /// B2 refuse the lookup, and that must not cost the private copy or fail
  /// sign-in.
  ///
  /// The lookup needs a verified email (firestore.rules, CrtiQue_Oct15 N3);
  /// AuthNotifier.completeEmailVerification calls this again once it is.
  Future<void> _saveEmail(User user) async {
    final email = user.email;
    if (email == null || email.isEmpty) return;
    try {
      await ackOrQueued(
        _users.doc(user.uid).collection('private').doc('account').set({
          'email': email,
          'emailLower': email.toLowerCase(),
        }, SetOptions(merge: true)),
      );
      if (!user.emailVerified) return;
      await ackOrQueued(
        _emailLookup.doc(emailLookupId(email)).set({'uid': user.uid}),
      );
    } on FirebaseException catch (e) {
      if (e.code != 'permission-denied') rethrow;
    }
  }

  /// Updates the caller's own profile fields (never the counters).
  Future<void> updateProfile({
    required String uid,
    String? displayName,
    String? nickname,
    String? bio,
    String? photoUrl,
  }) async {
    await ackOrQueued(
      _users.doc(uid).set(
            UserProfileModel.editableFields(
              displayName: displayName,
              nickname: nickname,
              bio: bio,
              photoUrl: photoUrl,
            ),
            SetOptions(merge: true),
          ),
    );
  }

  /// Claims a unique @username for [uid]. Throws [UsernameTakenException] if
  /// another rider already holds it. Releases the rider's previous handle.
  Future<void> setUsername({
    required String uid,
    required String username,
  }) async {
    final handle = username.trim().toLowerCase();
    if (!RegExp(r'^[a-z0-9_]{3,20}$').hasMatch(handle)) {
      throw const InvalidUsernameException();
    }
    final newRef = _usernames.doc(handle);
    final userRef = _users.doc(uid);

    await _firestore.runTransaction((txn) async {
      final claim = await txn.get(newRef);
      if (claim.exists && claim.data()!['uid'] != uid) {
        throw const UsernameTakenException();
      }
      final userSnap = await txn.get(userRef);
      final prev = userSnap.data()?['usernameLower'] as String?;

      txn.set(newRef, {'uid': uid});
      txn.set(
          userRef,
          {
            'username': username.trim(),
            'usernameLower': handle,
            'updatedAt': FieldValue.serverTimestamp(),
          },
          SetOptions(merge: true));
      if (prev != null && prev != handle) {
        txn.delete(_usernames.doc(prev));
      }
    });
  }

  /// Best-effort: claims [base] for [uid], or [base] with a random numeric
  /// suffix appended if it's taken, retrying a handful of times. Used both
  /// to prefill onboarding's username field and as the no-username-chosen
  /// fallback (see AuthNotifier._seedProfile) so every rider ends up with a
  /// handle even if they never visit the username field themselves. [base]
  /// is [defaultUsername]; a taken one gets a numeric suffix.
  Future<String?> claimUsernameWithFallback(String uid, String base) async {
    final rnd = Random();
    for (var attempt = 0; attempt < 8; attempt++) {
      final candidate = attempt == 0
          ? base
          : '${base.substring(0, base.length.clamp(0, 16))}${rnd.nextInt(9000) + 100}';
      try {
        await setUsername(uid: uid, username: candidate);
        return candidate;
      } on UsernameTakenException {
        continue;
      } on InvalidUsernameException {
        return null;
      }
    }
    return null;
  }

  /// Denormalized total-km/total-rides/earned-badge-ids snapshot, written by
  /// the owner's own device whenever a ride finalizes (see
  /// RideRecordingNotifier.stopRide). Lets a public profile show real stats
  /// without opening up the owner-only `rides`/`bikes` subcollections to
  /// cross-user reads — those can carry more than a viewer should see
  /// (exact ride times, etc.), whereas this is just three harmless numbers
  /// gated by the same [visibility] tier as the rest of the profile doc.
  Future<void> updatePublicStats({
    required String uid,
    required double totalDistanceKm,
    required int totalRides,
    required List<String> badgeIds,
    required double longestRideKm,
    required int longestDayStreak,
  }) async {
    await _users.doc(uid).set({
      'publicStats': {
        'totalDistanceKm': totalDistanceKm,
        'totalRides': totalRides,
        'badgeIds': badgeIds,
        'longestRideKm': longestRideKm,
        'longestDayStreak': longestDayStreak,
      },
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  /// Replaces the rider's pinned shared rides (at most `kMaxPinnedRides`,
  /// also enforced by firestore.rules).
  Future<void> setPinnedRides(String uid, List<String> rideIds) => ackOrQueued(
        _users.doc(uid).set({
          'pinnedRideIds': rideIds,
          'updatedAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true)),
      );

  /// Sets who can view this rider's profile doc (and hence [publicStats]):
  /// 'public' (default — any signed-in rider), 'mutual' (only riders who
  /// follow each other), or 'private' (owner only). Enforced by
  /// firestore.rules, not just the client UI.
  Future<void> setVisibility({
    required String uid,
    required String visibility,
  }) async {
    assert(['public', 'mutual', 'private'].contains(visibility));
    await ackOrQueued(
      _users.doc(uid).set({
        'visibility': visibility,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true)),
    );
  }

  /// Sets who can see this rider's garage: 'public' (any signed-in rider —
  /// the default), 'followers' (only riders who follow them), or 'private'
  /// (owner only). Separate from [setVisibility] so a rider can stay findable
  /// while keeping their bikes to themselves. The client-side gate lives in
  /// `domain/bike_visibility.dart`; firestore.rules is what actually enforces
  /// it against a direct read.
  Future<void> setBikesVisibility({
    required String uid,
    required String bikesVisibility,
  }) async {
    assert(kBikesVisibilityLevels.contains(bikesVisibility));
    await ackOrQueued(
      _users.doc(uid).set({
        'bikesVisibility': bikesVisibility,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true)),
    );
  }

  /// The bikes in [uid]'s garage, read from the synced Firestore mirror of
  /// their local garage (`users/{uid}/bikes`, written by
  /// CloudRepository.uploadBikes — hence the snake_case SQLite column names
  /// that [BikeModel.fromMap] expects).
  ///
  /// Only ever called for a viewer [canSeeBikes] has already cleared, and the
  /// same decision is re-made in firestore.rules — a viewer who isn't allowed
  /// gets a permission-denied here, which the profile screen renders as "no
  /// garage section" rather than an error. Bikes that were never synced (a
  /// brand-new bike on a device that hasn't run a sync cycle yet) simply
  /// don't appear; the owner's own garage is always read from the local DB
  /// via garageProvider instead, so this gap is only ever visible to others.
  Future<List<BikeEntity>> getBikesFor(String uid) async {
    final snap = await _users.doc(uid).collection('bikes').get();
    final bikes = <BikeEntity>[];
    for (final doc in snap.docs) {
      final data = Map<String, dynamic>.from(doc.data())..remove('syncedAt');
      data['id'] = doc.id;
      data['user_id'] ??= uid;
      data['is_active'] ??= 0;
      data['total_distance_m'] ??= 0;
      data['ride_count'] ??= 0;
      data['created_at'] ??= DateTime.now().toIso8601String();
      // One malformed cloud doc must not blank out the whole garage.
      try {
        final bike = BikeModel.fromMap(data);
        // Archived bikes are out of the rider's own garage; they shouldn't
        // be on show in it to anyone else either.
        if (!bike.isArchived) bikes.add(bike);
      } catch (e, st) {
        reportSilently(e, st, where: 'profile.parseBike', onceKey: doc.id);
        continue;
      }
    }
    return bikes;
  }

  /// Uploads an avatar image (via Cloudinary — see [CloudinaryUploadService])
  /// and returns its public URL. Each upload gets a fresh URL; the previous
  /// avatar image is simply orphaned rather than overwritten in place.
  Future<String> uploadAvatar(String uid, File file) {
    return _uploadService.upload(file, folder: 'avatars/$uid');
  }

  /// Riders matching what was typed in any search box: an exact email, else
  /// the start of a @username or of any word of their name. A leading @ means
  /// username only.
  Future<List<UserProfileEntity>> searchRiders(String query) async {
    final q = query.trim();
    if (q.startsWith('@')) return searchByUsername(q);
    if (q.contains('@') && q.contains('.')) return searchByEmail(q);
    final found = await Future.wait([searchByUsername(q), _searchByName(q)]);
    return {
      for (final rider in found.expand((r) => r)) rider.uid: rider,
    }.values.toList();
  }

  Future<List<UserProfileEntity>> _searchByName(String query) async {
    final term = nameSearchTerm(query);
    if (term == null) return [];
    try {
      // Public only, at most 20, for the reasons in [searchByUsername].
      final snap = await _users
          .where('visibility', isEqualTo: 'public')
          .where('nameSearch', arrayContains: term)
          .limit(usersPageLimit)
          .get();
      return parseEachDoc(
              snap.docs, (d) => UserProfileModel.fromFirestore(d.data(), d.id),
              where: 'profile.parseProfile')
          .where((r) => nameMatches(query, r.displayName, r.nickname))
          .toList();
    } on FirebaseException catch (e, st) {
      // A missing index must not cost the username matches.
      if (e.code != 'failed-precondition') rethrow;
      reportSilently(e, st, where: 'profile.searchByName');
      return [];
    }
  }

  /// Prefix search on @username (case-insensitive). Empty query → [].
  Future<List<UserProfileEntity>> searchByUsername(
    String query, {
    int limit = 20,
  }) async {
    final q = query.trim().toLowerCase().replaceAll('@', '');
    if (q.isEmpty) return [];
    // `visibility == 'public'` is required by firestore.rules for any list
    // query on users (issues §90.A4/§90.D9) — mutual/private riders are only
    // reachable through a link to their profile, never through search.
    final snap = await _users
        .where('visibility', isEqualTo: 'public')
        .where('usernameLower', isGreaterThanOrEqualTo: q)
        .where('usernameLower', isLessThan: q + String.fromCharCode(0xf8ff))
        .limit(limit)
        .get();
    return parseEachDoc(
        snap.docs, (d) => UserProfileModel.fromFirestore(d.data(), d.id),
        where: 'profile.parseProfile');
  }

  /// Recently joined riders with a public profile, for suggestions and All
  /// People. Public-only by rule (issues §90.A4) — needs the composite index
  /// (visibility ASC, createdAt DESC) in firestore.indexes.json.
  ///
  /// [createdBefore] is a page cursor: pass the last returned profile's
  /// `createdAt` to fetch the next page instead of re-reading the first one
  /// with a bigger limit. Profiles sharing that exact timestamp may be
  /// skipped — harmless for a browse list.
  ///
  /// The rules cap one query at [usersPageLimit] docs (B2), so a bigger
  /// [limit] is read as successive pages.
  Future<List<UserProfileEntity>> getRecentUsers({
    int limit = 50,
    DateTime? createdBefore,
  }) async {
    final base = _users
        .where('visibility', isEqualTo: 'public')
        .orderBy('createdAt', descending: true);
    final docs = <QueryDocumentSnapshot<Map<String, dynamic>>>[];
    while (docs.length < limit) {
      final page = min(usersPageLimit, limit - docs.length);
      final q = docs.isNotEmpty
          ? base.startAfterDocument(docs.last)
          : createdBefore != null
              ? base.startAfter([Timestamp.fromDate(createdBefore)])
              : base;
      final snap = await q.limit(page).get();
      docs.addAll(snap.docs);
      if (snap.docs.length < page) break;
    }
    return parseEachDoc(
        docs, (d) => UserProfileModel.fromFirestore(d.data(), d.id),
        where: 'profile.parseProfile');
  }

  /// Exact-match search by email, through `emailLookup` (B2): nobody can
  /// list emails, but a rider who knows one finds its account. Public
  /// profiles only, as with the other searches.
  Future<List<UserProfileEntity>> searchByEmail(String email) async {
    final e = email.trim().toLowerCase();
    if (e.isEmpty) return [];
    try {
      final hit = await _emailLookup.doc(emailLookupId(e)).get();
      final uid = hit.data()?['uid'];
      if (uid is! String) return [];
      final profile = await getProfile(uid);
      return profile != null && profile.visibility == 'public' ? [profile] : [];
    } on FirebaseException catch (err) {
      // A mutual/private profile (or rules that predate the lookup).
      if (err.code == 'permission-denied') return [];
      rethrow;
    }
  }

  /// Blocks a user: writes `users/{me}/blocks/{them}` and, in the same
  /// transaction, drops the follow edges in both directions.
  ///
  /// Their edge (`follows/{them}_{me}`) is the one that matters: since
  /// §88.1 a followers/mutual post is visible to whoever holds a live follow
  /// edge, so leaving it let a blocked rider keep reading those posts
  /// (issues §90.A11). firestore.rules lets the followee delete an edge
  /// pointing at them for exactly this. Mine (`follows/{me}_{them}`) goes
  /// too, the way blocking works everywhere else. Each edge is read first
  /// and only deleted if present — a delete of a missing doc has no
  /// `resource` for the rule to check and would fail the whole block.
  Future<void> blockUser(String currentUserId, String blockedUserId) async {
    final follows = _firestore.collection('follows');
    final theirEdge = follows.doc('${blockedUserId}_$currentUserId');
    final myEdge = follows.doc('${currentUserId}_$blockedUserId');
    final blockRef =
        _users.doc(currentUserId).collection('blocks').doc(blockedUserId);
    await _firestore.runTransaction((txn) async {
      final theirs = await txn.get(theirEdge);
      final mine = await txn.get(myEdge);
      txn.set(blockRef, {'blockedAt': FieldValue.serverTimestamp()});
      if (theirs.exists) txn.delete(theirEdge);
      if (mine.exists) txn.delete(myEdge);
    });
    await _dropFromSharedRides(currentUserId, blockedUserId);
  }

  /// Followers/mutual posts carry their audience in `allowedUserIds`, so a
  /// post shared before the block still lists the blocked rider. Best effort:
  /// the block itself already holds, so a failure here is only reported.
  Future<void> _dropFromSharedRides(String userId, String blockedUserId) async {
    try {
      final mine = await _firestore
          .collection('rides')
          .where('userId', isEqualTo: userId)
          .get();
      await Future.wait([
        for (final doc in mine.docs)
          if (asOrNull<List>(doc.data()['allowedUserIds'])
                  ?.contains(blockedUserId) ??
              false)
            ackOrQueued(doc.reference.update({
              'allowedUserIds': FieldValue.arrayRemove([blockedUserId]),
            })),
      ]);
    } catch (e, st) {
      reportNonFatal(e, st, reason: 'profile.block.dropFromSharedRides');
    }
  }

  /// Unblocks a user by removing their uid from the current user's blocks subcollection.
  Future<void> unblockUser(String currentUserId, String blockedUserId) async {
    await ackOrQueued(
      _users
          .doc(currentUserId)
          .collection('blocks')
          .doc(blockedUserId)
          .delete(),
    );
  }

  /// Whether [otherUserId] has blocked [currentUserId]. Reads the single
  /// `users/{other}/blocks/{me}` doc, which firestore.rules lets the blocked
  /// rider `get` (never list) so the chat room can explain why sending is
  /// off instead of failing with a permission error.
  Future<bool> isBlockedBy(String otherUserId, String currentUserId) async {
    final snap = await _users
        .doc(otherUserId)
        .collection('blocks')
        .doc(currentUserId)
        .get();
    return snap.exists;
  }

  /// Fetches the list of user IDs that the current user has blocked.
  Future<List<String>> getBlockedUserIds(String currentUserId) async {
    final snap = await _users.doc(currentUserId).collection('blocks').get();
    return snap.docs.map((doc) => doc.id).toList();
  }

  // Account deletion's Firestore cleanup (release the username handle,
  // delete livePointers/{uid} and users/{uid}) used to live here, called
  // from the client before deleting the Firebase Auth account. Removed:
  // issues §62 moved it server-side, to
  // functions/src/account-deletion.ts's onUserAccountDeleted trigger, since
  // it has to run with Admin privileges once the Auth account is actually
  // gone, not from a client that's about to lose its own auth token trying
  // to write these same documents. See AuthNotifier.deleteAccount().
}

class UsernameTakenException implements Exception {
  const UsernameTakenException();
  @override
  String toString() => 'That username is already taken.';
}

class InvalidUsernameException implements Exception {
  const InvalidUsernameException();
  @override
  String toString() =>
      'Usernames must be 3-20 characters: letters, numbers or underscore.';
}
