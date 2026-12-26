import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../cloud/ride_track_loader.dart';

/// Settings → Privacy & Safety → "Password link (/r/@handle)".
///
/// A tapped Share still mints a private, unguessable `/live/{token}` link for
/// that one ride. The permanent `/r/{username}` link is the family / lost-phone
/// link: with it on, every ride shares to it, and after the ride (or if the
/// phone dies) it keeps the last known location. Anyone can learn a rider's
/// @handle, so it opens only with a password the rider sets (issues §90.D7).
///
/// The password is never stored or sent. The link lives at
/// `handleLinks/{linkKey(uid, password)}`, a doc id nobody can list or derive
/// without the password; the viewer recomputes the same hash. Only that key
/// is kept: on the phone, per rider so another account signed in on the same
/// phone never shares to it, and in the rider's owner-only cloud record.
class PublicLiveLinkSetting {
  PublicLiveLinkSetting._();

  /// The link key per rider is under "[prefsKey].uid", absent when the link is
  /// off. [prefsKey] alone held one "uid|key" for the whole phone before that.
  static const prefsKey = 'public_live_link_key';

  /// The old on/off flag from before the password. Ignored, so a rider who had
  /// the open link on starts with it off until they set a password.
  static const legacyPrefsKey = 'public_live_link_enabled';

  /// Firestore rules can't rate-limit guesses, so length is the only defence
  /// against someone who knows the handle trying passwords.
  static const minPasswordLength = 12;

  static const collection = 'handleLinks';

  /// Must match `linkKey` in public/live-viewer.js.
  static String linkKey(String uid, String password) =>
      sha256.convert(utf8.encode('throttleiq-r:$uid:$password')).toString();

  static const _timeout = Duration(seconds: 8);

  static FirebaseFirestore _db(FirebaseFirestore? firestore) =>
      firestore ?? FirebaseFirestore.instance;

  static String _prefsKeyFor(String uid) => '$prefsKey.$uid';

  /// `{key, on}`, owner-only: the account's own copy of the key, so another
  /// phone (or this one after a reinstall) can still turn the link off.
  static DocumentReference<Map<String, dynamic>> _record(
          FirebaseFirestore db, String uid) =>
      db.collection('users').doc(uid).collection('private').doc('liveLink');

  /// [_record] from the server; throws offline.
  static Future<Map<String, dynamic>?> _readRecord(
          DocumentReference<Map<String, dynamic>> record) async =>
      (await record
              .get(const GetOptions(source: Source.server))
              .timeout(_timeout))
          .data();

  /// The rider's link key on this phone, or null when the link is off. Any
  /// read failure counts as off: the fail-safe direction for a location link.
  static Future<String?> currentKey([String? uid]) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final owner = uid ?? RideTrackLoader.signedInUid;
      return owner == null ? null : await _localKey(prefs, owner);
    } catch (e) {
      debugPrint('PublicLiveLinkSetting read failed (treating as off): $e');
      return null;
    }
  }

  static Future<String?> _localKey(SharedPreferences prefs, String uid) async {
    final own = prefs.getString(_prefsKeyFor(uid));
    if (own != null) return own;
    // Saved before each rider had their own entry. Without an owner it
    // belongs to whoever is here.
    final stored = prefs.getString(prefsKey);
    if (stored == null) return null;
    final sep = stored.indexOf('|');
    if (sep >= 0 && stored.substring(0, sep) != uid) return null;
    final key = stored.substring(sep + 1);
    await prefs.setString(_prefsKeyFor(uid), key);
    await prefs.remove(prefsKey);
    return key;
  }

  /// [currentKey] after matching this phone to the account's record. Offline,
  /// what the phone has.
  static Future<String?> sync({
    String? uid,
    FirebaseFirestore? firestore,
  }) async {
    String? local;
    try {
      final owner = uid ?? RideTrackLoader.signedInUid;
      if (owner == null) return null;
      local = await currentKey(owner);
      final db = _db(firestore);
      final record = await _readRecord(_record(db, owner));
      if (record == null) {
        // Turned on before the account kept a record.
        if (local != null) {
          await _queue('record',
              () => _record(db, owner).set({'key': local, 'on': true}));
        }
        return local;
      }
      final key = record['key'] as String?;
      if (record['on'] != true) {
        // Turned off on another phone, or offline: finish the job.
        if (local != null || key != null) {
          await disable(uid: owner, firestore: db);
        }
        return null;
      }
      if (key != null && key != local) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(_prefsKeyFor(owner), key);
        if (local != null) await _delete(local, db);
      }
      return key;
    } catch (e) {
      debugPrint('PublicLiveLinkSetting: sync failed: $e');
      return local;
    }
  }

  /// Turns the link on with [password], or changes the password. The doc
  /// under the old password is deleted, so the old password stops working.
  /// The new one opens the page at once and shows rides from the next one.
  ///
  /// Throws offline: the account's old link has to be known to be closed.
  static Future<void> enable({
    required String uid,
    required String password,
    FirebaseFirestore? firestore,
  }) async {
    if (password.length < minPasswordLength) {
      throw ArgumentError('password shorter than $minPasswordLength');
    }
    final db = _db(firestore);
    final prefs = await SharedPreferences.getInstance();
    final local = await _localKey(prefs, uid);
    final recorded = (await _readRecord(_record(db, uid)))?['key'] as String?;
    final key = linkKey(uid, password);
    for (final old in {local, recorded}) {
      if (old != null && old != key) await _delete(old, db);
    }
    await _record(db, uid).set({'key': key, 'on': true}).timeout(_timeout);
    await prefs.setString(_prefsKeyFor(uid), key);
    await prefs.remove(legacyPrefsKey);
    // The page takes a missing doc for a wrong password. One that is already
    // there (the same password again) keeps its ride and last position.
    final link = db.collection(collection).doc(key);
    if (!(await link.get().timeout(_timeout)).exists) {
      await link.set({
        'uid': uid,
        'token': null,
        'active': false,
        'updatedAt': FieldValue.serverTimestamp(),
      }).timeout(_timeout);
    }
  }

  /// Turns the link off and deletes its doc right away, so the link stops
  /// resolving now instead of when the ride ends. Never throws for a network
  /// failure: the phone stops sharing at once, and [sync] finishes the rest.
  static Future<void> disable({
    required String uid,
    FirebaseFirestore? firestore,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final local = await _localKey(prefs, uid);
    await prefs.remove(_prefsKeyFor(uid));
    await prefs.remove(legacyPrefsKey);
    final db = _db(firestore);
    final record = _record(db, uid);
    await Future.wait([
      _queue('off', () => record.set({'on': false}, SetOptions(merge: true))),
      if (local != null) _delete(local, db),
    ]);
    try {
      final recorded = (await _readRecord(record))?['key'] as String?;
      if (recorded == null) return;
      if (recorded != local) await _delete(recorded, db);
      await _queue('forget key', () => record.update({'key': null}));
    } catch (e) {
      debugPrint('PublicLiveLinkSetting: record read failed: $e');
    }
  }

  static Future<void> _delete(String key, FirebaseFirestore db) =>
      _queue('link delete', () => db.collection(collection).doc(key).delete());

  static Future<void> _queue(
      String label, Future<void> Function() write) async {
    try {
      await write().timeout(_timeout);
    } catch (e) {
      // Offline: the SDK keeps the write queued and sends it later.
      debugPrint('PublicLiveLinkSetting: $label failed: $e');
    }
  }
}
