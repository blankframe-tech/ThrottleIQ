import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:battery_plus/battery_plus.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../../../../core/cloud/firebase_providers.dart';
import '../../../../core/cloud/outbox_service.dart';
import '../../../../core/cloud/sync_manager.dart';
import '../../../../core/constants/sensor_constants.dart';
import '../../../../core/database/daos/impact_event_dao.dart';
import '../../../../core/database/daos/bike_dao.dart';
import '../../../../core/database/daos/ride_dao.dart';
import '../../../../core/database/daos/ride_point_dao.dart';
import '../../../../core/realtime/realtime_location_publisher.dart';
import '../../../../core/realtime/realtime_providers.dart';
import '../../../../core/services/auto_tracking_service.dart';
import '../../../../core/services/gps_drop_log.dart';
import '../../../../core/services/app_modules.dart';
import '../../../../core/services/battery_service.dart';
import '../../../../core/services/crash_detection_settings.dart';
import '../../../../core/services/haptic_service.dart';
import '../../../../core/services/home_widget_service.dart';
import '../../../../core/services/notification_service.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../maintenance/data/services/maintenance_alerts.dart';
import '../../../garage/presentation/providers/garage_provider.dart';
import '../../../profile/presentation/providers/speed_alert_provider.dart';
import '../../data/models/impact_event_row.dart';
import '../../data/models/ride_model.dart';
import '../../domain/calculators/average_speed.dart';
import '../../domain/calculators/cornering_estimator.dart';
import '../../domain/calculators/elevation_profile.dart';
import '../../domain/calculators/event_detector.dart';
import '../../domain/calculators/final_ride_stats.dart';
import '../../domain/calculators/fix_kinematics.dart';
import '../../domain/calculators/forgotten_ride.dart';
import '../../domain/calculators/impact_detector.dart';
import '../../domain/calculators/motion_calculator.dart';
import '../../domain/calculators/recording_cadence_policy.dart';
import '../../domain/calculators/ride_resume.dart';
import '../../domain/entities/impact_event_types.dart';
import '../../domain/entities/live_session_entity.dart';
import '../../domain/entities/ride_entity.dart';
import '../../domain/entities/ride_point_entity.dart';
import '../../domain/calculators/elapsed_at_pause.dart';
import 'helpers/crash_coordinator.dart';
import 'helpers/live_session_coordinator.dart';
import 'helpers/ride_lifecycle.dart';
import 'helpers/ride_persistence_coordinator.dart';
import 'helpers/sensor_fusion_coordinator.dart';
import '../../../../core/i18n/l10n_lookup.dart';
import '../../../../core/i18n/locale_provider.dart';
import '../../../../core/analytics/analytics_service.dart';
import 'package:throttleiq/core/utils/error_reporter.dart';

const _uuid = Uuid();

enum RecordingStatus { idle, starting, active, paused, completed }

/// What [RideRecordingState.error] is about, when it's a blocked-recording
/// message — lets the UI offer the right fix (open Location Settings vs.
/// open the app's permission page) instead of just showing text.
enum RecordingBlockKind { none, locationServicesOff, permissionDenied }

/// [RideRecordingState.error] for "no bike to attribute the ride to". A
/// constant so the UI can recognise it and show a localized message instead
/// (see `recordingErrorText` in widgets/recording_gate.dart); the English text here is
/// what diagnostics and tests see.
const kNoBikeRecordingError = 'Please add a bike before recording a ride.';

/// [RideRecordingState.error] when starting a ride threw part-way (§90.C9) —
/// a database or platform failure rather than a permission problem. Same
/// pattern as [kNoBikeRecordingError]: localized by `recordingErrorText`.
const kStartFailedRecordingError =
    'Could not start the ride. Please try again.';

/// [RideRecordingState.error] for an "Approximate" location grant. Its
/// [RecordingBlockKind] is `permissionDenied`, so the Settings button shows.
const kPreciseLocationRecordingError =
    'Precise location is off. Turn it on in Settings to record a ride.';

/// While-in-use location for a ride, asked at most once per start (B4).
///
/// A ride runs under a location foreground service, so it never needs "Allow
/// all the time"; only turning auto-tracking on asks for that, behind its
/// disclosure. It used to ask for the upgrade on every start (on Android 11+
/// a trip to system Settings), and to open Settings itself after a permanent
/// refusal; the blocked-recording card and SnackBar offer that button instead.
@visibleForTesting
Future<bool> ensureRideLocationPermission() async {
  var perm = await Geolocator.checkPermission();
  if (perm == LocationPermission.denied) {
    perm = await Geolocator.requestPermission();
  }
  return perm == LocationPermission.always ||
      perm == LocationPermission.whileInUse;
}

/// Whether fixes will be accurate enough to record. An "Approximate" grant
/// passes the permission check, but every fix then fails the accuracy gate and
/// the ride saves empty. Asks once for the upgrade before saying no.
@visibleForTesting
Future<bool> ensurePreciseLocation(
    {Future<void> Function()? requestUpgrade}) async {
  Future<bool> reduced() async {
    try {
      return await Geolocator.getLocationAccuracy() ==
          LocationAccuracyStatus.reduced;
    } catch (e, st) {
      // Unknown counts as precise: never block a ride on a platform quirk.
      reportSilently(e, st, where: 'ride.locationAccuracy');
      return false;
    }
  }

  if (!await reduced()) return true;
  try {
    // Not Geolocator.requestPermission(): with "while in use" already granted
    // it adds background location, and Android then drops the whole request.
    await (requestUpgrade ?? Permission.location.request)();
  } catch (e, st) {
    reportSilently(e, st, where: 'ride.preciseLocationRequest');
  }
  return !await reduced();
}

/// The GPS request for a recording stream. Never below `high`: `medium` is
/// Wi-Fi/cell (about 100 m), which the accuracy gate drops entirely, so the
/// battery saver saves on distance and interval only.
@visibleForTesting
({LocationAccuracy accuracy, int distanceFilter, int intervalMs})
    rideLocationProfile({required bool saver, required bool userInitiated}) => (
          accuracy: !saver && userInitiated
              ? LocationAccuracy.bestForNavigation
              : LocationAccuracy.high,
          distanceFilter: saver ? 25 : (userInitiated ? 3 : 10),
          intervalMs: saver ? 3000 : (userInitiated ? 500 : 2000),
        );

/// Seconds without a fix before the cockpit reads 0. A wider distance filter
/// holds a slow bike's next fix back longer: 5 s at 3 m, 6 s at 10 m and 15 s
/// at 25 m keep anything above about 6 km/h on screen.
@visibleForTesting
int staleSpeedSeconds(int distanceFilter) =>
    distanceFilter >= 10 ? distanceFilter * 3 ~/ 5 : 5;

class RideRecordingState {
  final RecordingStatus status;
  final RideEntity? ride;

  /// Route drawn on the live map. This is a single growable list that the
  /// notifier mutates in place — it is deliberately NOT copied on each new
  /// fix (see _appendToPolyline). Because the instance is stable, a
  /// `select((s) => s.polyline)` would never see a change; watch
  /// [polylineVersion] instead. Treat as read-only outside the notifier.
  final List<LatLng> polyline;

  /// Bumped every time [polyline] is mutated, so widgets can subscribe to
  /// route changes specifically rather than to every state change.
  final int polylineVersion;

  /// Latest GPS fix, kept separately from [polyline] because the polyline is
  /// decimated for display on long rides and its last element can therefore
  /// lag the true current position.
  final LatLng? currentPosition;

  final double currentSpeedMs;
  final double maxSpeedMs;
  final double distanceM;
  final Duration elapsed;
  final int movingSeconds;
  final RideAlert activeAlert;
  final String? error;

  /// What [error] is about, when it's non-null and came from
  /// [RideRecordingNotifier._recordingBlockedReason]. `.none` otherwise —
  /// including whenever [error] itself is null, since it clears the same way
  /// (see [copyWith]).
  final RecordingBlockKind blockKind;
  final double sensorAccelMs2;

  /// Whether [AccelAxisCalibrator] has found the bike's forward axis. Until
  /// it has, [sensorAccelMs2] is the dominant axis at full magnitude (a
  /// pocket jolt reads as braking), so the cockpit hides its g readout.
  final bool imuAxisCalibrated;
  final bool crashDetected;
  final int crashCountdown; // Seconds remaining (60 to 0)
  final String? liveSessionToken;

  /// 0-100, from [VehicleStateEstimator] — how much to trust the current
  /// fused motion estimate.
  final int confidence;

  /// True when this paused ride was picked back up off disk at launch rather
  /// than paused by the rider in this session — see
  /// [RideRecordingNotifier.restoreInterruptedRide]. Drives the "we kept your
  /// ride" banner on the active ride screen, and clears the moment the rider
  /// resumes.
  final bool restoredFromPreviousSession;

  /// True while a start/pause/resume/stop is in progress (§90.C5). The
  /// active ride screen disables Pause/Resume on it, so a double tap can't
  /// queue a second transition behind the first.
  final bool transitionPending;

  /// The latest lean/g estimate; null while there isn't a sustained one.
  final CorneringReading? cornering;

  /// This ride's lean/g maxima so far.
  final CorneringPeaks peaks;

  const RideRecordingState({
    this.status = RecordingStatus.idle,
    this.ride,
    this.polyline = const [],
    this.polylineVersion = 0,
    this.currentPosition,
    this.currentSpeedMs = 0,
    this.maxSpeedMs = 0,
    this.distanceM = 0,
    this.elapsed = Duration.zero,
    this.movingSeconds = 0,
    this.activeAlert = RideAlert.none,
    this.error,
    this.blockKind = RecordingBlockKind.none,
    this.sensorAccelMs2 = 0,
    this.imuAxisCalibrated = false,
    this.crashDetected = false,
    this.crashCountdown = 60,
    this.liveSessionToken,
    this.confidence = 0,
    this.restoredFromPreviousSession = false,
    this.transitionPending = false,
    this.cornering,
    this.peaks = const CorneringPeaks(),
  });

  RideRecordingState copyWith({
    RecordingStatus? status,
    RideEntity? ride,
    List<LatLng>? polyline,
    int? polylineVersion,
    LatLng? currentPosition,
    double? currentSpeedMs,
    double? maxSpeedMs,
    double? distanceM,
    Duration? elapsed,
    int? movingSeconds,
    RideAlert? activeAlert,
    String? error,
    // `error`/`blockKind` are the one pair here that does NOT follow the
    // "null means keep" rule the other fields use — passing neither CLEARS
    // them. That is deliberate (an error is transient; it should not outlive
    // the state change that resolved it) but it used to be undocumented and
    // directly contradicted by the comment on `clearLiveSessionToken` below,
    // which claimed every field means "keep" (§83.10). Pass `keepError: true`
    // to carry an existing message through an unrelated update.
    bool keepError = false,
    RecordingBlockKind? blockKind,
    double? sensorAccelMs2,
    bool? imuAxisCalibrated,
    bool? crashDetected,
    int? crashCountdown,
    String? liveSessionToken,
    // `liveSessionToken: null` means "keep", like every field here EXCEPT
    // `error`/`blockKind` (see above) — this is how "Stop sharing now"
    // actually clears it.
    bool clearLiveSessionToken = false,
    int? confidence,
    bool? restoredFromPreviousSession,
    bool? transitionPending,
    CorneringReading? cornering,
    // Each GPS fix replaces the reading, including with "none".
    bool clearCornering = false,
    CorneringPeaks? peaks,
  }) {
    return RideRecordingState(
      status: status ?? this.status,
      ride: ride ?? this.ride,
      polyline: polyline ?? this.polyline,
      polylineVersion: polylineVersion ?? this.polylineVersion,
      currentPosition: currentPosition ?? this.currentPosition,
      currentSpeedMs: currentSpeedMs ?? this.currentSpeedMs,
      maxSpeedMs: maxSpeedMs ?? this.maxSpeedMs,
      distanceM: distanceM ?? this.distanceM,
      elapsed: elapsed ?? this.elapsed,
      movingSeconds: movingSeconds ?? this.movingSeconds,
      activeAlert: activeAlert ?? this.activeAlert,
      error: error ?? (keepError ? this.error : null),
      blockKind:
          blockKind ?? (keepError ? this.blockKind : RecordingBlockKind.none),
      sensorAccelMs2: sensorAccelMs2 ?? this.sensorAccelMs2,
      imuAxisCalibrated: imuAxisCalibrated ?? this.imuAxisCalibrated,
      crashDetected: crashDetected ?? this.crashDetected,
      crashCountdown: crashCountdown ?? this.crashCountdown,
      liveSessionToken: clearLiveSessionToken
          ? null
          : (liveSessionToken ?? this.liveSessionToken),
      confidence: confidence ?? this.confidence,
      restoredFromPreviousSession:
          restoredFromPreviousSession ?? this.restoredFromPreviousSession,
      transitionPending: transitionPending ?? this.transitionPending,
      cornering: clearCornering ? null : cornering ?? this.cornering,
      peaks: peaks ?? this.peaks,
    );
  }
}

final rideRecordingProvider =
    StateNotifierProvider<RideRecordingNotifier, RideRecordingState>(
  (ref) => RideRecordingNotifier(ref),
);

/// Central coordinator for active ride recording.
///
/// Delegates focused responsibilities to:
/// - [LiveSessionCoordinator]: capability token creation, Firestore updates, outbox teardown
/// - [CrashCoordinator]: 60s countdown timer, notifications, emergency triggers
/// - [RidePersistenceCoordinator]: batch point buffer, SQLite persistence, interruption recovery
/// - [SensorFusionCoordinator]: IMU streams, axis calibration, complementary filtering
/// Rider-chosen battery saver for the ride in progress: no screen wakelock and
/// coarser GPS. Session-only on purpose; each ride start resets it (on at 15% battery or less).
/// Always on in Simple mode, which hides the toggle; a ride restored after
/// the app was killed starts from this default too.
final batterySaverProvider =
    StateProvider<bool>((ref) => ref.read(appModulesProvider).simple);

/// Off-road mode for the ride in progress. Session-only on purpose: every ride
/// start resets it, so a forgotten switch can't weaken a commute's detection.
final rideTerrainProvider =
    StateProvider<RideTerrain>((ref) => RideTerrain.road);

class RideRecordingNotifier extends StateNotifier<RideRecordingState>
    with WidgetsBindingObserver {
  /// Collaborators default to the real ones; tests override
  /// [rideRecordingProvider] to inject fakes (issues §83.13).
  RideRecordingNotifier(
    this._ref, {
    RideDao? rideDao,
    RidePointDao? pointDao,
    ImpactEventDao? impactEventDao,
    CrashCoordinator? crashCoordinator,
    RidePersistenceCoordinator? persistenceCoordinator,
    SensorFusionCoordinator? sensorCoordinator,
  })  : _rideDao = rideDao ?? RideDao(),
        _pointDao = pointDao ?? RidePointDao(),
        _impactEventDao = impactEventDao ?? ImpactEventDao(),
        _crashCoordinator = crashCoordinator ??
            CrashCoordinator(firestore: _ref.read(firestoreProvider)),
        _persistenceCoordinator = persistenceCoordinator ??
            RidePersistenceCoordinator(firestore: _ref.read(firestoreProvider)),
        _sensorCoordinator = sensorCoordinator ?? SensorFusionCoordinator(),
        super(const RideRecordingState()) {
    NotificationService.instance.onCrashDismissed = () {
      if (state.crashDetected) unawaited(dismissCrashAlert());
    };
    // Only ever called while SensorConstants.crashAlertsEnabled (tier 2).
    _sensorCoordinator.onImpactCrash = _onImpactCrash;
    // Shadow mode: every resolved impact is saved for the after-ride card.
    _sensorCoordinator.onImpactCandidate = _onImpactCandidate;
  }

  final Ref _ref;
  final RideDao _rideDao;
  final RidePointDao _pointDao;
  final ImpactEventDao _impactEventDao;

  /// Where the phone rides this time (the ride-start chips; unknown for an
  /// auto-detected ride). Saved on the ride and on every impact.
  PhonePlacement _placement = PhonePlacement.unknown;

  /// Whether the phone was charging when the ride started — a mount hint
  /// (crash-detection plan §6). Null until read.
  bool? _chargingAtStart;

  /// Whether the app is in front: a phone in use is in a hand or on a mount.
  bool _appForeground = true;
  final _calculator = MotionCalculator();
  final _detector = EventDetector();

  /// Lean angle and g-force from GPS kinematics — see [CorneringEstimator].
  final _cornering = CorneringEstimator();

  /// When the lean widget was last published mid-ride, and the peaks it was
  /// given, so it's only rewritten when a peak grows and at most every
  /// [_leanWidgetInterval].
  DateTime? _leanWidgetAt;
  double _leanWidgetLeft = 0;
  double _leanWidgetRight = 0;
  static const Duration _leanWidgetInterval = Duration(seconds: 10);
  final _cadencePolicy = RecordingCadencePolicy();

  // Helper coordinators
  /// Created on first use. dispose() must not create it: the initialiser
  /// reads a provider, and the container is already disposing by then.
  LiveSessionCoordinator? _liveCoordinatorOrNull;
  LiveSessionCoordinator get _liveCoordinator =>
      _liveCoordinatorOrNull ??= LiveSessionCoordinator(
          firestore: _ref.read(firestoreProvider),
          realtime: _ref.read(realtimeServicesProvider));
  final CrashCoordinator _crashCoordinator;
  final RidePersistenceCoordinator _persistenceCoordinator;
  final SensorFusionCoordinator _sensorCoordinator;

  /// GPS + IMU subscriptions (the gravity-including accelerometer, for
  /// ImpactDetector's orientation check, only while that detector is live).
  /// Cancelled on pause and reopened on resume — never `.pause()`d; see
  /// [RecordingSubscriptions] (§90.C1).
  final _subs = RecordingSubscriptions();

  /// Single-flight latch for start/pause/resume/stop (§90.C5).
  final _latch = TransitionLatch();

  /// Whether this process is running the ride's machinery (timers, wakelock,
  /// flush timer). False for a ride restored off disk until its first resume
  /// — that is what makes a resume "cold".
  bool _sessionLive = false;

  /// Set when the next persisted fix starts a new segment (the first fix
  /// after a resume) — stored as `segment_start = 1` so a restored ride's
  /// rebuild skips the pause gap (§90.C6).
  bool _nextFixStartsSegment = false;

  Timer? _elapsedTimer;

  /// When [RideRecordingState.activeAlert] was last set to a transient alert.
  /// Brake/accel/overspeed alerts clear after [_alertTtl] so the banner
  /// doesn't stay up for the rest of the ride (§78.3).
  DateTime? _activeAlertAt;
  static const Duration _alertTtl = Duration(seconds: 5);

  /// The signal behind the current crash alert, for the dismissal report.
  CrashSignal? _lastCrashSignal;

  RidePointEntity? _lastPoint;
  double _totalDistance = 0;
  // Max from fixes accurate enough to trust, and from all of them (#258).
  double _maxSpeedGated = 0;
  double _maxSpeedAny = 0;
  double get _maxSpeed => _maxSpeedGated > 0 ? _maxSpeedGated : _maxSpeedAny;
  double _speedSum = 0;
  int _speedCount = 0;

  int _movingSeconds = 0;
  int _movingMilliseconds = 0;
  DateTime? _lastFixTime;

  /// When the last fix arrived, by the phone's clock (GPS time can skew).
  DateTime? _lastFixSeen;

  /// The running location stream's distance filter, for [staleSpeedSeconds].
  int _distanceFilter = 3;

  /// The last fix's speed was cut back by the acceleration limit, so the
  /// next fix's acceleration/jerk is a rebound, not a real event (§101.R5).
  bool _lastFixClamped = false;
  static const int _maxMovingGapSeconds = 60;
  DateTime? _activeStart;
  Duration _accumulatedDuration = Duration.zero;

  bool _skipNextDistanceDelta = false;

  List<LatLng> _polyline = <LatLng>[];
  static const int _maxDisplayPoints = 2000;
  int _displayStride = 1;
  int _fixCount = 0;

  bool _userInitiated = true;

  /// When the bike last moved, for a ride the rider forgot to end.
  ForgottenRideWatch _idleWatch = ForgottenRideWatch(DateTime.now());
  bool _forgottenNotified = false;

  /// Fixes kept and fixes dropped for poor accuracy this ride, for
  /// [GpsDropLog].
  int _gpsKept = 0;
  int _gpsDropped = 0;

  /// Whether the ride is hosted in the foreground-task service (B5); false
  /// means geolocator's own foreground notification keeps it alive.
  bool _inService = false;

  /// The service died while this UI kept running; re-hosted on resume.
  bool _serviceLost = false;

  bool get isLiveShareEnabled => _liveCoordinator.isLiveShareEnabled;
  bool get isAutoStarted => !_userInitiated;

  void _appendToPolyline(LatLng p) {
    _fixCount++;
    if (_displayStride > 1 && _fixCount % _displayStride != 0) return;

    _polyline.add(p);
    if (_polyline.length < _maxDisplayPoints) return;

    var write = 1;
    for (var read = 2; read < _polyline.length; read += 2) {
      _polyline[write++] = _polyline[read];
    }
    _polyline.length = write;
    _displayStride *= 2;
  }

  static const _prefsBatteryOptPrompted = 'battery_optimization_prompted';
  static const _prefsNotificationPrompted = 'notification_permission_prompted';

  Future<bool> _requestPermissions() async {
    if (!await ensureRideLocationPermission()) return false;

    // Without this the ride, "Still riding?" and maintenance notifications are
    // never shown on Android 13+ / iOS. Asked once; the answer never blocks
    // the ride.
    if (_userInitiated) {
      try {
        final prefs = await SharedPreferences.getInstance();
        if (!(prefs.getBool(_prefsNotificationPrompted) ?? false)) {
          await prefs.setBool(_prefsNotificationPrompted, true);
          await NotificationService.instance.requestPermissions();
        }
      } catch (e, st) {
        reportSilently(e, st, where: 'ride.notificationPrompt');
      }
    }

    if (Platform.isAndroid) {
      // Asked once, ever (§90.C11). It used to be re-asked on every start
      // and cold resume, so a rider who declined got the system dialog in
      // front of every single ride.
      try {
        final prefs = await SharedPreferences.getInstance();
        if (!(prefs.getBool(_prefsBatteryOptPrompted) ?? false)) {
          final status = await Permission.ignoreBatteryOptimizations.status;
          if (!status.isGranted) {
            await Permission.ignoreBatteryOptimizations.request();
          }
          await prefs.setBool(_prefsBatteryOptPrompted, true);
        }
      } catch (e, st) {
        reportSilently(e, st, where: 'ride.batteryOptPrompt');
      }
    }
    return true;
  }

  Future<({String message, RecordingBlockKind kind})?>
      _recordingBlockedReason() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      return (
        message: 'Location is turned off. Turn on Location Services to '
            'start a ride.',
        kind: RecordingBlockKind.locationServicesOff,
      );
    }
    if (!await _requestPermissions()) {
      return (
        message: 'ThrottleIQ needs location permission to track your ride. '
            'Grant it in Settings.',
        kind: RecordingBlockKind.permissionDenied,
      );
    }
    if (!await ensurePreciseLocation()) {
      return (
        message: kPreciseLocationRecordingError,
        kind: RecordingBlockKind.permissionDenied,
      );
    }
    return null;
  }

  /// Starts recording.
  ///
  /// [routeId]/[routeName] stamp the ride with the saved route being followed
  /// (issues §78.21). They're carried on the ride record rather than held in
  /// the navigation session because the session is transient — a rider who
  /// abandons guidance halfway still rode that route, and history should say
  /// so. Nothing passes them since the Routes section was archived
  /// (2026-12-18, `DOCS/For Devs and Contributors/decisions/2026-12-18-routes-archived.md`).
  Future<void> startRide({
    bool userInitiated = true,
    String? bikeId,
    BikeAttributionConfidence bikeConfidence = BikeAttributionConfidence.high,
    String? routeId,
    String? routeName,
  }) async {
    if (state.status != RecordingStatus.idle) return;
    // Ride tracking off (Settings → Your ThrottleIQ): nothing may read
    // location, so no ride, permission ask or foreground service.
    if (!_ref.read(appModulesProvider).rideTracking) return;
    if (!_latch.tryEnter()) return;
    state = state.copyWith(status: RecordingStatus.starting);
    _userInitiated = userInitiated;
    RideEntity? inserted;

    try {
      final blocked = await _recordingBlockedReason();
      if (blocked != null) {
        state = state.copyWith(
          status: RecordingStatus.idle,
          error: blocked.message,
          blockKind: blocked.kind,
        );
        return;
      }

      final uid = _ref.read(currentUserProvider)?.uid;
      final resolvedBikeId = bikeId ?? _ref.read(activeBikeProvider)?.id;
      if (uid == null || resolvedBikeId == null) {
        state = state.copyWith(
          status: RecordingStatus.idle,
          error: kNoBikeRecordingError,
        );
        return;
      }

      _placement = userInitiated
          ? await PhonePlacementSetting.current()
          : PhonePlacement.unknown;
      _chargingAtStart = null;
      unawaited(_readCharging());
      // Every ride starts from its own battery level, not the last ride's
      // toggle. shortcut: checked once at start, not while riding; upgrade to
      // a battery stream if riders report dying mid-ride.
      final level = await BatteryService.getBatteryLevel()
          .timeout(const Duration(seconds: 2), onTimeout: () => 100);
      _ref.read(batterySaverProvider.notifier).state =
          _ref.read(appModulesProvider).simple || level <= 15;
      _ref.read(rideTerrainProvider.notifier).state = RideTerrain.road;

      final ride = RideEntity(
        id: _uuid.v4(),
        userId: uid,
        bikeId: resolvedBikeId,
        startTime: DateTime.now(),
        isAuto: !userInitiated,
        bikeConfidence: bikeConfidence,
        routeId: routeId,
        routeName: routeName,
        // Tracked from the first fix, so a new ride is 0, never "unknown".
        overspeedCount: 0,
      );

      await _rideDao.insert(RideModel.toMap(ride));
      inserted = ride;

      _totalDistance = 0;
      _maxSpeedGated = 0;
      _maxSpeedAny = 0;
      _speedSum = 0;
      _speedCount = 0;
      _movingSeconds = 0;
      _movingMilliseconds = 0;
      _lastFixTime = null;
      _accumulatedDuration = Duration.zero;
      _activeStart = DateTime.now();
      _resetIdleWatch();
      _detector.reset();
      _detector.overspeedThreshold = _ref.read(overspeedLimitProvider) / 3.6;
      _cornering.reset();
      _leanWidgetAt = null;
      _leanWidgetLeft = 0;
      _leanWidgetRight = 0;
      _cadencePolicy.reset();
      _sensorCoordinator.reset();
      _activeAlertAt = null;
      _lastCrashSignal = null;
      _persistenceCoordinator.resetCounts();
      _liveCoordinator.reset();
      _crashCoordinator.dispose();
      _lastPoint = null;
      _polyline = <LatLng>[];
      _displayStride = 1;
      _fixCount = 0;
      _skipNextDistanceDelta = false;
      _nextFixStartsSegment = false;
      _gpsKept = 0;
      _gpsDropped = 0;

      unawaited(AnalyticsService.instance.log(AnalyticsEvent.rideStarted,
          param: AnalyticsParam.source,
          value: userInitiated ? 'manual' : 'auto'));
      state = state.copyWith(
        status: RecordingStatus.active,
        ride: ride,
        polyline: _polyline,
        polylineVersion: 0,
        currentSpeedMs: 0,
        maxSpeedMs: 0,
        distanceM: 0,
        elapsed: Duration.zero,
        activeAlert: RideAlert.none,
        restoredFromPreviousSession: false,
      );

      await _persistenceCoordinator.persistRecordingState(ride);
      _inService = await _hostInService(ride.id);
      WidgetsBinding.instance.addObserver(this);
      if (_userInitiated && !_batterySaver) {
        await WakelockPlus.enable();
      }
      await HapticService.rideStart();
      _openStreams();
      _startTimer();
      _persistenceCoordinator.startFlushTimer();
      _sessionLive = true;
      // Password link on: every ride shares to it, no Share tap needed (a
      // phone that falls out of a pocket can't tap Share).
      if (await _liveCoordinator.publicLinkOn()) {
        unawaited(enableLiveSharing());
      }
    } catch (e, stack) {
      // §90.C9: a throw anywhere above used to leave status stuck at
      // `starting` — Start was then blocked until the app was restarted.
      // Undo whatever got set up and go back to idle with a reason.
      debugPrint('[RideRecording] startRide failed: $e\n$stack');
      await _subs.cancel();
      _elapsedTimer?.cancel();
      _elapsedTimer = null;
      _persistenceCoordinator.dispose();
      _sessionLive = false;
      WidgetsBinding.instance.removeObserver(this);
      await _endHosting();
      try {
        await WakelockPlus.disable();
      } catch (e, st) {
        reportSilently(e, st, where: 'ride.wakelockDisable');
      }
      try {
        await _persistenceCoordinator.clearRecordingState();
        if (inserted != null) await _rideDao.delete(inserted.id);
      } catch (e, st) {
        reportSilently(e, st, where: 'ride.startFailedCleanup');
      }
      if (mounted) {
        state = const RideRecordingState(error: kStartFailedRecordingError);
      }
    } finally {
      _latch.exit();
    }
  }

  /// Best effort: battery_plus can be missing or slow on some devices.
  Future<void> _readCharging() async {
    final s = await BatteryService.getBatteryState().timeout(
        const Duration(seconds: 2),
        onTimeout: () => BatteryState.unknown);
    if (s == BatteryState.unknown) return;
    _chargingAtStart = s == BatteryState.charging || s == BatteryState.full;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _appForeground = state == AppLifecycleState.resumed;
    if (this.state.status != RecordingStatus.active &&
        this.state.status != RecordingStatus.paused) {
      return;
    }
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive ||
        state == AppLifecycleState.detached ||
        state == AppLifecycleState.hidden) {
      unawaited(_persistenceCoordinator.flushPointBuffer());
      unawaited(_persistenceCoordinator.persistElapsed(this.state.elapsed,
          detector: _detector, force: true));
    }
    if (state == AppLifecycleState.resumed && _serviceLost) {
      unawaited(_rehost());
    }
  }

  /// Hosts the ride in the foreground-task service so the recording outlives
  /// the UI (B5). False on iOS or when the service can't start.
  Future<bool> _hostInService(String rideId) {
    final l10n = resolveL10n(_ref.read(appLocaleProvider));
    return AutoTrackingService.instance.beginManualRide(
      rideId,
      title: _userInitiated ? l10n.rideRecordingActive : l10n.rideDetected,
      text: _userInitiated
          ? l10n.recordingNotificationTextUser
          : l10n.recordingNotificationTextAuto,
    );
  }

  Future<void> _endHosting() async {
    _inService = false;
    _serviceLost = false;
    await AutoTrackingService.instance.endManualRide();
  }

  /// The once-every-30-s check behind "Recording stopped, tap to resume"
  /// for a service that died while this UI lives on: in the background the
  /// UI's own GPS stream gets nothing without a foreground service.
  Future<void> _checkServiceAlive() async {
    if (await AutoTrackingService.isServiceRunning() || !_inService) return;
    _inService = false;
    _serviceLost = true;
    try {
      await NotificationService.instance.showRecordingStopped();
    } catch (e) {
      debugPrint('[RideRecording] stopped notice failed: $e');
    }
  }

  /// Back in the foreground after the service died: host the ride again and
  /// reopen the streams (under geolocator's notification if hosting fails).
  Future<void> _rehost() async {
    if (state.status != RecordingStatus.active || !_latch.tryEnter()) return;
    try {
      _serviceLost = false;
      _inService = await _hostInService(state.ride!.id);
      if (!mounted || state.status != RecordingStatus.active) return;
      _openStreams();
      unawaited(NotificationService.instance
          .cancel(NotificationService.recordingStoppedId)
          .catchError((Object _) {}));
    } finally {
      _latch.exit();
    }
  }

  /// Opens the GPS + IMU subscriptions, replacing any already open
  /// (§90.C1/C5 — see [RecordingSubscriptions]).
  bool get _batterySaver => _ref.read(batterySaverProvider);

  /// Flips off-road mode mid-ride; the detector reads it at impact time.
  void setTerrain(RideTerrain terrain) {
    _ref.read(rideTerrainProvider.notifier).state = terrain;
    _sensorCoordinator.impactDetector.offRoad = terrain == RideTerrain.offRoad;
  }

  /// Flips battery saver mid-ride: re-opens GPS with the new settings and
  /// drops/restores the screen wakelock. Only an active ride has either.
  Future<void> setBatterySaver(bool on) async {
    _ref.read(batterySaverProvider.notifier).state = on;
    if (state.status != RecordingStatus.active || state.transitionPending) {
      return;
    }
    _openStreams();
    if (!_userInitiated) return;
    on ? await WakelockPlus.disable() : await WakelockPlus.enable();
  }

  void _openStreams() {
    _subs.open(() => [
          _listenLocation(),
          ..._listenSensors(),
        ]);
  }

  StreamSubscription<Position> _listenLocation() {
    // Notification text is fixed when the stream starts, so a snapshot of the
    // rider's language is right here — there is no widget to rebuild.
    final l10n = resolveL10n(_ref.read(appLocaleProvider));
    final saver = _batterySaver;
    final (:accuracy, :distanceFilter, :intervalMs) =
        rideLocationProfile(saver: saver, userInitiated: _userInitiated);
    _distanceFilter = distanceFilter;

    final settings = Platform.isIOS
        ? AppleSettings(
            accuracy: accuracy,
            distanceFilter: distanceFilter,
            activityType: ActivityType.automotiveNavigation,
            pauseLocationUpdatesAutomatically: false,
            // Off: the blue pill took Google Maps' place in the Dynamic Island.
            // iOS only honours this with "Always" location access.
            showBackgroundLocationIndicator: false,
            allowBackgroundLocationUpdates: true,
          )
        : AndroidSettings(
            accuracy: accuracy,
            distanceFilter: distanceFilter,
            forceLocationManager: false,
            intervalDuration: Duration(milliseconds: intervalMs),
            // Hosted in the foreground-task service (B5), that service is
            // the location foreground service; a second one would only
            // duplicate its notification.
            foregroundNotificationConfig: _inService
                ? null
                : ForegroundNotificationConfig(
                    notificationText: _userInitiated
                        ? l10n.recordingNotificationTextUser
                        : l10n.recordingNotificationTextAuto,
                    notificationTitle: _userInitiated
                        ? l10n.rideRecordingActive
                        : l10n.rideDetected,
                    enableWakeLock: true,
                  ),
          );
    return Geolocator.getPositionStream(locationSettings: settings).listen(
      _onPosition,
      // A location-service error (GPS switched off mid-ride, say) used to be
      // unhandled. The ride carries on; fixes resume if the service does.
      onError: (Object e) => debugPrint('[RideRecording] position error: $e'),
    );
  }

  List<StreamSubscription<Object?>> _listenSensors() {
    void onSensorError(Object e) =>
        debugPrint('[RideRecording] sensor error: $e');
    return [
      userAccelerometerEventStream(
        samplingPeriod: SensorConstants.imuSamplingPeriod,
      ).listen(_onSensor, onError: onSensorError),
      gyroscopeEventStream(
        samplingPeriod: SensorConstants.imuSamplingPeriod,
      ).listen(_onGyro, onError: onSensorError),
      if (_sensorCoordinator.impactDetectionEnabled)
        accelerometerEventStream(
          samplingPeriod: SensorConstants.imuSamplingPeriod,
        ).listen(_onGravity, onError: onSensorError),
    ];
  }

  void _onGyro(GyroscopeEvent event) {
    if (state.status != RecordingStatus.active) return;
    _sensorCoordinator.onGyroEvent(event);
  }

  void _onGravity(AccelerometerEvent event) {
    if (state.status != RecordingStatus.active) return;
    _sensorCoordinator.onGravityEvent(event);
  }

  void _onSensor(UserAccelerometerEvent event) {
    if (state.status != RecordingStatus.active) return;
    _sensorCoordinator.onAccelEvent(
      event: event,
      detector: _detector,
      onUiPush: (filteredAccel) {
        if (mounted) {
          state = state.copyWith(
            sensorAccelMs2: filteredAccel,
            imuAxisCalibrated: _sensorCoordinator.axisCalibrator.isCalibrated,
          );
        }
      },
      onAlertTriggered: (alert) {
        if (mounted) {
          _activeAlertAt = DateTime.now();
          state = state.copyWith(activeAlert: alert);
        }
      },
    );
  }

  /// [activeAlert] with transient alerts expired after [_alertTtl]. Fatigue
  /// is left sticky, as before: the detector re-raises it every 10 s, and
  /// expiring it would make the banner blink.
  RideAlert _alertAfterTtl(DateTime now) {
    final current = state.activeAlert;
    if (current != RideAlert.hardBraking &&
        current != RideAlert.rapidAccel &&
        current != RideAlert.overspeed) {
      return current;
    }
    final setAt = _activeAlertAt;
    if (setAt != null && now.difference(setAt) < _alertTtl) return current;
    return RideAlert.none;
  }

  /// One resolved impact (shadow mode): saved with where the phone was and
  /// what it was doing, for the after-ride card and calibration. Never
  /// alarms. Fire-and-forget: a failed insert costs one data point, never
  /// the ride.
  void _onImpactCandidate(ImpactCandidate candidate, Uint8List? window) {
    final ride = state.ride;
    if (ride == null) return;
    final last = _lastPoint;
    final row = impactEventRowFromCandidate(
      candidate: candidate,
      id: _uuid.v4(),
      rideId: ride.id,
      userId: ride.userId,
      lat: last?.lat,
      lng: last?.lng,
      placement: _placement,
      appForeground: _appForeground,
      charging: _chargingAtStart,
      sampleRateHz: _sensorCoordinator.achievedImuRateHz,
      imu: window,
    );
    unawaited(_impactEventDao.insert(row).catchError((Object e) {
      debugPrint('[RideRecording] impact event not saved: $e');
    }));
  }

  /// What the ride row keeps about the sensors (schema v28): where the phone
  /// rode, and the IMU rate the OS actually delivered.
  Map<String, dynamic> _sensorSummary() => {
        if (_placement != PhonePlacement.unknown)
          'phone_placement': _placement.wire,
        if (_sensorCoordinator.achievedImuRateHz != null)
          'imu_rate_hz':
              (_sensorCoordinator.achievedImuRateHz! * 10).round() / 10,
      };

  /// A tier-2 crash from [ImpactDetector]. Same confidence gate the GPS
  /// crash path had: don't act on a signal derived from garbage sensor data.
  void _onImpactCrash(CrashSignal signal) {
    if (!mounted || state.status != RecordingStatus.active) return;
    final confidence =
        _sensorCoordinator.estimator.currentState?.confidence ?? 100;
    if (confidence < SensorConstants.minConfidenceForCrashAlert) return;
    _lastCrashSignal = signal;
    unawaited(_onCrashDetected());
  }

  void _onPosition(Position pos) {
    if (state.status != RecordingStatus.active) return;

    // NaN compares false against everything, so `< 0` alone let it through
    // (issues §101.R10).
    final rawSpeedMs = (pos.speed.isFinite && pos.speed > 0) ? pos.speed : 0.0;
    final timestamp = pos.timestamp;

    if (!pos.accuracy.isFinite ||
        pos.accuracy > SensorConstants.maxGpsAccuracyM) {
      _gpsDropped++;
      return;
    }
    _gpsKept++;

    double rawDist = 0;
    double deltaT = 0;

    final segmentStart = _skipNextDistanceDelta;
    final prevPoint = segmentStart ? null : _lastPoint;
    if (prevPoint != null) {
      deltaT =
          timestamp.difference(prevPoint.timestamp).inMilliseconds / 1000.0;
      final result = _calculator.calculate(
        prev: prevPoint,
        currentSpeedMs: rawSpeedMs,
        currentLat: pos.latitude,
        currentLng: pos.longitude,
        currentTime: timestamp,
      );
      rawDist = result.distanceDeltaM;
    }
    _skipNextDistanceDelta = false;

    // Speed/distance sanity rules, shared with the auto-detection replay —
    // including the Doppler distance cap (§90.C12). See [evaluateFix].
    final k = evaluateFix(
      rawSpeedMs: rawSpeedMs,
      prev: prevPoint == null
          ? null
          : prevFixOf(prevPoint.speedMs,
              acceleration: prevPoint.acceleration, clamped: _lastFixClamped),
      rawDistanceM: rawDist,
      deltaTSeconds: deltaT,
      accuracyM: pos.accuracy,
    );
    _lastFixClamped = k.clamped;
    final speedMs = k.speedMs;
    final distDelta = k.distanceDeltaM;
    final accel = k.acceleration;
    final jerk = k.jerk;

    // A clamped or rejected fix never sets the max (#257).
    if (!k.clamped && speedMs <= SensorConstants.maxPlausibleSpeedMs) {
      if (speedMs > _maxSpeedAny) _maxSpeedAny = speedMs;
      if (countsTowardMaxSpeed(pos.accuracy) && speedMs > _maxSpeedGated) {
        _maxSpeedGated = speedMs;
      }
    }
    _speedSum += speedMs;
    _speedCount++;

    // Never difference a heading across a pause.
    if (segmentStart) _cornering.restartHistory();
    final reading = _cornering.addFix(
      time: timestamp,
      speedMs: speedMs,
      headingDeg: pos.heading.isFinite ? pos.heading : null,
    );
    _maybePublishLean(DateTime.now());

    if (_lastFixTime != null) {
      final gapMs = timestamp.difference(_lastFixTime!).inMilliseconds;
      if (gapMs > 0) {
        _movingMilliseconds += movingMsForGap(
          gapMs: gapMs,
          prevSpeedMs: _lastPoint?.speedMs ?? 0,
          speedMs: speedMs,
          distanceM: distDelta,
          maxGapSeconds: _maxMovingGapSeconds,
        );
        _movingSeconds = (_movingMilliseconds / 1000).round();
      }
    }
    _lastFixTime = timestamp;
    _lastFixSeen = DateTime.now();
    _idleWatch.addFix(timestamp, speedMs);

    _sensorCoordinator.pairGpsAccel(accel);
    // Wall clock, not the fix's own timestamp: the impact detector's IMU
    // samples are stamped on arrival, and the two must share one clock.
    _sensorCoordinator.onGpsSpeed(DateTime.now(), speedMs);

    _totalDistance += distDelta;
    final periodType = speedMs < 1 ? 'idle' : 'moving';

    _sensorCoordinator.estimator.addGpsSample(
      timestamp: timestamp,
      lat: pos.latitude,
      lng: pos.longitude,
      speedMs: speedMs,
      accuracyM: pos.accuracy,
      headingDeg: pos.heading.isFinite ? pos.heading : null,
      altitudeM: pos.altitude,
      accelerationMs2: accel,
    );
    final vehicleState = _sensorCoordinator.estimator.currentState;

    final point = RidePointEntity(
      rideId: state.ride!.id,
      timestamp: timestamp,
      lat: pos.latitude,
      lng: pos.longitude,
      speedMs: speedMs,
      acceleration: accel,
      jerk: jerk,
      altitudeM: pos.altitude,
      headingDeg: vehicleState?.headingDeg,
      confidence: vehicleState?.confidence,
      imuQuality: vehicleState?.imuQuality,
      isCornering: vehicleState?.isCornering,
    );

    _lastPoint = point;

    // 1 Hz relay to the live viewer over RTDB; a no-op unless sharing. Only
    // reached while recording is active — fixes stop arriving on pause.
    _liveCoordinator.offerLocation(LocationSample(
      lat: point.lat,
      lng: point.lng,
      speedMs: point.speedMs,
      headingDeg: point.headingDeg,
      accuracyM: point.accuracyM,
    ));

    // The first fix after a resume is always persisted, marked as starting
    // a segment, so a restore never bridges the pause gap (§90.C6). The
    // cadence policy is still consulted so its own clock advances.
    final cadenceSays = _cadencePolicy.shouldPersist(
        timestamp: timestamp, vehicleState: vehicleState);
    final markSegment = _nextFixStartsSegment;
    if (cadenceSays || markSegment) {
      _nextFixStartsSegment = false;
      _persistenceCoordinator.enqueuePoint({
        'ride_id': point.rideId,
        'timestamp': point.timestamp.toIso8601String(),
        'lat': point.lat,
        'lng': point.lng,
        'speed_ms': point.speedMs,
        'acceleration': point.acceleration,
        'jerk': point.jerk,
        'altitude_m': point.altitudeM,
        'period_type': periodType,
        'accuracy_m': pos.accuracy,
        'heading_deg': point.headingDeg,
        'confidence': point.confidence,
        'imu_quality': point.imuQuality,
        'is_cornering':
            point.isCornering == null ? null : (point.isCornering! ? 1 : 0),
        if (markSegment) 'segment_start': 1,
      });
    }

    // Crash detection is off this path (it could never fire here — §78.1);
    // it lives in ImpactDetector, behind crashAlertsEnabled. Brake/
    // accel counts belong to the IMU once its axis is calibrated, and to
    // this GPS path before that — never both (§78.3).
    // Read per fix, so a limit changed mid-ride applies to the alert and coach.
    _detector.overspeedThreshold = _ref.read(overspeedLimitProvider) / 3.6;
    final alert = _detector.detect(
      jerk: jerk,
      accel: accel,
      speedMs: speedMs,
      elapsedSeconds: state.elapsed.inSeconds,
      at: timestamp,
      detectCrash: false,
      countLongitudinal: !_sensorCoordinator.axisCalibrator.isCalibrated,
    );

    if (alert != RideAlert.none && alert != state.activeAlert) {
      HapticService.alertPattern();
    }

    final RideAlert alertToShow;
    if (alert != RideAlert.none) {
      _activeAlertAt = DateTime.now();
      alertToShow = alert;
    } else {
      alertToShow = _alertAfterTtl(DateTime.now());
    }
    final here = LatLng(pos.latitude, pos.longitude);
    _appendToPolyline(here);

    state = state.copyWith(
      currentSpeedMs: speedMs,
      maxSpeedMs: _maxSpeed,
      distanceM: _totalDistance,
      movingSeconds: _movingSeconds,
      polyline: _polyline,
      polylineVersion: state.polylineVersion + 1,
      currentPosition: here,
      activeAlert: alertToShow,
      confidence: vehicleState?.confidence,
      cornering: reading,
      clearCornering: reading == null,
      peaks: _cornering.peaks,
    );
  }

  /// Pushes the ride's left/right lean peaks to the lean home widget when one
  /// has grown, at most every [_leanWidgetInterval] (or always, with
  /// [force], at the end of a ride).
  void _maybePublishLean(DateTime now, {bool force = false}) {
    final peaks = _cornering.peaks;
    final left = peaks.maxLeanLeftDeg ?? 0;
    final right = peaks.maxLeanRightDeg ?? 0;
    final grew = left > _leanWidgetLeft + 0.5 || right > _leanWidgetRight + 0.5;
    if (!force && !grew) return;
    final last = _leanWidgetAt;
    if (!force && last != null && now.difference(last) < _leanWidgetInterval) {
      return;
    }
    _leanWidgetAt = now;
    _leanWidgetLeft = left;
    _leanWidgetRight = right;
    unawaited(HomeWidgetService.instance
        .publishApexHunter(maxLeanLeft: left, maxLeanRight: right));
  }

  void _startTimer() {
    _elapsedTimer?.cancel();
    _elapsedTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (state.status == RecordingStatus.active) {
        // Expire stale alerts here too: a stopped bike gets no GPS fixes
        // (distance filter), so _onPosition alone can't be relied on.
        state = state.copyWith(
          elapsed:
              _accumulatedDuration + DateTime.now().difference(_activeStart!),
          activeAlert: _alertAfterTtl(DateTime.now()),
          // No fix for a while means stopped (or no signal): the cockpit must
          // not keep showing the last riding speed.
          currentSpeedMs: _lastFixSeen != null &&
                  DateTime.now().difference(_lastFixSeen!).inSeconds >=
                      staleSpeedSeconds(_distanceFilter)
              ? 0
              : null,
          // A once-a-second tick is not the thing that resolved an error.
          keepError: true,
        );
        unawaited(_persistenceCoordinator.persistElapsed(state.elapsed,
            detector: _detector));
        // Beats go on after the service is lost: the plugin may restart it,
        // and the restarted handler must see the UI is still recording.
        if (_inService || _serviceLost) AutoTrackingService.sendUiBeat();
        if (_inService && state.elapsed.inSeconds % 30 == 0) {
          unawaited(_checkServiceAlive());
        }
        _checkForgottenRide();
      }
    });
  }

  void _resetIdleWatch() {
    _idleWatch = ForgottenRideWatch(DateTime.now());
    if (_forgottenNotified) _cancelForgottenNotice();
    _forgottenNotified = false;
  }

  /// "Still riding?" once per stop of [ForgottenRideWatch.idleLimit] or more;
  /// taken back as soon as the bike moves again.
  void _checkForgottenRide() {
    final stoppedAt = _idleWatch.cutoff(DateTime.now());
    if (stoppedAt == null) {
      if (_forgottenNotified) {
        _forgottenNotified = false;
        _cancelForgottenNotice();
      }
      return;
    }
    if (_forgottenNotified) return;
    _forgottenNotified = true;
    unawaited(NotificationService.instance
        .showForgottenRide(stoppedAt)
        .catchError((Object e) =>
            debugPrint('[RideRecording] forgotten-ride notice failed: $e')));
  }

  void _cancelForgottenNotice() => unawaited(NotificationService.instance
      .cancel(NotificationService.forgottenRideId)
      .catchError((Object _) {}));

  /// When the bike stopped, if it has sat still for
  /// [ForgottenRideWatch.idleLimit] since: the point the end-ride sheet
  /// offers to cut a forgotten ride back to. Null while riding.
  DateTime? get forgottenRideCutoff => state.status == RecordingStatus.idle
      ? null
      : _idleWatch.cutoff(DateTime.now());

  /// Ride time right now (pauses excluded), finer than
  /// [RideRecordingState.elapsed], which only moves on the 1 Hz timer.
  Duration get activeRideTime => _activeStart == null
      ? state.elapsed
      : _accumulatedDuration + DateTime.now().difference(_activeStart!);

  Future<void> enableLiveSharing() async {
    final wasEnabled = _liveCoordinator.isLiveShareEnabled;
    unawaited(_persistenceCoordinator.setSharingStopped(false));
    final token = await _liveCoordinator.enableLiveSharing(
      uid: _ref.read(currentUserProvider)?.uid,
      rideId: state.ride?.id,
      lastLat: _lastPoint?.lat,
      lastLng: _lastPoint?.lng,
      currentSpeedMs: state.currentSpeedMs,
      crashDetected: state.crashDetected,
      status: state.status,
    );
    if (token != null && state.liveSessionToken != token) {
      state = state.copyWith(liveSessionToken: token);
    }
    // Only start the ticking timer once, the first time sharing turns on —
    // it reads state fresh on every tick (see startPeriodicPublishing's doc
    // comment), so it doesn't need restarting just because this was called
    // again on an already-shared ride.
    if (!wasEnabled && _liveCoordinator.isLiveShareEnabled) {
      _startLiveSessionTimer();
    }
  }

  /// "Stop sharing now" — revokes the live link without ending the ride
  /// (§78.7). See [LiveSessionCoordinator.stopSharingNow].
  Future<void> stopLiveSharing() async {
    if (state.liveSessionToken == null &&
        !_liveCoordinator.isLiveShareEnabled) {
      return;
    }
    state = state.copyWith(clearLiveSessionToken: true);
    unawaited(_persistenceCoordinator.setSharingStopped(true));
    await _liveCoordinator.stopSharingNow(
      uid: _ref.read(currentUserProvider)?.uid,
    );
  }

  /// Builds the periodic live-share publish closure, reading `state` and
  /// `_lastPoint` fresh on every tick rather than once at setup time.
  void _startLiveSessionTimer() {
    _liveCoordinator.startPeriodicPublishing(
      onTick: () => _liveCoordinator.publishLiveSession(
        uid: _ref.read(currentUserProvider)?.uid,
        rideId: state.ride?.id,
        lastLat: _lastPoint?.lat,
        lastLng: _lastPoint?.lng,
        currentSpeedMs: state.currentSpeedMs,
        crashDetected: state.crashDetected,
        status: state.status,
      ),
    );
  }

  Future<void> pauseRide() async {
    if (state.status != RecordingStatus.active) return;
    if (!_latch.tryEnter()) return;
    state = state.copyWith(transitionPending: true, keepError: true);
    try {
      // Cancel, not `.pause()` (§90.C1): a paused broadcast subscription
      // buffers every fix and IMU sample and replays them all on resume, so
      // whatever the bike did while paused (a van ride) was counted. The
      // status flip comes first so nothing arriving mid-cancel is processed.
      _accumulatedDuration = elapsedAtPause(
        accumulated: _accumulatedDuration,
        activeStart: _activeStart,
        now: DateTime.now(),
        lastTick: state.elapsed,
      );
      _activeStart = null;
      state = state.copyWith(
          status: RecordingStatus.paused,
          elapsed: _accumulatedDuration,
          keepError: true);
      await _subs.cancel();
      await _endHosting();
      await _persistenceCoordinator.flushPointBuffer();
      // Stop the live-share tick — otherwise it keeps republishing a stale
      // fix (and burning battery/network) for as long as the ride sits paused.
      // One best-effort publish lets a live viewer see "paused" instead of
      // just going quiet; not awaited since pausing must never wait on the
      // network.
      if (_liveCoordinator.isLiveShareEnabled) {
        _liveCoordinator.pausePeriodicPublishing();
        unawaited(_liveCoordinator.publishLiveSession(
          uid: _ref.read(currentUserProvider)?.uid,
          rideId: state.ride?.id,
          lastLat: _lastPoint?.lat,
          lastLng: _lastPoint?.lng,
          currentSpeedMs: state.currentSpeedMs,
          crashDetected: state.crashDetected,
          status: state.status,
        ));
      }
      await _persistenceCoordinator.persistElapsed(state.elapsed,
          detector: _detector, force: true);
    } finally {
      _latch.exit();
      if (mounted) {
        state = state.copyWith(transitionPending: false, keepError: true);
      }
    }
  }

  Future<void> resumeRide() async {
    if (state.status != RecordingStatus.paused) return;
    // Claimed synchronously, before the first await (§90.C5): two taps
    // landing together both used to pass the status check and each open a
    // full set of subscriptions.
    if (!_latch.tryEnter()) return;
    state = state.copyWith(transitionPending: true, keepError: true);

    try {
      final coldStart = !_sessionLive;
      if (coldStart) {
        final blocked = await _recordingBlockedReason();
        if (blocked != null) {
          state =
              state.copyWith(error: blocked.message, blockKind: blocked.kind);
          return;
        }
      }
      if (!mounted || state.status != RecordingStatus.paused) return;

      _activeStart = DateTime.now();
      _resetIdleWatch();
      _skipNextDistanceDelta = true;
      _nextFixStartsSegment = true;
      // The first fix after a resume must not credit the paused interval as
      // moving time (it would, via movingMsForGap, if both ends were moving).
      _lastFixTime = null;
      _userInitiated = true;

      if (coldStart) {
        if (!_batterySaver) await WakelockPlus.enable();
        _startTimer();
        _persistenceCoordinator.startFlushTimer();
        _sessionLive = true;
      }
      _inService = await _hostInService(state.ride!.id);
      // Status first, then a fresh subscription set: a new subscription on a
      // broadcast stream sees only what happens from now on (§90.C1).
      state = state.copyWith(
        status: RecordingStatus.active,
        restoredFromPreviousSession: false,
      );
      _openStreams();
      // pauseRide() suspended the live-share tick (or this is a cold resume
      // with sharing on), so restart it.
      if (_liveCoordinator.isLiveShareEnabled) {
        _startLiveSessionTimer();
      } else if (coldStart &&
          await _liveCoordinator.publicLinkOn() &&
          !await _persistenceCoordinator.isSharingStopped()) {
        // A kill tore sharing down; the password link shares every ride,
        // unless the rider stopped sharing this one.
        unawaited(enableLiveSharing());
      }
    } finally {
      _latch.exit();
      if (mounted) {
        state = state.copyWith(transitionPending: false, keepError: true);
      }
    }
  }

  /// Stops the recording machinery: subscriptions, timers, observers.
  /// Shared by [cancelRide] and [stopRide].
  Future<void> _stopMachinery() async {
    await _subs.cancel();
    _elapsedTimer?.cancel();
    _elapsedTimer = null;
    _sessionLive = false;
    await _endHosting();
  }

  Future<void> cancelRide() async {
    if (state.status != RecordingStatus.active &&
        state.status != RecordingStatus.paused) {
      return;
    }
    if (!await _latch.enterWhenFree()) return;
    // The transition we waited on may have ended the ride already.
    if (state.status != RecordingStatus.active &&
        state.status != RecordingStatus.paused) {
      _latch.exit();
      return;
    }
    try {
      final ride = state.ride;

      await _stopMachinery();
      _persistenceCoordinator.dispose();
      _crashCoordinator.dispose();
      // Not awaited, as in stopRide(): a notification plugin failure must not
      // skip the delete and the marker clear below (Crashlytics 2026-11-11).
      unawaited(NotificationService.instance.cancelCrashAlert());
      _cancelForgottenNotice();
      WidgetsBinding.instance.removeObserver(this);

      await _tearDownLiveShare();
      await WakelockPlus.disable();
      // Tombstoned, not just deleted (§90.C10): a crash ride is uploaded the
      // moment crash detection fires, so a discarded one would otherwise be
      // pulled straight back down by the next sync.
      if (ride != null) {
        await _rideDao.deleteWithTombstone(ride.id, userId: ride.userId);
      }
      // Marker last: if the delete throws, the next launch still finds the
      // ride and offers it back rather than leaving an orphan `active` row.
      await _persistenceCoordinator.clearRecordingState();

      state = const RideRecordingState();
    } finally {
      _latch.exit();
    }
  }

  /// Ends the ride. With [endAt] (from [forgottenRideCutoff]) the ride is cut
  /// back to that moment first: the fixes after it are dropped and its
  /// distance, speeds, time and elevation cover only what was ridden.
  Future<String?> stopRide({DateTime? endAt}) async {
    if (state.status != RecordingStatus.active &&
        state.status != RecordingStatus.paused) {
      return null;
    }
    if (!await _latch.enterWhenFree()) return null;
    if (state.status != RecordingStatus.active &&
        state.status != RecordingStatus.paused) {
      _latch.exit();
      return null;
    }
    state = state.copyWith(transitionPending: true, keepError: true);

    final ride = state.ride!;
    var finalized = false;
    try {
      // Before the streams close: an impact inside its 25 s window — likely
      // if the rider ends the ride right after a fall — is saved, not lost.
      _sensorCoordinator.flushPendingImpact();
      await _stopMachinery();
      // Flush BEFORE dispose. dispose() fires its own unawaited flush, which
      // empties the buffer synchronously — so an awaited flush placed after it
      // found nothing to wait on, and a failed insert would re-queue the last
      // fixes into a buffer nobody reads again.
      await _persistenceCoordinator.flushPointBuffer();
      _persistenceCoordinator.dispose();
      // Same as cancelRide(): a crash countdown still running when the rider
      // taps Stop would otherwise keep ticking and dispatch an emergency alert
      // ~60 s later for a ride the rider just ended by hand.
      _crashCoordinator.dispose();
      unawaited(NotificationService.instance.cancelCrashAlert());
      _cancelForgottenNotice();
      WidgetsBinding.instance.removeObserver(this);

      await _tearDownLiveShare();
      await WakelockPlus.disable();

      final cutTime = endAt == null ? null : await _cutRideAt(ride.id, endAt);

      // §90.C8: finalize first, recovery marker last. The marker used to be
      // cleared before the row was finalized, so a kill in between left the
      // ride `active` forever — out of history, never synced, unrecoverable.
      final finalStats = {
        ..._buildFinalStats(
          elevation: await _elevationFor(ride.id),
          endTime: endAt,
          duration: cutTime,
        ),
        ..._sensorSummary(),
      };
      // Publish only if the ride measured any cornering, so a short ride
      // through town doesn't wipe the last real ride's figures to 0°.
      if (_cornering.peaks.maxLeanDeg != null) {
        _maybePublishLean(DateTime.now(), force: true);
      }
      await runStopSequence(
        finalize: () async {
          await _rideDao.finalizeRide(ride.id, finalStats);
          finalized = true;
        },
        afterFinalize: () async {
          unawaited(AnalyticsService.instance.log(AnalyticsEvent.rideEnded,
              param: AnalyticsParam.source,
              value: ride.isAuto ? 'auto' : 'manual'));
          await BikeDao().incrementStats(ride.bikeId, _totalDistance);
        },
        clearMarker: _persistenceCoordinator.clearRecordingState,
      );
    } catch (e, stack) {
      debugPrint('[RideRecording] stopRide failed: $e\n$stack');
      if (!finalized) {
        // Finalizing failed: the marker is still set (see runStopSequence),
        // so the next launch restores this ride rather than losing it.
        _latch.exit();
        if (mounted) state = const RideRecordingState();
        return null;
      }
      // Finalized, but a post-finalize step (odometer) failed — the ride
      // itself is safe and complete, so carry on to the summary.
    }

    try {
      _ref.invalidate(garageProvider);
      // Simple Home's km tile and Rides tab read this; it isn't autoDispose.
      _ref.invalidate(rideHistoryProvider(ride.bikeId));
      // Cached from before this ride; "Change bike" compares against it.
      _ref.invalidate(latestCompletedRideIdProvider);
      unawaited(_persistenceCoordinator.updatePublicStats(ride.userId));
      unawaited(GpsDropLog.record(ride.id, kept: _gpsKept, dropped: _gpsDropped)
          .catchError((Object e) => debugPrint('[RideRecording] gps log: $e')));
      unawaited(HomeWidgetService.instance.refreshFromLocalData());
      // The ride moved the odometer: anything it pushed past "due soon" or
      // "overdue" is notified now ("You just passed your oil interval").
      MaintenanceAlerts.instance.scheduleEvaluate();
      unawaited(_persistenceCoordinator.publishSegmentBaselines(
          ride.id, ride.startTime));

      await HapticService.rideStop();
    } finally {
      _latch.exit();
      if (mounted) state = const RideRecordingState();
    }
    // Back the ride up now: MIUI may freeze the app before the 5-minute
    // timer fires (critique oct27 #6). `_isSyncing` drops a duplicate pass.
    unawaited(_ref.read(syncManagerProvider).sync());
    return ride.id;
  }

  /// The ride summary columns — see [buildFinalRideStats]. Shared by
  /// [stopRide] and [_onCrashDetected] (§69.O10).
  Map<String, dynamic> _buildFinalStats({
    ({double gainM, double lossM})? elevation,
    DateTime? endTime,
    Duration? duration,
  }) =>
      buildFinalRideStats(
        endTime: endTime ?? DateTime.now(),
        distanceM: _totalDistance,
        maxSpeedMs: _maxSpeed,
        speedSum: _speedSum,
        speedCount: _speedCount,
        movingMilliseconds: _movingMilliseconds,
        movingSeconds: _movingSeconds,
        durationSeconds: (duration ?? state.elapsed)
            .inSeconds
            .clamp(0, state.elapsed.inSeconds),
        hardBrakeCount: _detector.hardBrakeCount,
        rapidAccelCount: _detector.rapidAccelCount,
        highJerkCount: _detector.highJerkCount,
        overspeedCount: _detector.overspeedCount,
        corneringPeaks: _cornering.peaks,
        elevation: elevation,
      );

  /// Gain/loss from this ride's stored altitude samples — read after the
  /// point buffer is flushed. Best effort: a failure leaves the columns NULL
  /// for `ElevationBackfill` to fill on a later start.
  Future<({double gainM, double lossM})?> _elevationFor(String rideId) async {
    try {
      return rideElevationGainLoss(await _pointDao.getAltitudesForRide(rideId));
    } catch (e) {
      debugPrint('[RideRecording] elevation failed: $e');
      return null;
    }
  }

  /// Resets the running totals from the ride's stored [points] (in time
  /// order), as a restore after a kill and a forgotten-ride cut both need.
  ({List<StoredFix> fixes, RideResumeAggregates aggregates}) _rebuildTotals(
      List<Map<String, dynamic>> points) {
    final fixes = <StoredFix>[
      for (final p in points)
        (
          time: DateTime.parse(p['timestamp'] as String),
          lat: (p['lat'] as num).toDouble(),
          lng: (p['lng'] as num).toDouble(),
          speedMs: (p['speed_ms'] as num?)?.toDouble() ?? 0,
          accuracyM: (p['accuracy_m'] as num?)?.toDouble(),
        ),
    ];
    // Pause gaps are skipped via the persisted segment markers (§90.C6).
    final aggregates = rebuildRideAggregates(
      fixes,
      segmentStartIndices: {
        for (var i = 0; i < points.length; i++)
          if ((points[i]['segment_start'] as num?) == 1) i,
      },
    );

    _totalDistance = aggregates.distanceM;
    _maxSpeedGated = aggregates.maxSpeedGatedMs;
    _maxSpeedAny = aggregates.maxSpeedAnyMs;
    _speedSum = aggregates.speedSum;
    _speedCount = aggregates.speedCount;
    _movingSeconds = aggregates.movingSeconds;
    _movingMilliseconds = _movingSeconds * 1000;
    return (fixes: fixes, aggregates: aggregates);
  }

  /// Drops the fixes after [endAt] and rebuilds the totals from the rest.
  /// Returns the ride time that is left. Paused or restored, when the clock
  /// stopped isn't known (a parked bike sends no fixes), so it comes from the
  /// kept fixes.
  Future<Duration> _cutRideAt(String rideId, DateTime endAt) async {
    final tail = DateTime.now().difference(endAt);
    await _pointDao.deleteAfter(rideId, endAt);
    final kept = _rebuildTotals(await _pointDao.getForRide(rideId)).aggregates;
    return state.status == RecordingStatus.active
        ? state.elapsed - tail
        : kept.recordedTime;
  }

  Future<void> restoreInterruptedRide() async {
    if (state.status != RecordingStatus.idle) return;

    final rideId = await _persistenceCoordinator.getSavedActiveRideId();
    if (rideId == null) return;
    // Before reading the points: the service may still be storing fixes for
    // this ride after the previous UI went away (B5).
    await AutoTrackingService.instance.endManualRide();
    unawaited(NotificationService.instance
        .cancel(NotificationService.recordingStoppedId)
        .catchError((Object _) {}));

    final row = await _rideDao.getById(rideId);
    if (row == null) {
      await _persistenceCoordinator.clearRecordingState();
      return;
    }

    if (row['status'] == RideStatus.completed.name) {
      await _persistenceCoordinator.clearRecordingState();
      return;
    }

    // The original answer isn't stored until the ride ends; the remembered
    // one is the best guess for a ride picked back up after a kill.
    _placement = row['is_auto'] == 1
        ? PhonePlacement.unknown
        : await PhonePlacementSetting.current();

    final points = await _pointDao.getForRide(rideId);
    if (points.length < 2) {
      // Tombstoned: a `crash` row may already have been uploaded (§90.C10).
      await _rideDao.deleteWithTombstone(rideId,
          userId: row['user_id'] as String?);
      await _persistenceCoordinator.clearRecordingState();
      return;
    }

    final (:fixes, :aggregates) = _rebuildTotals(points);
    _lastFixTime = null;
    _idleWatch = ForgottenRideWatch.fromFixes(
        [for (final f in fixes) (time: f.time, speedMs: f.speedMs)]);
    _forgottenNotified = false;

    final snapshotSeconds =
        await _persistenceCoordinator.getSavedElapsedSeconds();
    _accumulatedDuration = Duration(
      seconds: snapshotSeconds ?? aggregates.span.inSeconds,
    );
    _activeStart = null;

    _sensorCoordinator.reset();
    _detector.reset();
    // The counts from before the kill; a reset alone scored only the part
    // ridden after the restore (critique oct27 #12).
    await _persistenceCoordinator.restoreEventCounts(_detector);
    _detector.overspeedThreshold = _ref.read(overspeedLimitProvider) / 3.6;
    // The pre-restore peaks lived only in memory; the restored ride's lean
    // and g figures cover what is ridden after the resume.
    _cornering.reset();
    _leanWidgetAt = null;
    _leanWidgetLeft = 0;
    _leanWidgetRight = 0;
    _cadencePolicy.reset();

    final last = fixes.last;
    _lastPoint = RidePointEntity(
      rideId: rideId,
      timestamp: last.time,
      lat: last.lat,
      lng: last.lng,
      speedMs: last.speedMs,
    );
    _skipNextDistanceDelta = true;
    _nextFixStartsSegment = true;
    _sessionLive = false;
    _gpsKept = 0;
    _gpsDropped = 0;

    _polyline = <LatLng>[];
    _displayStride = 1;
    _fixCount = 0;
    for (final fix in fixes) {
      _appendToPolyline(LatLng(fix.lat, fix.lng));
    }

    state = RideRecordingState(
      status: RecordingStatus.paused,
      ride: RideModel.fromMap(row),
      polyline: _polyline,
      polylineVersion: 1,
      currentPosition: _polyline.isEmpty ? null : _polyline.last,
      maxSpeedMs: _maxSpeed,
      distanceM: _totalDistance,
      elapsed: _accumulatedDuration,
      restoredFromPreviousSession: true,
    );

    WidgetsBinding.instance.addObserver(this);
    await _persistenceCoordinator.persistElapsed(state.elapsed,
        detector: _detector, force: true);
    await _tearDownLiveShare();
  }

  Future<void> _onCrashDetected() async {
    if (state.crashDetected) return;
    state = state.copyWith(crashDetected: true, crashCountdown: 60);

    unawaited(_crashCoordinator.startCrashSequence(
      onTick: (secondsLeft) {
        if (mounted) state = state.copyWith(crashCountdown: secondsLeft);
      },
      onExpired: () async {
        await _crashCoordinator.dispatchEmergencyNotification(
          uid: _ref.read(currentUserProvider)?.uid,
          rideId: state.ride?.id,
          lastLat: _lastPoint?.lat,
          lastLng: _lastPoint?.lng,
        );
      },
    ));

    // Full stats, not just status + end_time: this may be the last write
    // the ride ever gets if the phone doesn't survive (§69.O10).
    await _rideDao.finalizeRide(state.ride!.id, {
      ..._buildFinalStats(),
      ..._sensorSummary(),
      'status': 'crash',
    });

    await _liveCoordinator.updateLiveSessionStatus(LiveSessionStatus.crash);

    // Push it up now, while the phone still works. Best-effort: SyncManager
    // no-ops when signed out or offline, and only uploads what its unsynced
    // query selects.
    unawaited(_ref.read(syncManagerProvider).sync());
  }

  Future<void> dismissCrashAlert() async {
    await _crashCoordinator.dismissCrashAlert(
      uid: _ref.read(currentUserProvider)?.uid,
      rideId: state.ride?.id,
      lastCrashSignal: _lastCrashSignal,
    );
    state = state.copyWith(crashDetected: false, crashCountdown: 60);

    // Status only: the ride is still recording (B12).
    if (state.ride != null) {
      await _rideDao.setStatus(state.ride!.id, RideStatus.active.name);
    }

    await _liveCoordinator.updateLiveSessionStatus(LiveSessionStatus.riding);
  }

  Future<void> _tearDownLiveShare() async {
    await _liveCoordinator.tearDownLiveShare(
      uid: _ref.read(currentUserProvider)?.uid,
      outbox: _ref.read(outboxServiceProvider),
      // A restored ride has no _lastPoint, only the reloaded track.
      lastLat: _lastPoint?.lat ?? state.currentPosition?.latitude,
      lastLng: _lastPoint?.lng ?? state.currentPosition?.longitude,
    );
  }

  @override
  void dispose() {
    unawaited(_subs.cancel());
    _elapsedTimer?.cancel();
    _crashCoordinator.dispose();
    _liveCoordinatorOrNull?.dispose();
    _persistenceCoordinator.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}

final rideHistoryProvider =
    FutureProvider.family<List<RideEntity>, String>((ref, bikeId) async {
  final dao = RideDao();
  final rows = await dao.getAllForBike(bikeId);
  return rows.map(RideModel.fromMap).toList();
});

final rideDetailProvider =
    FutureProvider.family<RideEntity?, String>((ref, rideId) async {
  final dao = RideDao();
  final row = await dao.getById(rideId);
  return row != null ? RideModel.fromMap(row) : null;
});

/// The id of the signed-in rider's most recently completed ride, or null if
/// they have none. Gates the "change bike" correction on the ride summary
/// screen to only the ride just finished — see `ChangeBikeControl`.
final latestCompletedRideIdProvider = FutureProvider<String?>((ref) async {
  final uid = ref.watch(currentUserProvider)?.uid;
  if (uid == null) return null;
  return RideDao().getMostRecentCompletedId(uid);
});
