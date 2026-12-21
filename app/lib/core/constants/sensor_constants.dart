class SensorConstants {
  SensorConstants._();

  // Event detection thresholds
  static const double hardBrakingThreshold = -4.0; // m/s²
  static const double rapidAccelThreshold = 4.0; // m/s²
  static const double highJerkThreshold = 10.0; // m/s³

  // Hysteresis re-arm levels for the edge-triggered brake/accel counters
  // (§78.3). An event is counted once when the filtered IMU signal crosses
  // the threshold above, and can't count again until the signal has come
  // back past these — so one long brake is one event, not one per sample.
  static const double hardBrakingRearmThreshold = -2.0; // m/s²
  static const double rapidAccelRearmThreshold = 2.0; // m/s²

  // Overspeed defaults and limits (km/h and m/s)
  static const double minOverspeedKmh = 60.0;
  static const double maxOverspeedKmh = 140.0;
  static const double defaultOverspeedKmh = 100.0;
  static const double overspeedThreshold = 27.8; // 100 km/h in m/s

  // Fatigue alert after 90 minutes of active riding
  static const int fatigueAlertSeconds = 5400;

  // GPS location update distance filter (meters)
  static const double gpsDistanceFilter = 5.0;

  // GPS fix quality gate — single source of truth (was an inline magic
  // number in ride_recording_provider.dart's _onPosition)
  static const double maxGpsAccuracyM = 25.0;

  // A fix counts toward a ride's MAX speed only at this accuracy or better
  // (#258): the fused warm-up burst after a stop read 92 km/h at 9.7-12.5 m
  // while the idle fixes around it sat at 5 m. See countsTowardMaxSpeed.
  // shortcut: 9 m sits between a pocket iPhone's real 74 km/h fixes (8.0-8.9 m,
  // 20 Dec ride) and that warm-up burst (9.66 m and up); revisit with more
  // pocket/mount ride logs.
  static const double maxSpeedFixAccuracyM = 9.0;

  // Crash detection threshold for the legacy GPS-derived path in
  // EventDetector.detect. GPS speed deltas can never reach this on a live
  // ride (speeds above maxPlausibleSpeedMs are rejected), which is why the
  // live path no longer uses it — see ImpactDetector (§78.1). Kept for the
  // AutoRideReconciler replay, which only records "crash suspected".
  static const double crashAccelThreshold = 80.0; // m/s² (~8.2g)

  // ImpactDetector (§78.1) — raw-IMU crash detection, in three tiers:
  // 0 = an impact (logged only), 1 = a possible fall (asked about after the
  // ride), 2 = a likely crash (the only tier that may raise the live alarm).
  //
  // UNCALIBRATED. 4 g is a provisional starting point, not a measured value:
  // it has not been validated against real rides, drop tests, or the range
  // of budget-phone accelerometers (some saturate at 4-8 g, which is why
  // ImpactDetector also treats a run of samples pinned at the ride's max as
  // a spike). Re-tune from field data before any safety claim. Tier 2 only.
  static const double impactThreshold = 39.0; // m/s² (~4 g)

  // The lower bar for tiers 0-1. A 20-50 Hz phone stream under-reads a
  // 10-50 ms impact, and a pocket or bag softens it; the 14 Oct 2026 crash
  // (DOCS/General/CRASH TESTING) may never have reached 4 g. Also uncalibrated.
  static const double impactAskThreshold = 24.5; // m/s² (~2.5 g)

  // Off-road mode (jumps, whoops): the bar for any impact rises to this, so a
  // landing is not asked about. Uncalibrated: compare tier-1 counts and answers
  // from rides with terrain=offRoad before trusting it.
  static const double impactAskThresholdOffRoad = 49.0; // m/s² (~5 g)

  // A run of samples pinned near the ride's max only counts as a saturated
  // spike above this floor, so a phone at rest (all samples ≈ 0 = the max)
  // doesn't look saturated. Also uncalibrated.
  static const double impactSaturationFloorMs2 = 19.6; // ~2 g

  // Shadow mode: build the ImpactDetector pipeline on every ride and save
  // what it sees (impact_events) so the after-ride question can label it.
  // Never alarms by itself.
  static const bool impactShadowEnabled = true;

  // Master switch for the live crash alarm (tier 2 only). OFF until the
  // founder decides how crash alerts are delivered (see grill §2.1:
  // escalation is still a mock) and the thresholds above are field-
  // validated from shadow-mode labels. Tests force it on via
  // SensorFusionCoordinator(crashAlertsEnabled: true).
  static const bool crashAlertsEnabled = false;

  // IMU sampling period while recording. 50 Hz: an impact lasts tens of
  // milliseconds, and 20 Hz (the old rate) can step over its peak.
  static const Duration imuSamplingPeriod = Duration(milliseconds: 20);

  // Sensor validation ceilings — reject obviously-broken samples (NaN,
  // sensor glitches/clipping), not legitimate high-g crash spikes
  // (ImpactDetector's spike thresholds are impactAskThreshold/impactThreshold)
  static const double maxPlausibleAccelMs2 = 300.0;
  static const double maxPlausibleYawRateRadS = 34.9; // ~2000°/s
  static const double maxPlausibleSpeedMs =
      70.0; // ~252 km/h; reject GPS spikes & jumps
  static const double maxPhysicalAccelMs2 =
      12.0; // ~1.2g; maximum physically plausible motorcycle acceleration

  // Auto-tracking daily summary: two background-detected segments whose gap
  // (last fix of one → first fix of the next) is at most this long are
  // counted as ONE ride, the gap counted as jam time. See
  // daily_ride_summary.dart.
  //
  // Why 20 minutes. The background detector already bridges anything under
  // its 5-minute stillness timeout (AutoTrackingService.stillnessTimeout), so
  // the splits this exists to heal are stops of 5+ minutes. Dhaka jams at the
  // big junctions (Farmgate, Mohakhali, Banglamotor, the level crossings)
  // routinely run 10–15 minutes stationary; 20 minutes covers that with
  // headroom. Much longer starts swallowing genuine stops — a lunch break,
  // a shop visit, dropping someone at school — and "one commute counted as
  // five rides" is the bug, "a 15-minute errand folded into the trip" is the
  // lesser, accepted error.
  static const Duration autoRideMergeGap = Duration(minutes: 20);

  // Motion classification
  static const double movingSpeedThresholdMs =
      1.0; // matches existing periodType cutoff
  static const double corneringYawRateThresholdRadS = 0.26; // ~15°/s

  // Some GPS chipsets (the iOS Simulator's location playback, and a subset
  // of Android GPS chipsets) report Position.speed as near-zero even while
  // genuinely moving. When the raw field reads below this floor, the recorder
  // falls back to a haversine distance/time-derived speed for that fix
  // instead of recording the ride as stationary (issues §49). Reuses
  // movingSpeedThresholdMs's cutoff — the same value already used to decide
  // "is this fix idle or moving" everywhere else.
  static const double unreliableSpeedFallbackThresholdMs =
      movingSpeedThresholdMs;

  // Complementary filter heading blend — favor GPS course when the fix is
  // accurate, lean more on gyro dead-reckoning when it isn't
  static const double headingGoodAccuracyThresholdM = 8.0;
  static const double headingGpsWeightGoodAccuracy = 0.7;
  static const double headingGpsWeightPoorAccuracy = 0.3;

  // Crash-alert confidence gate (Epic G follow-up: don't act on a crash
  // signal derived from garbage sensor data, e.g. mid-tunnel GPS loss)
  static const int minConfidenceForCrashAlert = 40;

  // Adaptive recording (Phase 1.5): a point is only eligible to be thinned
  // (skipped from persistence) when confidence is at or above this floor —
  // deliberately conservative for a pre-launch app whose confidence
  // heuristic hasn't been tuned against real rides yet. Cornering/braking/
  // accelerating points are never eligible regardless of confidence. On an
  // eligible stretch, persisted points are throttled to at most one every
  // minPersistIntervalOnSteadyStretches — matching the original vision's
  // "1 point every 5 seconds on a straight highway" example.
  static const int minConfidenceToThinRecording = 70;
  static const Duration minPersistIntervalOnSteadyStretches =
      Duration(seconds: 5);

  // Maintenance intervals live with the maintenance feature: per-type
  // defaults in maintenance_entity.dart, per-model schedules in
  // schedule_templates.dart. (A second copy here used to drive the
  // home-screen widget and disagreed with the app — issues §94.1.)
}
