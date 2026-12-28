import 'dart:async';
import 'dart:io';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter_activity_recognition/flutter_activity_recognition.dart'
    as ar;
import 'package:flutter_foreground_task/flutter_foreground_task.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../../features/ride/data/repositories/daily_ride_summary_repository.dart';
import '../constants/ride_prefs_keys.dart';
import '../constants/sensor_constants.dart';
import '../database/daos/auto_detection_dao.dart';
import '../database/daos/ride_point_dao.dart';
import '../i18n/l10n_lookup.dart';
import 'notification_service.dart';

const _serviceId = 1000;
// The drawable is named in AndroidManifest.xml; without it the plugin shows
// the launcher icon, which the status bar draws as a blank square.
const _notificationIcon =
    NotificationIcon(metaDataName: 'com.bft.throttleiq.notification_icon');
const _channelId = 'auto_tracking';

/// Entry point for the foreground-service isolate.
///
/// **Must be a top-level function annotated `@pragma('vm:entry-point')`** —
/// the tree-shaker has no way to see that the platform side calls this, and
/// without the annotation it is removed from release builds, producing an
/// auto-tracker that works perfectly in debug and never fires in production.
@pragma('vm:entry-point')
void autoTrackingTaskCallback() {
  FlutterForegroundTask.setTaskHandler(_AutoTrackingTaskHandler());
}

/// Runs for as long as the foreground service is alive — which, on Android,
/// is until [AutoTrackingService.stop] is called, independent of whether the
/// app's own UI is open, backgrounded, or swiped from recents.
///
/// The same service hosts a manual ride (critique B5): see
/// [AutoTrackingService.beginManualRide]. The UI isolate still records the
/// ride; this handler watches its heartbeat and, if the UI goes away
/// mid-ride, keeps storing fixes for the ride itself ([_watchManualRide]).
///
/// Unlike the paid `flutter_background_geolocation` plugin this replaces,
/// there is only **one** handler, not a UI-isolate/headless-isolate pair: the
/// task handler isolate is the single place activity events and location
/// fixes are ever processed, whether or not the app is in the foreground. See
/// [AutoTrackingService]'s doc comment for the rest of the shape.
class _AutoTrackingTaskHandler extends TaskHandler {
  final _dao = AutoDetectionDao();
  StreamSubscription<ar.Activity>? _activitySub;
  StreamSubscription<Position>? _positionSub;
  Timer? _stillnessTimer;
  var _moving = false;

  /// When the manual-recording marker was last checked from the fix path.
  /// Throttled: fixes arrive every couple of seconds at speed, and a prefs
  /// `reload()` per fix is wasted work for a rule that tolerates seconds.
  DateTime? _lastManualCheck;
  static const _manualCheckInterval = Duration(seconds: 15);

  // Hosting a manual ride (B5).
  var _starter = TaskStarter.developer;
  String? _hostedRideId;
  DateTime _hostedSince = DateTime.now();
  DateTime? _lastUiBeat;
  Timer? _hostWatchdog;
  StreamSubscription<Position>? _takeoverSub;
  var _stoppedNotified = false;
  DateTime _lastMoveAt = DateTime.now();

  @override
  Future<void> onStart(DateTime timestamp, TaskStarter starter) async {
    // Plugins are not registered automatically in every background-isolate
    // context. Without this, the first sqflite/geolocator call can throw
    // MissingPluginException and the whole detection is silently lost — see
    // the equivalent guard the previous (paid-plugin) implementation carried,
    // preserved here out of caution even though flutter_foreground_task's own
    // FlutterEngine is expected to register plugins itself.
    DartPluginRegistrant.ensureInitialized();
    _starter = starter;
    _hostWatchdog = Timer.periodic(AutoTrackingService.uiBeatTimeout ~/ 2,
        (_) => unawaited(_watchManualRide()));
    // Started only to host a manual ride: no activity watching for a rider
    // who never turned auto-tracking on.
    final prefs = await SharedPreferences.getInstance();
    await prefs.reload();
    if (!(prefs.getBool(AutoTrackingService.prefsEnabled) ?? false)) return;
    _activitySub = ar.FlutterActivityRecognition.instance.activityStream
        .listen(_onActivity);
  }

  @override
  void onReceiveData(Object data) {
    if (data != AutoTrackingService.uiBeatMessage) return;
    _lastUiBeat = DateTime.now();
    // The UI is recording again, so it owns the fixes.
    unawaited(_stopTakeover());
  }

  /// Runs every few seconds. While a manual ride is hosted and the UI's
  /// heartbeat has stopped (the UI engine was destroyed: swiped from
  /// recents, or the process was killed and this service restarted), either
  /// keeps the ride recording here or, when this service can't get location
  /// on its own, tells the rider and stops.
  Future<void> _watchManualRide() async {
    try {
      final rideId = await AutoTrackingService.hostedManualRideId();
      if (rideId != _hostedRideId) {
        _hostedRideId = rideId;
        _hostedSince = DateTime.now();
        _stoppedNotified = false;
      }
      if (rideId == null) {
        await _stopTakeover();
        return;
      }
      if (_stoppedNotified) return;
      if (_takeoverSub != null) {
        // §109.1: nobody is riding any more; leave the ride for restore.
        if (AutoTrackingService.takeoverIdle(
            now: DateTime.now(), lastMoveAt: _lastMoveAt)) {
          _stoppedNotified = true;
          await _stopTakeover();
          await NotificationService.instance
              .showRecordingStopped(openToFinish: true);
          await FlutterForegroundTask.stopService();
        }
        return;
      }
      if (!AutoTrackingService.uiGone(
          now: DateTime.now(),
          hostedSince: _hostedSince,
          lastUiBeat: _lastUiBeat)) {
        return;
      }
      // A key left behind by a ride that has ended (its recorder marker is
      // gone) must not stop the auto-tracker.
      if (!await AutoTrackingService.isManualRecordingActive()) {
        await FlutterForegroundTask.removeData(
            key: AutoTrackingService.manualRideKey);
        return;
      }
      if (AutoTrackingService.canRecordWithoutUi(
          startedBySystem: _starter == TaskStarter.system,
          permission: await Geolocator.checkPermission())) {
        await _startTakeover(rideId);
      } else {
        _stoppedNotified = true;
        await NotificationService.instance.showRecordingStopped();
        // The marker stays set, so the next launch restores the ride paused.
        await FlutterForegroundTask.stopService();
      }
    } catch (e) {
      debugPrint('[ride-service] watchdog failed: $e');
    }
  }

  /// Stores the hosted ride's fixes straight to `ride_points`, the rows a
  /// restore rebuilds the ride from, and advances the restore's ride clock.
  Future<void> _startTakeover(String rideId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.reload();
    final baseSeconds = prefs.getInt(RidePrefsKeys.elapsedSeconds) ?? 0;
    // shortcut: the clock resumes from the UI's last heartbeat; after a
    // process kill the dead time before this restart is not counted.
    // Upgrade if restarted rides show short durations.
    final clockFrom = _lastUiBeat ?? _hostedSince;
    final points = RidePointDao();
    _lastMoveAt = DateTime.now();
    debugPrint('[ride-service] UI gone, recording ride $rideId here');
    _takeoverSub = Geolocator.getPositionStream(
      locationSettings: AndroidSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 5,
        intervalDuration: const Duration(seconds: 1),
      ),
    ).listen(
      (position) => unawaited(AutoTrackingService.guardedFix(() async {
        final row = AutoTrackingService.takeoverPointRow(rideId, position);
        if (row == null) return;
        if (position.speed.isFinite && position.speed >= 1) {
          _lastMoveAt = DateTime.now();
        }
        // §109.2: the recorder may be writing too if the UI beat failed.
        if (!AutoTrackingService.takeoverPointWanted(
            position.timestamp, await points.latestTimestamp(rideId))) {
          return;
        }
        await points.insert(row);
        await prefs.setInt(RidePrefsKeys.elapsedSeconds,
            baseSeconds + DateTime.now().difference(clockFrom).inSeconds);
      })),
      onError: (Object e) => debugPrint('[ride-service] position error $e'),
    );
  }

  Future<void> _stopTakeover() async {
    final sub = _takeoverSub;
    _takeoverSub = null;
    await sub?.cancel();
  }

  /// A ride-shaped activity report from the platform classifier.
  ///
  /// `ON_BICYCLE` is treated the same as `IN_VEHICLE`: Google's and Apple's
  /// classifiers routinely mistake a motorcycle for a bicycle at low speed
  /// (both are two-wheeled, non-pedestrian, engine noise aside — neither
  /// classifier listens for engine noise), so excluding it would just move
  /// the false-negative rate rather than remove it.
  static bool _isVehicleLike(ar.ActivityType type) =>
      type == ar.ActivityType.IN_VEHICLE || type == ar.ActivityType.ON_BICYCLE;

  void _onActivity(ar.Activity activity) {
    // LOW confidence is closer to noise than signal for a binary
    // moving/not-moving decision — better to miss a brief flicker than open
    // (or close) a detection on a guess the classifier itself doesn't trust.
    if (activity.confidence == ar.ActivityConfidence.LOW) return;

    if (_isVehicleLike(activity.type)) {
      _stillnessTimer?.cancel();
      _stillnessTimer = null;
      if (_moving) return;
      _moving = true;
      unawaited(_maybeBegin());
    } else if (_moving && _stillnessTimer == null) {
      // Five minutes of non-vehicle activity before declaring the journey
      // over — matches the paid plugin's stopTimeout, tuned against Dhaka
      // traffic specifically: a long signal or a level crossing routinely
      // exceeds two minutes, and splitting one commute into three "rides" is
      // worse than a slightly late stop.
      _stillnessTimer = Timer(AutoTrackingService.stillnessTimeout, () {
        _stillnessTimer = null;
        _moving = false;
        unawaited(_positionSub?.cancel());
        _positionSub = null;
        unawaited(AutoTrackingService.endDetection(_dao));
      });
    }
  }

  /// Opens a detection and starts collecting fixes, unless the rider has
  /// restricted auto-tracking to an active-hours window and the current time
  /// falls outside it.
  ///
  /// **Reduced fidelity vs the paid plugin, by design-for-now:** the old
  /// implementation pushed the schedule into the OS's own scheduler, which
  /// stopped GPS entirely outside the window. This reads the window fresh out
  /// of `SharedPreferences` (with `reload()` — this isolate's cached copy can
  /// otherwise miss an edit made from the Settings screen's isolate) at the
  /// moment a candidate trip starts, and only gates *starting* a detection.
  /// A trip already in progress when the window ends is left to finish rather
  /// than cut off mid-journey — simpler, and arguably the more honest
  /// behaviour, but it does mean a rider who starts riding one minute before
  /// their window closes keeps getting tracked past it.
  Future<void> _maybeBegin() async {
    // Guarded (issues §101.C7): `_moving` is already true when this runs, so
    // an unhandled throw (prefs reload, SQLite in beginDetection) left it
    // stuck and every later vehicle report was ignored — the whole trip
    // lost. Clearing it lets the next IN_VEHICLE report retry.
    try {
      if (!await _withinScheduleWindow()) {
        _moving = false;
        return;
      }
      final opened = await AutoTrackingService.beginDetection(
        _dao,
        AutoTriggerSource.activityRecognition,
        userId: await AutoTrackingService.readOwner(),
      );
      if (!opened) {
        // A manual ride is being recorded (§90.C3). Not moving as far as
        // this handler is concerned, so the next vehicle report after that
        // ride ends gets a fresh chance to open a detection.
        _moving = false;
        return;
      }
      _startPositionStream();
    } catch (e) {
      _moving = false;
      debugPrint('[auto-tracking] begin detection failed: $e');
    }
  }

  Future<bool> _withinScheduleWindow() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.reload();
    if (!(prefs.getBool(AutoTrackingService.prefsScheduleEnabled) ?? false)) {
      return true;
    }
    final startMin =
        prefs.getInt(AutoTrackingService.prefsScheduleStartMin) ?? 7 * 60;
    final endMin =
        prefs.getInt(AutoTrackingService.prefsScheduleEndMin) ?? 22 * 60;
    final nowMin = DateTime.now().hour * 60 + DateTime.now().minute;
    return nowMin >= startMin && nowMin < endMin;
  }

  /// HIGH rather than NAVIGATION/bestForNavigation: nobody is watching a live
  /// readout on an auto-tracked ride, and the post-hoc polyline is
  /// indistinguishable. Same reasoning as the auto GPS profile in
  /// `ride_recording_provider.dart`. No `AndroidSettings.
  /// foregroundNotificationConfig` here — the task handler running at all
  /// *is* this app's active foreground service (the "Watching for rides"
  /// notification from [AutoTrackingService.start]), which is what lets
  /// Android grant background location in the first place; a second, nested
  /// foreground-service request from geolocator would be redundant at best
  /// and a duplicate notification at worst.
  void _startPositionStream() {
    final settings = Platform.isIOS
        ? AppleSettings(
            accuracy: LocationAccuracy.high,
            distanceFilter: 20,
            activityType: ActivityType.automotiveNavigation,
            pauseLocationUpdatesAutomatically: false,
            showBackgroundLocationIndicator: false,
            allowBackgroundLocationUpdates: true,
          )
        : const LocationSettings(
            accuracy: LocationAccuracy.high,
            distanceFilter: 20,
          );
    _positionSub =
        Geolocator.getPositionStream(locationSettings: settings).listen(
      (position) =>
          unawaited(AutoTrackingService.guardedFix(() => _onFix(position))),
      onError: (Object error) =>
          debugPrint('[auto-tracking] position error $error'),
    );
  }

  Future<void> _onFix(Position position) async {
    final now = DateTime.now();
    if (_lastManualCheck == null ||
        now.difference(_lastManualCheck!) >= _manualCheckInterval) {
      _lastManualCheck = now;
      if (await AutoTrackingService.isManualRecordingActive()) {
        await _suspendForManualRide();
        return;
      }
    }
    await AutoTrackingService.recordFix(_dao, position);
  }

  /// The rider started recording by hand while a detection was open (the
  /// common shape: auto-tracking notices the bike moving, then the rider
  /// opens the app and taps Start). Before this, `beginDetection` only gated
  /// *opening* a detection, so an already-open one kept collecting fixes for
  /// the whole manual ride — a duplicate journey in the background.
  ///
  /// Closes the detection where it is (the stretch before Start is real,
  /// unrecorded riding; the daily summary folds it into the manual ride it
  /// touches) and turns GPS off. The next vehicle report after the manual
  /// ride ends opens a fresh detection.
  Future<void> _suspendForManualRide() async {
    _stillnessTimer?.cancel();
    _stillnessTimer = null;
    _moving = false;
    final sub = _positionSub;
    _positionSub = null;
    await sub?.cancel();
    await AutoTrackingService.endDetection(_dao);
  }

  @override
  void onRepeatEvent(DateTime timestamp) {
    // Activity and location both arrive as pushed stream events; nothing here
    // polls a sensor. The once-a-minute tick (which
    // ForegroundTaskOptions.eventAction requires anyway) is used only for
    // two cheap checks.
    unawaited(_onTick());
  }

  Future<void> _onTick() async {
    try {
      // Backstop for the throttled check in [_onFix]: a manual ride that
      // started while the bike sits still produces no fixes to check on.
      if (_positionSub != null &&
          await AutoTrackingService.isManualRecordingActive()) {
        await _suspendForManualRide();
      }
      // Hosting a manual ride only: auto-tracking is off.
      if (_activitySub == null) return;
      // End-of-day summary notification, once per day after 9pm. Silent on
      // a day with no rides; see DailyRideSummaryRepository.
      final uid = await AutoTrackingService.readOwner();
      if (uid != null) {
        await DailyRideSummaryRepository().showEndOfDayIfDue(uid);
        // Retention (issues §93.2): once a day, drop old summarized fixes.
        await DailyRideSummaryRepository().purgeOldFixesIfDue();
      }
    } catch (e) {
      debugPrint('[auto-tracking] tick failed: $e');
    }
  }

  @override
  Future<void> onDestroy(DateTime timestamp, bool isTimeout) async {
    // The service going away is not the same as the journey ending — unlike
    // TERMINATE in the old plugin, this can happen mid-ride (OS memory
    // pressure, `allowAutoRestart` losing the race). Deliberately does NOT
    // close an open detection here: every fix already on disk survives (see
    // AutoDetectionDao.appendFix), and a detection left `recording` is closed
    // by `closeStaleRecordingDetections()` at next launch, dated to its last
    // real fix rather than to whenever the app happens to reopen.
    await _activitySub?.cancel();
    await _positionSub?.cancel();
    _stillnessTimer?.cancel();
    _hostWatchdog?.cancel();
    await _stopTakeover();
  }
}

/// Configures and owns background ride detection.
///
/// ## Why not the paid plugin
///
/// This is the free-tier stand-in for `flutter_background_geolocation`,
/// adopted 2026-08-28 to avoid the licence purchase while the product is
/// pre-revenue (see `HANDOFF_Document.md`'s backlog for the paid
/// plugin's pros/cons, and
/// `DOCS/old/background_geolocation/flutter_background_geolocation-2026-08-28/` for its old
/// implementation, kept in case the paid plugin is worth revisiting later).
/// It combines three free (MIT) pieces instead of one paid one:
///
/// - `flutter_activity_recognition` for the "are they moving" signal
///   (`ActivityRecognitionClient` on Android, `CMMotionActivityManager` on
///   iOS) — OS-managed, effectively free of battery cost.
/// - `flutter_foreground_task` for a persistent Android foreground service
///   that keeps that signal alive after the app is swiped from recents, plus
///   `autoRunOnBoot` for surviving a reboot.
/// - `geolocator` (already a dependency for in-ride recording) for the actual
///   fixes, started only once vehicle motion is seen.
///
/// **Known gap, accepted for now:** on iOS, the task handler does not survive
/// the rider force-quitting ThrottleIQ from the app switcher — only Android's
/// foreground service does. `flutter_background_geolocation`'s iOS
/// significant-location-change wake-up is *also* documented as not surviving
/// a user-initiated force-quit (only an OS-initiated kill for memory), so the
/// practical gap is narrower than it first looks, but it is not zero. Not
/// gating the free-tier ship on this.
///
/// ## Battery
///
/// Same shape as before: GPS stays off until the platform reports vehicle
/// motion. The persistent foreground-service notification itself costs
/// effectively nothing (no wakelock beyond `allowWakeLock: true`'s CPU
/// keep-awake); the activity classifier is OS-managed. Any change that polls
/// location on a timer to "check if they're riding" destroys that and must
/// not be made.
class AutoTrackingService {
  AutoTrackingService._();
  static final AutoTrackingService instance = AutoTrackingService._();

  static const _uuid = Uuid();
  // Package-visible: the task handler reads it to decide whether to watch
  // for rides at all.
  static const prefsEnabled = 'auto_tracking_enabled';
  static const _prefsCurrentDetection = 'auto_tracking_current_detection';

  /// Non-vehicle activity this long ends a detection. See
  /// `_AutoTrackingTaskHandler._onActivity` for why five minutes.
  static const stillnessTimeout = Duration(minutes: 5);

  /// Whether the auto-tracking foreground service is running, i.e. whether
  /// anything can still be appending to a `recording` detection (§90.C2).
  /// Errs on "running" when the platform can't say: the caller then falls
  /// back to the staleness rule rather than closing a possibly-live ride.
  static Future<bool> isServiceRunning() async {
    try {
      return await FlutterForegroundTask.isRunningService;
    } catch (_) {
      return true;
    }
  }

  // Package-visible (not private) so the task-handler isolate above can read
  // the same keys without a second copy of the string literals drifting out
  // of sync.
  static const prefsScheduleEnabled = 'auto_tracking_schedule_enabled';
  static const prefsScheduleStartMin = 'auto_tracking_schedule_start_min';
  static const prefsScheduleEndMin = 'auto_tracking_schedule_end_min';

  var _configured = false;

  /// Whether the rider has turned auto-tracking on.
  ///
  /// Opt-in, and off by default. All-day motion monitoring with "Always"
  /// location is not something to switch on for someone without asking — it
  /// is also the harder App Store / Play review conversation, and a
  /// privacy-policy change.
  static Future<bool> isEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(prefsEnabled) ?? false;
  }

  static Future<void> setEnabled(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(prefsEnabled, value);
  }

  /// Whether the rider has restricted auto-tracking to a daily window,
  /// rather than watching all day. Off by default — full-day is the feature
  /// as originally shipped, and a rider who never opens this control should
  /// keep getting exactly that.
  static Future<bool> isScheduleEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(prefsScheduleEnabled) ?? false;
  }

  static Future<void> setScheduleEnabled(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(prefsScheduleEnabled, value);
  }

  /// The active window, as minutes since local midnight. Defaults to 7am–10pm
  /// — a plausible waking-hours guess for a first-time toggle, not a claim
  /// about any particular rider's schedule.
  static Future<(int startMinutes, int endMinutes)> getScheduleWindow() async {
    final prefs = await SharedPreferences.getInstance();
    return (
      prefs.getInt(prefsScheduleStartMin) ?? 7 * 60,
      prefs.getInt(prefsScheduleEndMin) ?? 22 * 60,
    );
  }

  /// [startMinutes] must be strictly less than [endMinutes] — an overnight
  /// window that wraps past midnight isn't supported by this single-window
  /// picker (see the Settings UI, which enforces this before calling here).
  static Future<void> setScheduleWindow(
      int startMinutes, int endMinutes) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(prefsScheduleStartMin, startMinutes);
    await prefs.setInt(prefsScheduleEndMin, endMinutes);
  }

  /// Prepares the foreground task. Safe to call more than once.
  ///
  /// Deliberately does **not** start tracking — [start] does, and only when
  /// the rider has opted in.
  Future<void> configure() async {
    if (_configured) return;
    _configured = true;
    final l10n = await savedL10n();

    // initCommunicationPort() is called once, at process start, in main.dart
    // — not here. It has to run before the isolate that receives a restored
    // (post-reboot, post-relaunch) service's messages exists, which is
    // earlier than any rider opt-in check this method could gate on.
    FlutterForegroundTask.init(
      androidNotificationOptions: AndroidNotificationOptions(
        channelId: _channelId,
        // Also carries a manual ride's notification (B5); the id stays so
        // existing installs keep the rider's channel settings.
        channelName: l10n.autoTrackingChannelName,
        channelDescription: l10n.autoTrackingChannelDesc,
        priority: NotificationPriority.MIN,
        onlyAlertOnce: true,
      ),
      iosNotificationOptions: const IOSNotificationOptions(
        showNotification: false,
        playSound: false,
      ),
      foregroundTaskOptions: ForegroundTaskOptions(
        // Push-driven (activity/location streams), not polled — see this
        // class's "Battery" note. The repeat interval only feeds
        // onRepeatEvent's deliberate no-op.
        eventAction: ForegroundTaskEventAction.repeat(60000),
        autoRunOnBoot: true,
        autoRunOnMyPackageReplaced: true,
        allowWakeLock: true,
      ),
    );
  }

  /// Begins watching for rides. No-op unless the rider has opted in.
  ///
  /// With [askForMissingPermissions] (only [AutoTrackingNotifier.enable]),
  /// collects the permissions this needs beyond location: activity
  /// recognition, without which the platform classifier never starts, the
  /// Android 13+ notification permission for the persistent "watching for
  /// rides" notification, and the battery-optimisation exemption. Every other
  /// caller (app start, the end of a manual ride) starts silently: it used to
  /// re-ask on every pause and ride end (CrtiQue_Oct15 N5, §90.C11), and
  /// without activity recognition it returns false instead of asking.
  Future<bool> start({bool askForMissingPermissions = false}) async {
    if (!await isEnabled()) return false;
    await configure();

    final activityPermission =
        await ar.FlutterActivityRecognition.instance.checkPermission();
    if (activityPermission != ar.ActivityPermission.GRANTED) {
      if (!askForMissingPermissions) return false;
      final requested =
          await ar.FlutterActivityRecognition.instance.requestPermission();
      if (requested != ar.ActivityPermission.GRANTED) return false;
    }

    if (Platform.isAndroid && askForMissingPermissions) {
      if (await FlutterForegroundTask.checkNotificationPermission() !=
          NotificationPermission.granted) {
        await FlutterForegroundTask.requestNotificationPermission();
      }
      // Best-effort: several OEMs kill a foreground service anyway unless
      // the app is exempted from battery optimization. Declining this
      // dialog doesn't fail `start()` — the service still runs, just less
      // reliably on those OEMs.
      if (!await FlutterForegroundTask.isIgnoringBatteryOptimizations) {
        await FlutterForegroundTask.requestIgnoreBatteryOptimization();
      }
    }

    if (await FlutterForegroundTask.isRunningService) return true;
    final l10n = await savedL10n();
    final result = await FlutterForegroundTask.startService(
      serviceId: _serviceId,
      serviceTypes: const [ForegroundServiceTypes.location],
      notificationTitle: 'ThrottleIQ',
      notificationText: l10n.autoTrackingWatchingNotification,
      notificationIcon: _notificationIcon,
      callback: autoTrackingTaskCallback,
    );
    return result is ServiceRequestSuccess;
  }

  Future<void> stop() async {
    // The service is hosting a ride; endManualRide stops it after.
    if (_hostingManualRide) return;
    if (await FlutterForegroundTask.isRunningService) {
      await FlutterForegroundTask.stopService();
    }
  }

  // ── Hosting a manual ride (critique B5) ────────────────────────────────

  /// `FlutterForegroundTask` data key: the id of the manual ride the service
  /// hosts. It outlives this process, so the next launch can clear it.
  static const manualRideKey = 'manual_ride_id';

  /// What the UI sends the handler every second while it records.
  static const uiBeatMessage = 'ui_beat';

  /// No heartbeat for this long means the UI isolate is gone.
  static const uiBeatTimeout = Duration(seconds: 20);

  /// Whether this (UI) process is hosting a ride right now.
  var _hostingManualRide = false;

  /// Hosts a manual ride in this foreground service, Android only, so the
  /// ride outlives the UI: geolocator's own foreground notification used to
  /// keep it alive only as long as the UI engine. When auto-tracking is
  /// already running, its handler (which stands its detection down for a
  /// manual ride) is kept and only the notification changes.
  ///
  /// Returns false when the service can't start (iOS, or Android refused a
  /// start from the background); the caller then keeps geolocator's
  /// notification.
  Future<bool> beginManualRide(String rideId,
      {required String title, required String text}) async {
    if (!Platform.isAndroid) return false;
    try {
      await configure();
      await FlutterForegroundTask.saveData(key: manualRideKey, value: rideId);
      final result = await FlutterForegroundTask.isRunningService
          ? await FlutterForegroundTask.updateService(
              notificationTitle: title,
              notificationText: text,
              notificationIcon: _notificationIcon)
          : await FlutterForegroundTask.startService(
              serviceId: _serviceId,
              serviceTypes: const [ForegroundServiceTypes.location],
              notificationTitle: title,
              notificationText: text,
              notificationIcon: _notificationIcon,
              callback: autoTrackingTaskCallback,
            );
      _hostingManualRide = result is ServiceRequestSuccess;
      if (!_hostingManualRide) {
        await FlutterForegroundTask.removeData(key: manualRideKey);
      }
      return _hostingManualRide;
    } catch (e) {
      debugPrint('[ride-service] begin failed: $e');
      return false;
    }
  }

  /// Stops hosting: on pause, stop and discard, and when a restore finds a
  /// ride the previous process was hosting. Auto-tracking, if on, starts
  /// again fresh, which also ends any recording the handler took over.
  Future<void> endManualRide() async {
    if (!Platform.isAndroid) return;
    try {
      if (!_hostingManualRide && await hostedManualRideId() == null) return;
      await FlutterForegroundTask.removeData(key: manualRideKey);
      _hostingManualRide = false;
      await stop();
      await start();
    } catch (e) {
      debugPrint('[ride-service] end failed: $e');
    }
  }

  /// Tells the handler the UI is alive and recording. Never throws.
  static void sendUiBeat() {
    try {
      FlutterForegroundTask.sendDataToTask(uiBeatMessage);
    } catch (e) {
      debugPrint('[ride-service] beat failed: $e');
    }
  }

  static Future<String?> hostedManualRideId() async {
    try {
      return await FlutterForegroundTask.getData<String>(key: manualRideKey);
    } catch (e) {
      debugPrint('[ride-service] hosted ride read failed: $e');
      return null;
    }
  }

  /// Whether the UI's heartbeat has been silent for [uiBeatTimeout], counting
  /// from when hosting began if no beat has arrived yet.
  @visibleForTesting
  static bool uiGone({
    required DateTime now,
    required DateTime hostedSince,
    DateTime? lastUiBeat,
  }) {
    final last = lastUiBeat != null && lastUiBeat.isAfter(hostedSince)
        ? lastUiBeat
        : hostedSince;
    return now.difference(last) >= uiBeatTimeout;
  }

  /// Whether the handler can get location with the UI gone. A service the
  /// app started from the foreground keeps while-in-use access; one the
  /// system restarted after a kill was started from the background, which on
  /// Android 11+ gets location only with "Allow all the time".
  @visibleForTesting
  static bool canRecordWithoutUi({
    required bool startedBySystem,
    required LocationPermission permission,
  }) =>
      permission == LocationPermission.always ||
      (!startedBySystem && permission == LocationPermission.whileInUse);

  /// How long a hosted ride may sit without movement before the takeover
  /// ends it (§109.1).
  static const takeoverIdleLimit = Duration(minutes: 12);

  @visibleForTesting
  static bool takeoverIdle({
    required DateTime now,
    required DateTime lastMoveAt,
  }) =>
      now.difference(lastMoveAt) >= takeoverIdleLimit;

  /// False when the ride already has a point less than 1 s from [fixAt]
  /// (§109.2: a UI recorder that is still writing owns the trail).
  @visibleForTesting
  static bool takeoverPointWanted(DateTime fixAt, DateTime? latestStored) =>
      latestStored == null ||
      fixAt.difference(latestStored).abs() >= const Duration(seconds: 1);

  /// The `ride_points` row for a fix stored by the handler, or null when the
  /// recorder's accuracy gate would drop it. Same columns and units as the
  /// recorder's own rows; the motion columns it derives stay null.
  @visibleForTesting
  static Map<String, Object?>? takeoverPointRow(
      String rideId, Position position) {
    if (!position.accuracy.isFinite ||
        position.accuracy > SensorConstants.maxGpsAccuracyM) {
      return null;
    }
    final speed =
        position.speed.isFinite && position.speed > 0 ? position.speed : 0.0;
    return {
      'ride_id': rideId,
      'timestamp': position.timestamp.toIso8601String(),
      'lat': position.latitude,
      'lng': position.longitude,
      'speed_ms': speed,
      'altitude_m': position.altitude,
      'period_type': speed < 1 ? 'idle' : 'moving',
      'accuracy_m': position.accuracy,
      'heading_deg': position.heading.isFinite && position.heading >= 0
          ? position.heading
          : null,
    };
  }

  /// Key under which the signed-in rider's uid is handed to the task-handler
  /// isolate, which has no FirebaseAuth of its own.
  static const ownerKey = 'uid';

  /// Records which rider new detections belong to (grill §1.4.2), or
  /// clears it on sign-out ([uid] null). Called from `app.dart`'s auth
  /// listener, so it's current before [start] runs and gone once the rider
  /// signs out — a detection opened with no owner is never attributed to
  /// whoever signs in next.
  ///
  /// `FlutterForegroundTask.saveData` rather than SharedPreferences: it is
  /// the plugin's own channel for exactly this, readable from the handler.
  static Future<void> setOwner(String? uid) async {
    if (uid == null) {
      await FlutterForegroundTask.removeData(key: ownerKey);
    } else {
      await FlutterForegroundTask.saveData(key: ownerKey, value: uid);
    }
  }

  static Future<String?> readOwner() async {
    try {
      return await FlutterForegroundTask.getData<String>(key: ownerKey);
    } catch (e) {
      // An unreadable owner must not cost the rider the detection; it's
      // recorded unowned and handled by AutoDetectionDao.claimUnowned.
      debugPrint('[auto-tracking] owner read failed: $e');
      return null;
    }
  }

  /// No-op: unlike the paid plugin's native OS scheduler, this
  /// implementation reads the active-hours window fresh out of
  /// `SharedPreferences` at the moment each candidate trip starts (see
  /// `_AutoTrackingTaskHandler._withinScheduleWindow`), so there is nothing
  /// to push into an already-running service. Kept as a method — rather than
  /// deleted — so the call sites in `auto_tracking_provider.dart` that edit
  /// the schedule don't need to know which implementation is behind this
  /// service.
  Future<void> applyScheduleChange() async {}

  // ── Shared work, callable from the task-handler isolate or this one ────

  /// Opens a detection, unless one is already open — or a manual ride is
  /// being recorded, in which case nothing is opened and this returns false.
  ///
  /// The id is held in `SharedPreferences` rather than in a field because the
  /// task-handler isolate and this one cannot see each other's memory.
  ///
  /// §90.C3: the manual recorder's recovery marker (`active_ride_id`) is set
  /// for exactly as long as a ride is being recorded (or sits paused,
  /// restored after a kill). Detecting the same journey in the background
  /// produced a second, `is_auto` copy of it with the distance counted twice.
  /// The reconciler also rejects overlap; this just avoids collecting the
  /// fixes in the first place.
  static Future<bool> beginDetection(
    AutoDetectionDao dao,
    String triggerSource, {
    String? userId,
  }) async {
    if (await isManualRecordingActive()) return false;
    final prefs = await SharedPreferences.getInstance();

    // A detection left open by a killed service must not swallow this trip:
    // one quiet for longer than a live service would allow is closed here.
    var open = false;
    for (final r in await dao.recordingDetectionsWithLastActivity()) {
      if (DateTime.now().difference(r.lastActivity) < stillnessTimeout * 2) {
        open = true;
      } else {
        await dao.closeRecordingDetection(r.id);
      }
    }
    if (open) return true;

    final id = _uuid.v4();
    await dao.insertDetection(
      id: id,
      startedAt: DateTime.now(),
      triggerSource: triggerSource,
      userId: userId,
    );
    await prefs.setString(_prefsCurrentDetection, id);
    return true;
  }

  /// Whether a manual ride is being recorded right now — active *or* paused
  /// (including one restored paused after a kill). The source of truth is the
  /// recorder's recovery marker (`RidePrefsKeys.activeRideId`), which
  /// `RideRecordingNotifier.startRide` sets once the ride is live and the
  /// stop/discard paths clear last. Readable from either isolate.
  static Future<bool> isManualRecordingActive() async {
    final prefs = await SharedPreferences.getInstance();
    // This isolate's cached copy can miss the UI isolate's write.
    await prefs.reload();
    return prefs.getString(RidePrefsKeys.activeRideId) != null;
  }

  static Future<void> endDetection(AutoDetectionDao dao) async {
    final current = await dao.currentRecording();
    if (current == null) return;
    await dao.closeDetection(current['id'] as String, DateTime.now());
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_prefsCurrentDetection);
  }

  /// Runs one position-fix handler, logging instead of throwing (issues
  /// §101.C7). One bad fix (a SQLite append failing, say) used to surface
  /// as an uncaught async error in the foreground-task isolate, untagged.
  @visibleForTesting
  static Future<void> guardedFix(Future<void> Function() handle) async {
    try {
      await handle();
    } catch (e) {
      debugPrint('[auto-tracking] fix failed: $e');
    }
  }

  /// Appends a fix to the open detection.
  ///
  /// Fixes that arrive with no detection open are dropped rather than
  /// implicitly opening one: a fix can outlive its stillness timer closing
  /// the detection, and treating a late straggler as the start of a new
  /// journey is how a parked bike becomes a fresh "ride".
  static Future<void> recordFix(AutoDetectionDao dao, Position position) async {
    final current = await dao.currentRecording();
    if (current == null) return;

    await dao.appendFix(
      detectionId: current['id'] as String,
      timestamp: position.timestamp,
      lat: position.latitude,
      lng: position.longitude,
      speedMs:
          (!position.speed.isFinite || position.speed < 0) ? 0 : position.speed,
      accuracyM: position.accuracy,
      altitudeM: position.altitude,
      headingDeg: position.heading < 0 ? null : position.heading,
    );
  }
}
