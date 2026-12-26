import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/cloud/maintenance_settings_sync.dart';
import '../../../../core/database/database_helper.dart';
import '../../../../core/services/public_live_link_setting.dart';
import '../../../profile/data/repositories/profile_repository.dart';
import '../../../profile/domain/rider_names.dart';
import '../../../social/presentation/providers/ride_feed_provider.dart'
    show rideShareRepositoryProvider;
import '../../data/account_cloud_erasure.dart';
import '../../../ride/presentation/providers/ride_recording_provider.dart';
import '../../../../core/analytics/analytics_service.dart';
import 'package:throttleiq/core/utils/error_reporter.dart';
import 'package:throttleiq/core/cloud/firebase_providers.dart';

export 'package:throttleiq/core/cloud/firebase_providers.dart'
    show firebaseAuthProvider;

final authStateProvider = StreamProvider<User?>((ref) {
  // userChanges() (not authStateChanges()) is required here: it also fires after
  // reload()/updateProfile(), which authStateChanges() does not. Onboarding calls
  // updateDisplayName() then reload() on step 0; without a fresh emission here,
  // routerProvider's redirect closure keeps a stale `displayName == null` user and
  // permanently treats the account as "still onboarding", bouncing every later
  // navigation back to /auth/onboarding (resetting the screen's step) in a loop.
  return ref.watch(firebaseAuthProvider).userChanges();
});

final currentUserProvider = Provider<User?>((ref) {
  return ref.watch(authStateProvider).valueOrNull;
});

/// Whether the signed-in rider holds the `admin` custom claim (set by
/// scripts/oneoff/set_admin_claim.js), the same check as firestore.rules'
/// isAdmin(). Only hides or shows admin buttons; the rules enforce it.
final isAdminProvider = FutureProvider<bool>((ref) async {
  final user = ref.watch(currentUserProvider);
  if (user == null) return false;
  final token = await user.getIdTokenResult();
  return token.claims?['admin'] == true;
});

class AuthNotifier extends StateNotifier<AsyncValue<void>> {
  AuthNotifier(this._auth,
      {Future<void> Function()? beforeSignOut,
      Future<void> Function(String uid)? beforeDeleteAccount,
      Future<void> Function()? afterDeleteAccount})
      : _beforeSignOut = beforeSignOut,
        _beforeDeleteAccount = beforeDeleteAccount,
        _afterDeleteAccount = afterDeleteAccount,
        super(const AsyncValue.data(null));

  final FirebaseAuth _auth;

  /// Runs while the rider is still authenticated, before `_auth.signOut()`
  /// (issues §101.A2): used to revoke an active live-share link, whose
  /// teardown writes are rejected / skipped once the uid is gone.
  final Future<void> Function()? _beforeSignOut;

  /// Runs while still authenticated, right before the Auth user is deleted:
  /// revokes links and removes the cloud data the rules let the owner delete.
  /// Failures are reported, never thrown.
  final Future<void> Function(String uid)? _beforeDeleteAccount;

  /// Runs once the Auth account is gone: clears what the account left in
  /// device caches (Firestore's offline cache). Failures are reported, never
  /// thrown: the account is already deleted.
  final Future<void> Function()? _afterDeleteAccount;

  /// Upper bound on [_beforeSignOut] so an offline phone can still sign out.
  static const Duration beforeSignOutTimeout = Duration(seconds: 6);

  /// Delete account asks to sign in again when the sign-in is older than
  /// this. Firebase refuses `user.delete()` after about 5 minutes, and the
  /// cloud cleanup below runs first, so this leaves room for it.
  static const Duration recentLoginWindow = Duration(minutes: 3);
  static const Duration cloudCleanupTimeout = Duration(seconds: 90);
  // Lazy: constructing it touches Firestore, which unit tests don't have.
  late final ProfileRepository _profiles = ProfileRepository();

  /// Best-effort seeding of the public `users/{uid}` profile doc from the auth
  /// user. Never allowed to fail a sign-in — the profile can be re-seeded on
  /// the next launch — so failures (e.g. offline) are swallowed.
  Future<void> _seedProfile() async {
    final user = _auth.currentUser;
    if (user == null) return;
    // A new phone or a reinstall picks up the account's password link.
    unawaited(PublicLiveLinkSetting.sync(uid: user.uid));
    try {
      await _profiles.ensureProfile(user);
      await _ensureUsername(user);
    } catch (e, st) {
      reportSilently(e, st, where: 'auth.seedProfile');
    }
  }

  /// Every rider ends up with an @handle even if they never touch the
  /// onboarding/edit-profile username field: [defaultUsername], from their
  /// name (never the email), with a numeric suffix if that's taken. Runs on every login (cheap — one doc read when a username already exists) so it also
  /// backfills legacy accounts, not just brand-new ones. Onboarding calls
  /// setUsername directly when the rider picks their own handle, which
  /// makes this a no-op for them (username already set by the time this
  /// next runs).
  Future<void> _ensureUsername(User user) async {
    final email = user.email;
    if (email == null || email.isEmpty) return;
    final uid = user.uid;
    final existing = await _profiles.getProfile(uid);
    if (existing?.username != null) return;
    await _profiles.claimUsernameWithFallback(
        uid, defaultUsername(user.displayName));
  }

  Future<void> signIn(String email, String password) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      await _seedProfile();
      unawaited(AnalyticsService.instance.log(AnalyticsEvent.logIn,
          param: AnalyticsParam.method, value: 'email'));
    });
  }

  /// The verification link is sent by [completeEmailVerification], which
  /// app.dart runs on every sign-in, this one included.
  Future<void> register(String email, String password) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await _auth.createUserWithEmailAndPassword(
          email: email, password: password);
      await _seedProfile();
      unawaited(AnalyticsService.instance.log(AnalyticsEvent.signUp,
          param: AnalyticsParam.method, value: 'email'));
    });
  }

  /// Google sign-in — also creates the account on first use.
  Future<void> signInWithGoogle() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) return; // user dismissed the picker
      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      final cred = await _auth.signInWithCredential(credential);
      await _seedProfile();
      unawaited(AnalyticsService.instance.log(
          cred.additionalUserInfo?.isNewUser == true
              ? AnalyticsEvent.signUp
              : AnalyticsEvent.logIn,
          param: AnalyticsParam.method,
          value: 'google'));
    });
  }

  /// Find-by-email needs a verified address (firestore.rules, CrtiQue_Oct15
  /// N3). Runs on app start and sign-in for a rider whose email is not
  /// verified yet (email/password; Google arrives verified): sends the link
  /// once per account, and once they have clicked it (in a browser) refreshes
  /// the token the rules read and writes the lookup. Never throws.
  Future<void> completeEmailVerification() async {
    final user = _auth.currentUser;
    if (user == null || user.emailVerified || (user.email ?? '').isEmpty) {
      return;
    }
    try {
      await user.reload();
      final fresh = _auth.currentUser;
      if (fresh == null) return;
      if (!fresh.emailVerified) return await _sendVerificationOnce(fresh);
      await fresh.getIdToken(true);
      await _profiles.ensureProfile(fresh);
    } catch (e) {
      debugPrint('[auth] email verification step failed: $e');
    }
  }

  Future<void> _sendVerificationOnce(User user) async {
    final prefs = await SharedPreferences.getInstance();
    final key = 'email_verification_sent_${user.uid}';
    if (prefs.getBool(key) ?? false) return;
    await user.sendEmailVerification();
    await prefs.setBool(key, true);
  }

  Future<void> sendPasswordReset(String email) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
        () => _auth.sendPasswordResetEmail(email: email));
  }

  /// Claims @[username] for the signed-in rider. Lets [UsernameTakenException]/
  /// [InvalidUsernameException] propagate — unlike updateDisplayName, this
  /// one the UI needs to react to synchronously (show "that's taken," let
  /// the rider try another), not just log and move on.
  Future<void> claimUsername(String username) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return;
    await _profiles.setUsername(uid: uid, username: username);
  }

  /// Claims [username], or that plus a number when it is taken: for a handle
  /// the app suggested, which the rider can't be asked to fix.
  /// Returns the handle claimed.
  Future<String?> claimSuggestedUsername(String username) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return null;
    return _profiles.claimUsernameWithFallback(uid, username);
  }

  Future<void> updateDisplayName(String name) async {
    await _auth.currentUser?.updateDisplayName(name);
    await _auth.currentUser?.reload();
    final uid = _auth.currentUser?.uid;
    if (uid != null) {
      try {
        await _profiles.ensureProfile(_auth.currentUser!);
        // The nickname goes along so it stays in the search keys.
        final nickname = (await _profiles.getProfile(uid))?.nickname;
        await _profiles.updateProfile(
            uid: uid, displayName: name, nickname: nickname);
      } catch (e, st) {
        // Non-fatal: the profile syncs on next launch.
        reportSilently(e, st, where: 'auth.updateDisplayName');
      }
    }
  }

  /// Signs out and, on a device someone else may sign into next, makes sure
  /// nothing of this rider's is left behind to leak into the next account.
  ///
  /// issues §33.1/§33.10: this used to be a bare `_auth.signOut()`.
  /// Two gaps that closed:
  ///   - `GoogleSignIn().signOut()` — without it, a later `signInWithGoogle()`
  ///     on the same device could silently reauthenticate the account that
  ///     just signed out instead of showing the picker.
  ///   - The confidentiality gap itself is closed at the query layer, not
  ///     here: every "unsynced" query (`RideDao.getUnsynced`, the bikes/
  ///     maintenance queries in `SyncManager._performSync`) is now scoped to
  ///     `user_id`, so a sync started by whoever is signed in next can never
  ///     pick up rows this rider recorded but hadn't synced yet. Those rows
  ///     stay put — unsynced but no longer uploadable under a stranger's
  ///     account — until this rider signs back in on this device, at which
  ///     point they sync normally. Deliberately NOT wiping the local DB here:
  ///     that would destroy exactly the offline data durability the outbox/
  ///     local-first design exists for, on every ordinary sign-out.
  Future<void> signOut() async {
    if (_auth.currentUser != null && _beforeSignOut != null) {
      try {
        await _beforeSignOut().timeout(beforeSignOutTimeout);
      } on Exception catch (e) {
        debugPrint('signOut: pre-sign-out cleanup failed: $e');
      }
    }

    await _auth.signOut();
    try {
      await GoogleSignIn().signOut();
    } catch (_) {/* not signed in via Google, or already signed out */}
    state = const AsyncValue.data(null);
  }

  /// Re-proves the rider's identity so a sensitive operation such as
  /// [deleteAccount] is accepted after `requires-recent-login`
  /// (issues §101.A1). Uses the Google picker for Google accounts, otherwise
  /// the email [password]. Returns false when the rider dismissed the Google
  /// picker; throws [FirebaseAuthException] (e.g. `wrong-password`) on failure.
  Future<bool> reauthenticate({String? password}) async {
    final user = _auth.currentUser;
    if (user == null) return false;
    final providers = user.providerData.map((p) => p.providerId).toList();
    if (providers.contains('password')) {
      final email = user.email;
      if (email == null || password == null || password.isEmpty) {
        throw FirebaseAuthException(code: 'missing-password');
      }
      await user.reauthenticateWithCredential(
          EmailAuthProvider.credential(email: email, password: password));
      return true;
    }
    if (providers.contains('google.com')) {
      final googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) return false;
      final googleAuth = await googleUser.authentication;
      await user.reauthenticateWithCredential(GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      ));
      return true;
    }
    throw FirebaseAuthException(code: 'requires-recent-login');
  }

  /// Deletes the current rider's account:
  /// 1. What the rules let the owner delete in the cloud
  ///    ([beforeDeleteAccount] in [authNotifierProvider], including the live
  ///    share and the /r/ link)
  /// 2. Firebase Auth account
  /// 3. Local SQLite database records (rides, bikes, maintenance, etc.)
  /// 4. Google Sign-In session
  /// 5. Device caches: Firestore's offline cache ([afterDeleteAccount])
  ///
  /// The rest of the cloud data is deleted by hand on request (privacy.html
  /// §9; `functions/src/account-erasure.ts` needs the Blaze plan).
  ///
  /// Required by Apple App Store Review Guideline 5.1.1(v).
  ///
  /// issues §62 (follow-up audit): nothing may be destroyed unless
  /// `user.delete()` will be accepted. It throws `requires-recent-login` for
  /// an old session, so the session's age is checked before anything else.
  Future<void> deleteAccount() async {
    final user = _auth.currentUser;
    if (user == null) return;
    final uid = user.uid;

    state = const AsyncValue.loading();
    final result = await AsyncValue.guard(() async {
      // Both times come from the server, so a wrong phone clock can't matter.
      // Offline this throws, and nothing has been touched.
      final token = await user.getIdTokenResult(true);
      final signedInAt = token.authTime;
      final now = token.issuedAtTime;
      if (signedInAt == null ||
          now == null ||
          now.difference(signedInAt) > recentLoginWindow) {
        throw FirebaseAuthException(code: 'requires-recent-login');
      }

      try {
        await _beforeSignOut?.call().timeout(beforeSignOutTimeout);
      } catch (e, st) {
        reportSilently(e, st, where: 'auth.stopSharingBeforeDelete');
      }
      try {
        await _beforeDeleteAccount?.call(uid).timeout(cloudCleanupTimeout);
      } catch (e, st) {
        // What is left is deleted by hand on request.
        reportSilently(e, st, where: 'auth.beforeDeleteAccount');
      }

      // 1. Delete the Firebase Auth account.
      try {
        await user.delete();
      } on Object {
        // The cloud copy may already be gone (erased above): upload this
        // phone's data again in case the rider keeps the account.
        try {
          await DatabaseHelper.instance.requeueCloudUploads(uid);
          final prefs = await SharedPreferences.getInstance();
          await prefs.remove(MaintenanceSettingsSync.backfilledPrefKey(uid));
        } catch (e, st) {
          reportSilently(e, st, where: 'auth.requeueCloudUploads');
        }
        rethrow;
      }

      // 2. Only reached once the Auth account is actually gone: wipe local
      // SQLite data (no server auth dependency) and sign out of Google.
      try {
        await DatabaseHelper.instance.deleteUserData(uid);
      } catch (e, st) {
        // Non-fatal — the account is gone either way.
        reportSilently(e, st, where: 'auth.deleteUserData');
      }
      try {
        await GoogleSignIn().signOut();
      } catch (_) {/* not signed in via Google, or already signed out */}
      try {
        await _afterDeleteAccount?.call();
      } catch (e, st) {
        reportSilently(e, st, where: 'auth.afterDeleteAccount');
      }
    });
    state = result;

    // AsyncValue.guard captures a thrown error into `state` but does not
    // rethrow it. Every caller (e.g. settings_screen.dart) awaits this
    // method inside its own try/catch expecting a thrown exception on
    // failure — without this rethrow, a failed deletion silently looked
    // like success to the UI, which was the actual bug.
    if (result.hasError) {
      Error.throwWithStackTrace(result.error!, result.stackTrace!);
    }
  }
}

final authNotifierProvider =
    StateNotifierProvider<AuthNotifier, AsyncValue<void>>((ref) {
  return AuthNotifier(
    ref.watch(firebaseAuthProvider),
    beforeSignOut: () =>
        ref.read(rideRecordingProvider.notifier).stopLiveSharing(),
    beforeDeleteAccount: (uid) async {
      final db = ref.read(firestoreProvider);
      await PublicLiveLinkSetting.disable(uid: uid, firestore: db);
      await eraseAccountCloudData(db, uid,
          deleteSharedRide:
              ref.read(rideShareRepositoryProvider).deleteSharedRide);
    },
    afterDeleteAccount: () async {
      // Firestore's offline cache keeps the deleted account's docs (medical
      // card, rides) on the phone. clearPersistence needs a terminated
      // instance; the next Firestore call starts a fresh one.
      final db = ref.read(firestoreProvider);
      await db.terminate();
      await db.clearPersistence();
    },
  );
});
