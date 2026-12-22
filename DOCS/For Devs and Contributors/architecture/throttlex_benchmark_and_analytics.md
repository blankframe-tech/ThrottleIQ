# ThrottleX (`com.alloy.throttlex`) Benchmark, Technical Takeaways & Analytics Roadmap

_Captured: 2026-12-22 · Scope: Play Store / product / telemetry benchmark against ThrottleX (`com.alloy.throttlex`, developer SharpEdgeX, `throttlexapp.com`)._

> **Freeze check (`AGENTS.md`):** While ThrottleIQ is focused on Play production launch / tester readiness, only **Store / GTM alignment** items are eligible immediately. New code, screens, DB columns, or ARB strings below are queued for **post-freeze** execution unless explicitly authorized.

---

## 1. Competitor Snapshot: ThrottleX (`com.alloy.throttlex`)

- **Store presence:** `ThrottleX: Lean Angle Tracker` (Android 10+, ~21 MB), published April 2026, updated to v5.4.0 by late 2026, **1K+ (~1.5K) downloads**, **~4.9★** rating.
- **Core pitch:** Turns a handlebar-mounted phone into a track/canyon telemetry logger & lap timer with **no extra hardware**.
- **Key features:**
  - 6-axis IMU sensor fusion (up to 100 Hz on newer flagships) + Kalman filter + upright mount-angle calibration.
  - Pre-ride **Telemetry Health** diagnostic (0–100 score checking IMU rate, sensor quality, and GPS lock).
  - 13 dashboards (Street / Track / Classic, Recon HUD, Symmetry View, Apex / G-G traction diagram) + automatic GPS lap timer.
  - Post-ride **3-page PDF race reports** (friction circle, L/R symmetry, skill radar), **3D Google Earth KML heatmaps**, Strava/REVER/Garmin GPX exports, Voice Coach, and tire/maintenance logs.
  - Automated crash detection (`>4.0G` or `>65°` tip-over, 30 s countdown) sending local SMS via `SEND_SMS`.
- **Onboarding & business model:** **No account/login** required (all ride data stored locally); ad-free core dashboard forever; 3-day / 3-session Pro trial; **one-time ~$9.99 USD lifetime IAP** ("No subscriptions").
- **GTM playbook:** Recruited closed testers on `r/AndroidClosedTesting` and `r/betatests`, marketed organically in `r/Trackdays` and `r/motorcycles`, and built device/calibration FAQ pages (`throttlexapp.com`) to prevent 1★ reviews from loose mounts or low-end IMUs.

---

## 2. Product, Store & GTM Lessons

| Area | What ThrottleX Does | Lesson for ThrottleIQ | Timing |
|---|---|---|---|
| **Store Headline Focus** | Packs many features inside, but pitches **one sharp hook** in the title (`Lean Angle Tracker`). | Avoid a feature laundry list or fighting ThrottleX head-on for "Lean Angle Tracker" ASO. Keep `ThrottleIQ: Bike Service Book` ([`en.md`](../../General/Files%20for%20Stores/store_listing/play_listing_v1/en.md)) sharp—and **fix the mismatch** where [`make.mjs`](../../General/Files%20for%20Stores/store_listing/play_listing_v3/make.mjs) currently leads with `01_record` / `02_feed` / `03_analytics` ahead of `04_garage`. | **Now (Store / GTM)** |
| **Brand Name Proximity** | `ThrottleX` already occupies `Throttle*` in `Auto & Vehicles` with history and reviews. | Keep strong subtitle differentiation (`Bike Service Book` / `Ride & Service Log`) on Play Store assets so users don't confuse the two apps. | **Now (Store / GTM)** |
| **Expectation Setting** | Publishes device compatibility, rigid-mount guides, and **Telemetry Health** upfront so bad setups don't become 1★ reviews. | Publish web FAQ/setup docs (how pocket-friendly GPS lean works, budget-phone OEM battery guides for Xiaomi/Tecno/Infinix/realme) and link them from the install/landing pages. | **Now (Store / GTM)** |
| **No-Account First Start** | Zero login wall; local-only storage removes signup drop-off, Spark read spikes, and GDPR erasure pressure. | Let riders open **Record / Garage / Maintenance** locally first (`judge.md` Update 2026-10-19 #9) and require login only for **Social, Cloud Backup, and Live Share**. | **Post-freeze** |
| **Pricing Model** | Ad-free free core + short trial + **one-time lifetime Pro unlock** ("No subscriptions"). | Prefer a **one-time regional Pro unlock** (local analytics, Telemetry PDF, KML, themes) over a recurring monthly fee in price-sensitive BD; reserve subscriptions only if cloud/SMS costs require it. | **Post-freeze / Pricing decision** |
| **Crash Detection & `SEND_SMS`** | Ships `>4.0G / >65°` alerts via Android `SEND_SMS` (zero Twilio cost, 911/112 Terms disclaimer). | **Do not copy yet.** `SEND_SMS` carries strict Play review risk alongside `ACCESS_BACKGROUND_LOCATION` and `USE_FULL_SCREEN_INTENT`, and uncalibrated fixed-G rules false-fire on BD potholes/pocket drops. Keep shadow mode (`SensorConstants.crashAlertsEnabled = false`) and promote **Live Share** until BD field calibration is complete; evaluate on-device SMS later when alerts ship. | **Keep current stance** |

---

## 3. Technical Teardown: What to Steal vs. Where ThrottleIQ Wins

1. **Where ThrottleIQ's physics already wins for daily riders:**
   - ThrottleX relies on 100 Hz IMU fusion + upright calibration, which requires a **rigid handlebar/stem mount** and flagship-class sensors—readings break in a pocket or on vibration-heavy budget phones.
   - ThrottleIQ's [`CorneringEstimator`](../../../app/lib/features/ride/domain/calculators/cornering_estimator.dart) derives lean angle (`lean = atan(a_lat / g)`) and lateral/longitudinal G from **GPS kinematics alone**, making it **mount-independent** (works in pockets, tank bags, and budget devices common in Bangladesh).
   - Keep GPS-kinematic mode as the zero-calibration default; optionally add a rigid-mount 100 Hz IMU + Kalman/EKF fusion mode (Phase 2 of [`vehicle_state_engine.md`](vehicle_state_engine.md)) later for track/sport riders.

2. **Code already built in ThrottleIQ that can be unlocked quickly (unwired today):**
   - [`GForceFrictionCircle`](../../../app/lib/shared/widgets/gforce_friction_circle.dart) and [`DualLeanArcGauge`](../../../app/lib/shared/widgets/dual_lean_arc_gauge.dart) are **already implemented and unit-tested** (`app/test/shared/widgets/`), yet **neither is mounted in any production screen**.
   - `active_ride_screen.dart` currently renders only `_GForceBar` (a 1D longitudinal bar gated on `imuAxisCalibrated`), and `RideRecordingState` does not expose live `CorneringReading` (`leanDeg`, `lateralG`, `longitudinalG`).
   - `CorneringEstimator` computes both `maxLeanLeftDeg` and `maxLeanRightDeg` in memory (used by the live **Apex Hunter** home widget), but `final_ride_stats.dart` and `RideEntity` only persist the combined `maxLeanDeg`—throwing away left/right symmetry once the ride ends.
   - `VehicleStateEstimator` already computes `VehicleState.confidence` (0–100) and `imuQuality` (0–100), and `SensorFusionCoordinator` tracks `achievedImuRateHz`, but only a minimal `confidence%` number is shown mid-ride (`features.md` Known gaps).

---

## 4. Ride Analytics & Telemetry Roadmap (What to Add to ThrottleIQ)

### Tier A — Wire What Already Exists (Minimal New Math)
1. **Live Cockpit G-Force Friction Circle & Dual Lean Gauge (Non-Simple mode):**
   - Expose live `CorneringReading` (`leanDeg`, `lateralG`, `longitudinalG`) and peak L/R values on `RideRecordingState`.
   - Allow toggling or compact-mounting `GForceFrictionCircle` and `DualLeanArcGauge` in `active_ride_screen.dart` (strictly hidden in Simple mode per `features.md`).
2. **Persist Left vs. Right Lean Symmetry (`max_lean_left_deg`, `max_lean_right_deg`):**
   - Add both columns via `_addColumnIfMissing` in `database_helper.dart` and persist them in `final_ride_stats.dart` so `RideSummaryScreen`, `CorneringElevationCharts`, and the **Apex Hunter** widget retain L/R symmetry across historical rides and cloud sync.
3. **Ride Summary Cornering & G-Force Card:**
   - Surface `maxLeanDeg` (L/R split), `peakLateralG`, `peakBrakeG`, and `peakAccelG` directly on `RideSummaryScreen` (today these peaks are only visible in the **Analytics** tab's `peakG`/`maxLean` charts or the home widget).
4. **Pre-Ride "Telemetry Health" / Readiness Indicator:**
   - Surface a non-blocking readiness pill on the Record screen modeled on ThrottleX's 0–100 score: GPS fix accuracy (against `SensorConstants.maxSpeedFixAccuracyM` = 9.0 m), IMU availability/rate, and background battery-optimization status.

### Tier B — New Analytics Derivable from Existing Recorded Data (Zero New Sensors)
Every column below is already stored per point in `RidePointEntity` (`speed_ms`, `acceleration`, `jerk`, `altitude_m`, `heading_deg`, `confidence`, `imu_quality`, `is_cornering`, `period_type`, `accuracy_m`) or `rides` / `fuel_logs`:

1. **Per-Ride Speed-Band Distribution (% Urban / Brisk / Highway / Idle):**
   - `speed_segments.dart` (`SpeedBand`: `<5`, `5–50`, `50–90`, `90+ km/h`) currently only colors the map polyline. Aggregate % of ride time and distance per band on `RideSummaryScreen` and trend it in `Stats` (e.g. "62% Urban · 28% Brisk · 10% Stopped").
2. **Post-Ride G-G Friction Envelope Scatter & Lean in Replay:**
   - Derive or store per-cornering-point `(lateralG, longitudinalG, leanDeg)` so `RideSummaryScreen` plots the ride's traction scatter inside `GForceFrictionCircle` and `RideReplayControls` (`ride_replay_controls.dart`) displays live lean + G alongside speed during map playback.
3. **Multi-Axis Rider Skill Radar (5-axis Smoothness Profile):**
   - Complement `computeRidingScore` (`100 - deductions` in `riding_score.dart`) with a 5-axis radar chart (stealing ThrottleX's PDF skill radar, tuned for street & touring):
     - *Braking Smoothness* (`peakBrakeG`, hard-brake rate, brake jerk)
     - *Throttle Discipline* (`peakAccelG`, rapid-accel rate, accel jerk)
     - *Cornering Balance* (L/R lean symmetry + low mid-corner jerk)
     - *Pace Consistency* (speed variance in steady moving stretches)
     - *Speed Discipline* (`overspeedCount` per 100 km)
4. **Harsh Events Normalized per 100 km:**
   - Add per-100-km rates alongside raw `hardBrakeCount` / `rapidAccelCount` / `highJerkCount` in `RidingBehaviourCharts` so long highway rides compare fairly against short urban commutes.
5. **Corner Count & Curviness ("Twisty Score"):**
   - `ride_points.is_cornering` is already persisted in SQLite and CSV exports (`export_service.dart`), yet no chart or card reads it. Group contiguous `is_cornering == true` runs to report **total corners**, **Left vs. Right corner split**, **corners/km**, **% of ride spent leaning**, and **longest sustained turn**.
6. **Trail-Braking & Brake-in-Lean Safety Flag:**
   - Detect combined high braking (`longitudinalG < -0.35g`) + meaningful lean (`|leanDeg| > 20°`) quadrants in the G-G envelope—helping enthusiasts spot risky mid-corner braking habits.
7. **Traffic Jam Cost & Optimal Departure Window (Bangladesh Moat):**
   - Pair `RideEntity.jamSeconds` with `ride_fuel.dart`'s jam multiplier to show **extra fuel (L) and ৳ burned in traffic** per ride/month, and cross-tab `hourOfDay` × `avgSpeedKmh` / `jamShare%` in `Stats` (e.g., *"7 AM rides average 34 km/h vs 16 km/h at 9 AM"*).
8. **Climb Gradient & Elevation-Adjusted Pace:**
   - From `altitude_m` + distance: **max gradient %**, **average climb rate (m/min)**, and **hill vs flat km/L** comparison for touring riders.

### Tier C — Exports, Audio & Longer-Term Capabilities
1. **Shareable Post-Ride Telemetry PDF & Public Web Card:**
   - Complement Service Record PDF and Year in Review with a **1–2 page Ride Telemetry PDF** (route map, speed/elevation profile, G-G friction envelope, L/R lean symmetry, 5-axis skill radar) and a **public finished-ride share page** (companion to `live-viewer.html`, closing the viral loop in [`marketing.md`](../../Handoffs%20for%20Non%20Coding%20Agents/marketing/marketing.md) §4).
2. **3D Google Earth KML Export:**
   - Add KML output (altitude-extruded path color-coded by speed or lean/G) alongside JSON/GPX/CSV in [`ExportService`](../../../app/lib/core/cloud/export_service.dart).
3. **Hands-Free Bluetooth Voice Coach:**
   - Extend cockpit alerts to optional spoken audio cues (corner lean milestones, overspeed warnings, break reminders) over helmet Bluetooth so riders keep eyes on the road.
4. **Optional Rigid-Mount 100 Hz IMU Mode & Auto Lap/Segment Timer:**
   - When Phase 2 EKF (`vehicle_state_engine.md`) is built for mounted riders, pair upright offset calibration with automatic start/finish line lap detection on tracks or repeatable hill climbs.
