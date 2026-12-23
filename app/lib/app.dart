import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'core/cloud/sync_manager.dart';
import 'core/i18n/locale_provider.dart';
import 'core/router/app_router.dart';
import 'core/services/app_check_gate.dart';
import 'core/services/app_update_gate.dart';
import 'core/services/auto_tracking_service.dart';
import 'core/services/home_widget_service.dart';
import 'core/services/notification_service.dart';
import 'core/utils/error_reporter.dart';
import 'features/ride/presentation/widgets/voice_coach_listener.dart';
import 'features/maintenance/data/services/maintenance_alerts.dart';
import 'features/ride/data/repositories/auto_ride_reconciler_service.dart';
import 'features/ride/data/repositories/elevation_backfill.dart';
import 'features/ride/data/repositories/ride_max_speed_heal.dart';
import 'features/stats/presentation/providers/rider_stats_provider.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_style_provider.dart';
import 'features/auth/presentation/providers/auth_provider.dart';
import 'features/garage/domain/entities/bike_entity.dart';
import 'features/garage/presentation/providers/garage_provider.dart';
import 'features/poi_directory/presentation/providers/places_provider.dart';
import 'features/ride/presentation/providers/auto_tracking_provider.dart';
import 'features/ride/presentation/providers/ride_recording_provider.dart';
import 'features/social/presentation/providers/group_ride_providers.dart';
import 'features/stats/presentation/providers/badge_sync_provider.dart';
import 'l10n/app_localizations.dart';
import 'shared/widgets/android_nav_bar_inset.dart';
import 'shared/widgets/keyboard_dismiss_wrapper.dart';
import 'shared/widgets/root_messenger.dart';
import 'shared/widgets/sideload_blocked_screen.dart';
import 'shared/widgets/update_required_screen.dart';
import 'features/social/presentation/follow_link_listener.dart';
import 'core/i18n/l10n_context.dart';
import 'core/theme/app_theme_context.dart';

class ThrottleIQApp extends ConsumerStatefulWidget {
  const ThrottleIQApp({super.key});

  @override
  ConsumerState<ThrottleIQApp> createState() => _ThrottleIQAppState();
}

class _ThrottleIQAppState extends ConsumerState<ThrottleIQApp>
    with WidgetsBindingObserver {
  StreamSubscription<ServiceStatus>? _locationServiceSub;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    // Tapping a ride-confirmation notification should land on that ride, so
    // the rider can say which bike it was. Registered once, here, for the same
    // reason as the widget handler below.
    NotificationService.instance.onConfirmRideTapped = (rideId) {
      if (!mounted) return;
      ref.read(routerProvider).go('/ride/summary/$rideId');
    };
    NotificationService.instance.onMaintenanceTapped = (bikeId) {
      if (!mounted) return;
      ref.read(routerProvider).go('/home/maintenance?bikeId=$bikeId');
    };
    // Cold start: anything that fell due while the app was closed, and a
    // maintenance alert that launched the app opens its bike's page.
    MaintenanceAlerts.instance.scheduleEvaluate();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => NotificationService.instance.handleMaintenanceLaunchTap(),
    );
    // Tapping the home-screen "Start ride" widget should land on Record, not
    // just wherever the app happened to be. Registered here rather than in
    // main() because it needs the router, and once (not per rebuild) because
    // the underlying stream would otherwise gain a listener on every frame.
    //
    // Navigating only — it does NOT auto-start recording. Starting a ride
    // without the rider confirming would be a surprising thing for a
    // home-screen tap to do, and the Record screen's slide-to-start gesture
    // exists precisely to make that deliberate.
    HomeWidgetService.instance.registerStartRideHandler(() {
      if (!mounted) return;
      ref.read(routerProvider).go('/home/record');
    });
    // Tapping the "Start Auto-Tracking" widget lands on Settings, where the
    // switch (and, if it fails, the reason why) lives — see
    // AutoTrackingWidgetProvider's doc comment for why this doesn't just flip
    // the switch itself: enabling it needs to survive a location-permission
    // prompt and a possible failure, neither of which has anywhere to surface
    // from a bare launch intent.
    HomeWidgetService.instance.registerAutoTrackingHandler(() {
      if (!mounted) return;
      openSettingsOverHome(ref.read(routerProvider));
    });
    // "Log fuel" widget: straight to the add-fill-up form for the active
    // bike (the garage may still be loading on a cold start, hence the await).
    HomeWidgetService.instance.registerFuelLogHandler(() async {
      final bikeId = await _preferredBikeId();
      if (!mounted) return;
      ref.read(routerProvider).go(
            bikeId == null
                ? '/home/maintenance'
                : '/home/maintenance/fuel/add?bikeId=$bikeId',
          );
    });
    HomeWidgetService.instance.registerFuelHistoryHandler(() async {
      final bikeId = await _preferredBikeId();
      if (!mounted) return;
      ref.read(routerProvider).go(
            bikeId == null
                ? '/home/maintenance'
                : '/home/maintenance/fuel?bikeId=$bikeId',
          );
    });
    HomeWidgetService.instance.registerStatsHandler(() {
      if (!mounted) return;
      ref.read(routerProvider).go('/home/stats');
    });
    HomeWidgetService.instance.registerAnalyticsHandler(() {
      if (!mounted) return;
      ref.read(routerProvider).go('/home/stats?tab=analytics');
    });
    HomeWidgetService.instance.registerMaintenanceHandler(() async {
      final bikeId = await _preferredBikeId();
      if (!mounted) return;
      ref.read(routerProvider).go(
            bikeId == null
                ? '/home/maintenance'
                : '/home/maintenance?bikeId=$bikeId',
          );
    });
    // Follow links (QR scanned with the system camera, or the web fallback
    // page's hand-off): follow the rider, then open the People tab — or
    // stash it until sign-in. Started here, early, so a link that cold-starts
    // the app isn't missed.
    unawaited(ref.read(followLinkListenerProvider).start());

    // Watches the OS location-service toggle. When the rider turns GPS back on
    // after launching the app with it off, all location-dependent providers
    // that entered an error state need to be reset so they retry immediately —
    // otherwise the rider must force-quit and reopen the app.
    //
    // We guard on ServiceStatus.enabled only (not disabled): disabling while
    // the app is open is handled per-screen already (geolocator stream errors),
    // and we don't want to fire redundant invalidations on every status change.
    _locationServiceSub = Geolocator.getServiceStatusStream().listen(
      (status) {
        if (status == ServiceStatus.enabled && mounted) {
          unawaited(_invalidateLocationProviders());
        }
      },
      // A platform error on this stream was otherwise uncaught and reported
      // as fatal through PlatformDispatcher.onError (issues §101.C9).
      onError: (Object e) =>
          debugPrint('[app] location service status stream error: $e'),
    );
  }

  Future<String?> _preferredBikeId() async {
    final bikes = await ref
        .read(garageProvider.future)
        .catchError((Object _) => <BikeEntity>[]);
    return (bikes.where((b) => b.isActive).firstOrNull ?? bikes.firstOrNull)
        ?.id;
  }

  /// Re-runs the GPS-dependent providers, so a failed or old position recovers
  /// without a restart. See [shouldRefetchPosition] for when the fix itself is
  /// fetched again.
  Future<void> _invalidateLocationProviders() async {
    ref.invalidate(nearbyPlacesProvider);
    ref.invalidate(autoTrackingEnabledProvider);
    // Nobody has asked for a position yet: don't start now.
    if (!ref.exists(currentPositionProvider)) return;
    try {
      final permission = await Geolocator.checkPermission();
      if (!mounted) return;
      final position = ref.read(currentPositionProvider);
      if (shouldRefetchPosition(position, permission, DateTime.now())) {
        ref.invalidate(currentPositionProvider);
      }
    } catch (e, st) {
      reportSilently(e, st, where: 'app.refetchPosition');
    }
  }

  @override
  void dispose() {
    _locationServiceSub?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// Rides detected while the app was closed are rebuilt the moment it comes
  /// back to the foreground, not only at cold start.
  ///
  /// The common shape is: rider parks, opens the app a minute later to check
  /// something — the process was never killed, so a launch-only hook would sit
  /// on the finished journey until the next cold start, which on a phone that
  /// keeps apps alive could be days.
  @override
  void didChangeAppLifecycleState(AppLifecycleState appState) {
    ref.read(syncManagerProvider).appVisible =
        appState == AppLifecycleState.resumed;
    if (appState != AppLifecycleState.resumed) return;
    unawaited(_reconcileDetectedRides());
    // A ride saved just before MIUI froze the app must not wait for the
    // 5-minute timer, which may never fire (critique oct27 #6).
    unawaited(ref.read(syncManagerProvider).syncOnResume());
    // Calendar-driven items (brake fluid age, tax token) fall due without a
    // ride, so the check runs on every return to the app too.
    MaintenanceAlerts.instance.scheduleEvaluate();
    // A rider who left to revoke (or grant) location permission from OS
    // Settings and comes straight back should see the Settings switch
    // reflect that immediately, not only after they next toggle it — see
    // AutoTrackingNotifier.build for the actual re-check this triggers.
    ref.invalidate(autoTrackingEnabledProvider);
    // Also reset location-dependent providers so the Places tab and any other
    // GPS feature recovers without a restart after the rider enables location.
    unawaited(_invalidateLocationProviders());
  }

  Future<void> _reconcileDetectedRides() async {
    if (!await AutoTrackingService.isEnabled()) return;
    if (!mounted) return;
    await ref.read(autoRideReconcilerServiceProvider).reconcilePending();
  }

  @override
  Widget build(BuildContext context) {
    try {
      // Cloud sync lifecycle: start on login, stop on logout. SyncManager itself
      // no-ops when signed out, so starting is safe; stopping avoids idle timers.
      //
      // authStateProvider is `userChanges()`, which also fires on token
      // refreshes and profile reloads. Acting only on a change of uid keeps
      // those from re-running restore and re-prompting the auto-tracking
      // permission dialogs, and an error emission no longer stops sync
      // (issues §101.C5).
      ref.listen(authStateProvider, (prev, next) {
        final effect = authSideEffect(
          prev?.valueOrNull?.uid,
          next.valueOrNull?.uid,
          isError: next.hasError,
        );
        if (effect == AuthSideEffect.none) return;
        final sync = ref.read(syncManagerProvider);
        // The home-screen widgets follow the account at once: placeholders on
        // sign-out, never the previous rider's numbers.
        unawaited(HomeWidgetService.instance.refreshFromLocalData());
        if (effect == AuthSideEffect.signedIn) {
          // A new Google account already has a display name, so the router's
          // onboarding redirect never fires for it. Only on a sign-in made
          // just now (prev is a resolved "signed out"), not a restored one.
          final user = next.valueOrNull!;
          if (prev != null &&
              prev.hasValue &&
              prev.value == null &&
              isNewGoogleAccount(
                user.providerData.map((p) => p.providerId),
                user.metadata.creationTime,
                user.metadata.lastSignInTime,
              )) {
            ref.read(routerProvider).go('/auth/onboarding');
          }
          sync.startAutoSync();
          // Pick up any ride that was still recording when the app last went
          // away (swiped out of recents, killed process — no chance to call
          // stopRide()). It comes back *paused*, for the rider to resume,
          // end, or discard; see
          // RideRecordingNotifier.restoreInterruptedRide. Only meaningful
          // once signed in, since it touches the per-user local ride DB.
          unawaited(
            ref
                .read(rideRecordingProvider.notifier)
                .restoreInterruptedRide()
                .catchError(
                  (Object e) =>
                      debugPrint('[app] restoreInterruptedRide failed: $e'),
                ),
          );
          // Auto-tracking is per-rider: it needs a uid to attribute detected
          // rides to, and reconciling before sign-in would have nothing to
          // attach them to. Both no-op unless the rider has opted in.
          //
          // The owner is saved before the service starts so its very first
          // detection is stamped with this rider (grill §1.4.2).
          final uid = next.valueOrNull!.uid;
          unawaited(
            AutoTrackingService.setOwner(uid)
                .then((_) => AutoTrackingService.instance.start())
                .catchError((Object e) {
              debugPrint('[app] auto-tracking start failed: $e');
              return false;
            }),
          );
          unawaited(_reconcileDetectedRides());
          // One-time self-count into stats/badges for riders and badges
          // from before the client-side counters (BadgeStatsCounter). A
          // no-op once done; never throws.
          unawaited(ref.read(badgeStatsCounterProvider).selfCount(uid));
          // Email/password riders: the verification link, then the email
          // lookup once verified. A no-op for verified riders; never throws.
          unawaited(
            ref.read(authNotifierProvider.notifier).completeEmailVerification(),
          );
          // Archived bikes older than three months are deleted for good. No
          // scheduled functions on Spark, so this is where it happens.
          unawaited(
            ref.read(bikeArchiveServiceProvider).purgeExpired(uid).then((n) {
              if (n > 0) ref.invalidate(garageProvider);
            }),
          );
          // Elevation for rides recorded before schema v26, from their
          // stored points. Once per app start, in small batches.
          unawaited(
            ElevationBackfill.runOncePerStart().then((n) {
              if (n > 0) ref.invalidate(riderStatsProvider);
            }),
          );
          // Lower any stored ride max speed that cannot come from its saved
          // points (#259), once per heal version.
          unawaited(
            RideMaxSpeedHeal.runOncePerStart().then((n) {
              if (n > 0) {
                ref.invalidate(riderStatsProvider);
                ref.invalidate(rideHistoryProvider);
              }
            }),
          );
        } else {
          sync.stopAutoSync();
          // Signed out or account deleted: cancel this rider's scheduled
          // reminders now, not at the next app resume.
          MaintenanceAlerts.instance.scheduleEvaluate();
          // Stop first, then forget the owner, so nothing detected in between
          // can be stamped with the rider who just signed out.
          unawaited(
            AutoTrackingService.instance
                .stop()
                .then((_) => AutoTrackingService.setOwner(null))
                .catchError(
                  (Object e) =>
                      debugPrint('[app] auto-tracking stop failed: $e'),
                ),
          );
        }
      });

      // Ends/leaves the rider's group rides when their recording ends, and
      // heartbeats the ones they created while it runs — see
      // groupRideLifecycleProvider. Watched here so it's alive on every
      // screen, not only the group map.
      ref.watch(groupRideLifecycleProvider);

      // Pushes the active palette to the home-screen widgets on every
      // appearance change, so they follow the app's color theme.
      ref.watch(homeWidgetThemeSyncProvider);

      final router = ref.watch(routerProvider);
      // Forced update: true only once config/app.minBuild says this build is
      // too old. Loading and errors leave the app usable.
      final updateRequired =
          ref.watch(updateRequiredProvider).valueOrNull ?? false;
      // Android sideload rejected by App Check: only an explicit attestation
      // failure blocks; loading, errors and network problems never do.
      // "Try demo mode" on that screen lets the rider through to the tour only.
      final sideloadBlocked =
          (ref.watch(sideloadBlockedProvider).valueOrNull ?? false) &&
              !ref.watch(sideloadDemoProvider);
      ref.listen<bool>(sideloadDemoProvider, (_, demo) {
        if (demo) router.go('/auth/onboarding?demo=1');
      });
      final appearance = ref.watch(appearanceProvider);
      // null = follow the device language, resolved against supportedLocales.
      final locale = ref.watch(appLocaleProvider);
      return MaterialApp.router(
        title: 'ThrottleIQ',
        theme: AppTheme.build(appearance),
        // MaterialApp would otherwise tween the old theme into the new one
        // over 200ms, rebuilding every widget that reads a token on every
        // frame of it — the whole navigator stack, on a phone that may already
        // be struggling. One rebuild, instantly, is what riders had before.
        themeAnimationDuration: Duration.zero,
        debugShowCheckedModeBanner: false,
        // Neither an appearance nor a language change remounts anything:
        // tokens are read through the theme (`context.palette`) and strings
        // through Localizations, and each rebuilds only its own dependents.
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en'), Locale('bn')],
        routerConfig: router,
        scaffoldMessengerKey: rootScaffoldMessengerKey,
        builder: (context, child) => _ClampedTextScale(
          child: VoiceCoachListener(
            child: KeyboardDismissWrapper(
              child: AndroidNavBarInset(
                color: context.palette.surface,
                child: sideloadBlocked
                    ? const SideloadBlockedScreen()
                    : updateRequired
                        ? const UpdateRequiredScreen()
                        : child ?? const SizedBox.shrink(),
              ),
            ),
          ),
        ),
      );
    } catch (e) {
      debugPrint('App initialization error: $e');
      return AppInitErrorScreen(error: e);
    }
  }
}

/// What a change on the auth stream should trigger (issues §101.C5).
enum AuthSideEffect { none, signedIn, signedOut }

/// Sign-in/sign-out side effects run only when the signed-in uid actually
/// changes. A token refresh or profile reload (same uid) and an error
/// emission do nothing.
@visibleForTesting
AuthSideEffect authSideEffect(
  String? prevUid,
  String? nextUid, {
  bool isError = false,
}) {
  if (isError || prevUid == nextUid) return AuthSideEffect.none;
  return nextUid != null ? AuthSideEffect.signedIn : AuthSideEffect.signedOut;
}

/// Whether a Google sign-in just created the account: Firebase stamps both
/// times together then. Server times, so the phone's clock doesn't matter.
@visibleForTesting
bool isNewGoogleAccount(
  Iterable<String> providerIds,
  DateTime? createdAt,
  DateTime? lastSignInAt,
) =>
    providerIds.contains('google.com') &&
    createdAt != null &&
    lastSignInAt != null &&
    lastSignInAt.difference(createdAt).abs() < const Duration(minutes: 1);

/// Whether a resume (or GPS coming back on) should fetch the position again.
/// Never without permission: the provider would prompt, and the prompt itself
/// pauses and resumes the app. A recent fix is kept, so coming back from the
/// camera doesn't move the pin on Add Place.
@visibleForTesting
bool shouldRefetchPosition(
  AsyncValue<Position> position,
  LocationPermission permission,
  DateTime now,
) {
  if (position.isLoading) return false;
  if (permission != LocationPermission.whileInUse &&
      permission != LocationPermission.always) {
    return false;
  }
  return position.hasError ||
      now.difference(position.requireValue.timestamp) >
          const Duration(minutes: 10);
}

/// `/settings` sits outside the tab shell: opened with `go` it is the only
/// page, with no way back. So it goes on top of home.
@visibleForTesting
void openSettingsOverHome(GoRouter router) {
  router.go('/home/record');
  // Signed out, the redirect lands on login instead: nothing to add there.
  final path = router.routerDelegate.currentConfiguration.uri.path;
  if (path.startsWith('/home')) unawaited(router.push('/settings'));
}

/// Fallback shown when building the app itself throws. Brings its own
/// localizations: it sits above the main MaterialApp, so `context.l10n`
/// from the app's own context had no Localizations ancestor and threw,
/// and the fallback never showed (issues §101.C9).
class AppInitErrorScreen extends StatelessWidget {
  const AppInitErrorScreen({super.key, required this.error});

  final Object error;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: const [Locale('en'), Locale('bn')],
      builder: (context, child) =>
          KeyboardDismissWrapper(child: child ?? const SizedBox.shrink()),
      home: Builder(
        builder: (ctx) => Scaffold(
          body: Center(child: Text(ctx.l10n.errorWithDetail(error))),
        ),
      ),
    );
  }
}

/// Caps how far the OS text-size setting can enlarge the app's type.
///
/// Flutter already scales a hardcoded `fontSize` by `MediaQuery.textScaler`,
/// so text *does* grow — but this app has ~535 hardcoded sizes and a lot of
/// fixed-height rows, chips and cockpit tiles, and at the 2.0x+ the platform
/// allows those overflow rather than reflow (issues §83.22).
///
/// 1.3x is the compromise: it is a real, usable enlargement for the rider who
/// needs it, and it is inside what the existing layouts absorb. The floor is
/// there because a scale below 1.0 makes safety-critical cockpit numbers
/// smaller than they were designed to be read at, at speed.
///
/// This is a stopgap, not accessibility support. The layouts should be made
/// scale-tolerant so the clamp can be raised or dropped.
class _ClampedTextScale extends StatelessWidget {
  const _ClampedTextScale({required this.child});

  final Widget child;

  static const _minScale = 1.0;
  static const _maxScale = 1.3;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    return MediaQuery(
      data: media.copyWith(
        textScaler: media.textScaler.clamp(
          minScaleFactor: _minScale,
          maxScaleFactor: _maxScale,
        ),
      ),
      child: child,
    );
  }
}
