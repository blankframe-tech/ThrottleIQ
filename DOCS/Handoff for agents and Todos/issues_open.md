# Issues: open

_Was `Issues.md` until 2026-09-19. Resolved sections moved to `issues_fixed.md`._
Every issue that's still unresolved, in its original numbered section.
Section numbers (`§N`) never change. When something here gets fixed, move
its section or subsection to `issues_fixed.md` and keep the number.

New issues go at the end of this file with the next free number: **§137**. (§103–§106, §131–§136 are in use. §107–§110 were reserved on 2026-10-22 for leftovers from retired working notes. §97 names two different writeups: the Places/Forums first-iPhone-run findings, and the forum photos / paddock counts fix in `issues_fixed.md`. §85's open stub was folded into its `issues_fixed.md` writeup on 2026-10-22, so §85 now lives only there. §102 heads two different sections, and §79 is used twice (both now in `issues_fixed.md`); `issues_fixed.md` §83 also labels two items 81.29/81.30. §78 sub-items run to 78.30; §83 to 83.31. Check BOTH this file and `issues_fixed.md` before claiming a number.)

---

## Follow-ups on fixed issues

These sections are in `issues_fixed.md` because the core problem is resolved,
but each one leaves a smaller item behind:

- **§4:** the Firestore TTL policy on `liveSessions.expiresAt` is still off. The console refused it on 2026-10-08 (`403: billing disabled`, see §102), so it waits on Blaze (owner item #3). Older docs with string timestamps will never be reaped.
- **§62:** five items marked PARTIALLY FIXED list their remaining work inline: 62.2 (public stats and badges are still client-authored; a server-side recount needs Cloud Functions), 62.3 (the client sends the crash alert once instead of through the outbox; latent while crash alerts are off), 62.5 (`functions/src/chat-moderation.ts` still matches a 6-word English list), 62.9 (`deleted_bikes`, `auto_fixes` and pre-migration `auto_detections` rows have no owner column, so a deleted account's rows linger on a shared device) and 62.10 (keys on disk: owner item #9).
- **§89:** Gradle is still 8.13 (`app/android/gradle/wrapper/gradle-wrapper.properties:5`) and Flutter warns it will drop support below 8.14. Upgrade before the warning becomes an error, then run a release build.
- **Device checks (owner item #5).** None of these has run on a real phone:
  - the auto-tracking schedule (§37);
  - a real ride through the road-speed baseline publish, and a live Open-Meteo call (§42's "NOT yet verified" block);
  - the GPS-speed fallback; simulator playback leaves `Position.speed` empty (§49);
  - route navigation on a real ride (§78.21);
  - the open55 changes: the §87 checklist, the maintenance layout and ride-cost card, the collage visuals, the SQLite v17→18 upgrade on a real install (§88.3);
  - Bangla on a real device and above 1.0× text scale (§83.23);
  - the home and lock screen widgets (Apex Hunter, Ride Stats, Maintenance) on an iPhone release build and on Android, including App Group sharing in Xcode and the Lock Screen accessory layouts, plus the in-app cockpit widgets `DualLeanArcGauge`, `GForceFrictionCircle` and `ConsumablesHealthCard` (from item 8 of `todo_now_antigravity.md`, retired 2026-10-22, added in `1e98cf0e`; this bullet used to cite §98 by mistake).

---

## 33. Bug & vulnerability sweep — 5 parallel reviews, 18 findings, 16 fixed same session, 2 deferred (2026-08-23) (open parts)

> The resolved parts and the full context of this section are in `issues_fixed.md` §33.

### 33.5 Media uploads — known: hardening pending, not eligible

Signed uploads need Cloud Functions (Blaze, owner item #3) and an app build;
the interim console limits are owner item #11. Details, file paths and the
plan are in the owner's private notes (`DOCS/private/`, git-ignored). §63.3 and §83.16 are the same item.

---

## 62. Full-repo bug/vulnerability/architecture sweep — 4 parallel reviews, 26 findings, most fixed same session (2026-09-10) (open parts)

> The resolved parts and the full context of this section are in `issues_fixed.md` §62.

### 62.12 Write rate limiting — known: hardening pending, not eligible

App Check has been enforced on Cloud Firestore since 2026-11-01
(`HANDOFF_Document.md` backend table). Rate limits are still to do; they need
Cloud Functions (Blaze) or counter docs checked in the rules (owner item #33
asks the same for reports). Details in the owner's private notes (`DOCS/private/`, git-ignored).
The anonymous road-speed pool (`roadSpeedSamples`) has no owner field by
design, so a per-rider cap there also needs a Cloud Function (Blaze). Since
2026-11-08 its baseline is a median.

Update 2026-11-01: the "not enforced" part above is out of date. Firestore
App Check has been enforced since 2026-11-01 (`HANDOFF_Document.md`); the
rate limits are still open.

### 62.13 Architecture notes (not bugs, but raise the odds of the next one)

- `firestore.rules` is a 2,252-line monolith (2026-10-22) that grew
  patch-by-patch, many clauses citing past fixes, rather than from an
  upfront threat model.
- `app/lib/core/cloud/cloud_repository.dart` (968 lines) is a
  God-repository spanning bikes, rides, maintenance, tracks and backups.
- `isAdmin` is hardcoded to one email client-side
  (`app/lib/features/forums/domain/forum_permissions.dart:10`) and mirrored
  by hand in `firestore.rules:136-141` (which also accepts an `admin`
  claim). Not spoofable, but the two can drift silently.
- `scripts/oneoff/seed_police_checkposts.js`/`_v2.js`/`_v3.js` reimplement
  the same geohash encoder and dry-run scaffolding three times (~500 lines).

---

## 64. Open parts of §64 (chat `permission-denied` report) — 63.3 media upload hardening still open; the resolved parts are in `issues_fixed.md` §64

> The resolved parts and the full context of this section are in `issues_fixed.md` §64.

### 63.3 Media uploads — known: hardening pending, not eligible

Same item as §33.5; tracked there.

---

## 69. Full-repo critique pass — 12 fixed, 16 open (2026-09-19) (open parts)

> The resolved parts and the full context of this section are in `issues_fixed.md` §69, including the open-list items closed on 2026-10-22.

### Open — found, not fixed

- **69.O3 Crash alerts can't be cancelled server-side.** Once the countdown
  expires and a `crashNotifications` doc is written, "I'm OK" only resets
  local state: `firestore.rules` gives the client create only on that
  collection, so escalation would still fire. Latent while
  `SensorConstants.crashAlertsEnabled` is `false`
  (`app/lib/core/constants/sensor_constants.dart:70`). Solve before real SMS
  ships.
- **69.O14 `GoogleService-Info.plist` is tracked**
  (`app/ios/Runner/GoogleService-Info.plist`) although `.gitignore:83` lists
  it; it was committed before the ignore rule. Client config, not a secret,
  but the rule misleads. Untrack it, or drop the rule with a comment.

### Deploy needed

- `firebase deploy --only functions` (69.8–69.10, and `onUserAccountDeleted`,
  which has never been deployed): blocked until the project is on Blaze
  (owner items #3 and #31).

---

## 78. Antigravity grill verification: still open (surfaced 2026-09-20)

The grill's verdicts were in `ANTIGRAVRITY_GRILL/claude_sol.md`, later
`grillings/claude_sol.md` (retired 2026-10-22; read it from git). The fixed
items, and the open-list items closed on 2026-10-22, are in
`issues_fixed.md` §78.

- **78.1 Crash detection runs in shadow mode only.** Phases 1–3 of
  `DOCS/General/CRASH TESTING/crash_analysis_and_detection_plan.html` were
  built on 2026-10-15 (features.md, "Shadow-mode crash detection"), and the
  `firestore.rules` and `firestore.indexes.json` changes for
  `impactEvents`/`crashEvents` were deployed the same day. The live alarm
  stays off (`SensorConstants.crashAlertsEnabled = false`). The first real
  field crash (2026-10-14, a low-speed fall at a railway crossing, not
  detected) is analysed in `DOCS/General/CRASH TESTING/`. Still open:
  - **Not built:** the next-app-open prompt for auto-detected rides, Track v2
    (see the track gaps below), and a retention job for old sensor windows
    (`functions/src/track-retention.ts` only purges GPS trails).
  - **Calibration:** Phase 0 phyphox recordings and padded drop tests, then
    field rides to set the thresholds. The founder's task.
  - **Battery** cost of 50 Hz IMU sampling is unmeasured; needs a real ride
    (owner item #5).
  - **Store forms:** Play Data safety and the App Store labels must mention
    the opt-in research sharing before a release ships it (owner item #4).
    `public/privacy.html` §7 already does; the store drafts in
    `DOCS/General/Files for Stores/store_listing/`
    (`data_safety_and_permissions.md`, `throttleiq_data_safety.csv`) don't
    yet (2026-10-22). Updating the drafts is agent work.
  - `onUserAccountDeleted` erases `crashEvents`, but only once Cloud
    Functions can deploy (Blaze, owner item #3).
  - Turning the alarm on also needs the founder's choice of alert delivery
    (`needs_attention.md`) and §69.O3.
- **Track sync gaps (2026-10-14, see `DOCS/For Devs and Contributors/architecture/phone_vs_cloud_data.md`).**
  The `track.points` index exemption is done (`firestore.indexes.json:397`,
  deployed 2026-10-15). Still open:
  - (b) Only 5 of the 16 `ride_points` columns sync
    (`app/lib/core/cloud/ride_track_codec.dart:44`, `fieldsPerPoint = 5`). A
    reinstall loses altitude, accuracy, heading, confidence, period_type and
    segment_start. This has already happened for 115 of the founder's rides.
  - (c) The codec has no format version, and older builds step through flat
    chunks 5 values at a time, so they would misread wider ones. "Append a
    field at the end" is unsafe: add a version number before any field (this
    is Track v2).
- **78.12 Gyro heading sign and axis**
  (`app/lib/features/ride/domain/calculators/vehicle_state_estimator.dart`).
  Needs a phone mounted on a bike to verify, so it wasn't attempted.

---

## 80. Retired `likes`: the legacy `likes` rules block is still there (2026-09-20)

Code and data are done (`issues_fixed.md` §80, "79 / 80" and "80 (rest)").
One item left: `firestore.rules:1033` keeps `match /likes/{userId}` because
the app still lists that subcollection to sweep legacy docs when a share is
deleted (`app/lib/features/social/data/repositories/ride_share_repository.dart:519`),
and a list on a path with no rule is denied even when it would return
nothing. A 2026-09-21 sweep found no like documents anywhere. Order: drop
the sweep from the app, raise `config/app.minBuild` past that build, then
delete the rules block (ship the app before the rules, §78.27).
- **Step 1 done 2026-10-22 (branch `lane/a-reads-likes`, not on `main` or in a release yet):**
  `deleteSharedRide` no longer lists or deletes `likes`. **Owner actions left:** once a build
  with this change is out, raise `config/app.minBuild` past it, then delete the `likes` block
  from `firestore.rules` and deploy the rules.

---

## 83. Full-app critique pass (UI/UX, codebase, architecture, flow) — open parts (surfaced 2026-09-20, mostly fixed 2026-09-21)

Most of this section is resolved; see `issues_fixed.md` §83, including the
items closed on 2026-10-22. Full original writeup (folder deleted
2026-10-06, see §91): `git show 4b1a1b2^:ANTIGRAVITY_GRILL/Claude_CRTITISIZE.md`.

What is still open:

### 83.12 — the active-ride screen rebuilt in full, once per second — MOSTLY FIXED 2026-09-21

> Writeup in `issues_fixed.md` §83.12 (part). The outer build now selects three
> fields and the fast-moving panels select their own.

**Still open:** the argument is structural and **has not been measured on a
device** (profile a real ride for battery, heat and frame times).
(`RecordScreen`'s two whole-state watches now `select`: fixed 2026-10-29, #45.)

### 83.13 — DI is inconsistent with the "clean architecture" claim

`RideRecordingNotifier` news up its DAOs, calculators and coordinators as
`final` fields (`ride_recording_provider.dart:274-311`);
`maintenance_provider.dart:35` is a file-level `final _dao = MaintenanceDao()`;
`app/lib` references `FirebaseFirestore.instance` 27 times and
`FirebaseAuth.instance` 11 times (2026-10-22). `CrashCoordinator` accepts an
injected Firestore, so the pattern was known, and the notifier calls the
no-arg constructor anyway. **Same root cause as 83.28:** nothing that touches
I/O is injectable, so nothing that touches I/O is tested.

**PARTLY FIXED 2026-10-29** (see `issues_fixed.md` §83.13, GitHub #51):
`firestoreProvider` / `firebaseAuthProvider` / `currentUidProvider` exist in
`core/cloud/firebase_providers.dart`; the notifier's DAOs and coordinators and
`maintenanceDaoProvider` are injectable; a ratchet test holds direct
`.instance` uses at 33. **Still open:** the 11 `static final _instance`
repositories (90.B4) are not providers yet, and most of the 33 remaining
`.instance` uses are their fields or `x ?? .instance` constructor defaults;
Geolocator, foreground service and wakelock in `RideRecordingNotifier` are
still called directly (no small interfaces yet).

### 83.14 — bare `catch (_)` blocks — PARTLY FIXED 2026-10-29

31 in `app/lib` (2026-10-29, down from 65), held there by the ratchet test
`app/test/core/utils/error_reporter_test.dart` (`_bareCatchBaseline = 31`; it
replaced the `CATCH_MAX` grep in `scripts/check.sh`). Many carry a justifying
comment and several are legitimate, but in a Crashlytics-instrumented app
each is a failure mode that never reaches the dashboard and gets reported as
"it just didn't work".

Done 2026-10-22: `reportSilently(e, st, where:)` in
`core/utils/error_reporter.dart` (non-fatal via `reportNonFatal`, no-op in
debug and tests and for Firestore `unavailable` / `deadline-exceeded`, never
throws). 11 swallowed catches now report it, behaviour
unchanged: auth (seed profile, display-name sync, local wipe on account
delete), ride (start-failure cleanup, public stats push), outbox payload
decode (`outbox_dao.dart`, `database_helper.dart`), badge sync, malformed
cloud bike, corrupt medical info, Cloudinary ledger write.

Triaged 2026-10-29 (lane D, GitHub #22): 25 more now report
`reportSilently` (forum, chat, follow suggestions, ride feed, group-ride map
heartbeat and voice notes, comments, SafeQR, profile bio, bike image, ride battery-opt
prompt and wakelock). The 29 left are expected and carry a why-comment (map
controller not attached, "already gone" deletes, Google sign-out, Timestamp
parsing, `isServiceRunning`, Nominatim offline, `launchUrl` fallbacks,
`reportNonFatal` itself, and the group-ride location publish, which fails
every tick in a dead zone, and the §104.2 positions poll, same reason); baseline 31. **Still open:** `outbox.decodePayload`
and `profile.parseBike` report again on every read of the same broken row; add
a once-per-key guard if that gets noisy.

### 83.16 (part) — media upload hardening

Same finding as §33.5; tracked there.

### 83.18 — blocking is partly a client-side filter

The rules now hide `followers`/`mutual` rides from a rider the author
blocked (`firestore.rules:27-39`, `dc4fad1d`) and stop chats, follows and
notifications between the two. Public rides are not covered (an `exists()` there would make
the public feed query unprovable, per the comment above `rideVisibleTo`), so
`visibleFeedProvider`
(`app/lib/features/social/presentation/providers/ride_feed_provider.dart:103`)
still downloads a blocked rider's public rides and filters them on the
device, and a blocked rider can still read the blocker's public content.
Wants a server-side edge, not a `.where()`.

### 83.22 (part) — accessibility is a stopgap

Icon-only buttons got tooltips and text scaling is clamped to 1.0–1.3×
(`app/lib/app.dart:371-372`), but `app/lib` has 0 `semanticLabel`s and 29
`Semantics(` widgets in 445 files (2026-10-22), and the clamp exists because
layouts overflow above ~1.3× rather than reflowing. Make the fixed-height
cockpit rows, chips and stat tiles scale-tolerant so the clamp can be raised
or dropped. For an app read outdoors in sunlight through gloves this is
legibility work, not a minority feature.

**2026-10-29 (lane E), GitHub #48 step one done:** `app/test/text_scale_sweep_test.dart`
pumps the key screens of `test/key_screens.dart` (cockpit riding and paused,
login, register, Settings > Advanced) at 1.0, 1.3, 1.6 and 2.0 in English and
Bangla, with the app's real fonts (the default test font is about twice too
wide and flagged everything). It found and fixed three rows: the cockpit
Distance / Avg Speed / Confidence row (2.0×) and the login / register
"account? Sign Up/In" rows (1.6–2.0×), now `Wrap`. **Still open:** the sweep
covers 4 screens of ~60. Add the rest of the cockpit-adjacent screens (record,
ride summary, stats tiles, maintenance chips, garage) to `KeyScreen`, fix what
overflows, and only then raise the `_ClampedTextScale` clamp in `app.dart`
(still 1.0–1.3×; deliberately not raised, other screens are untested above
1.3×). `RecordScreen` can't be pumped until §83.13 lands
(`FirebaseAuth.instance` in `initState`).

### 83.23 (part) — localization: what is left

The main pass is done (`issues_fixed.md` §83.23 (rest) and (part)).
Remaining:

- **Bangla review by a native speaker (the real gate, owner item #12,
  deferred to November).** `app/lib/l10n/bn_pending_review.txt` lists the
  machine-drafted strings by batch (1,703 non-comment lines on 2026-10-22),
  including the strings from §78.28 and §88.4. On 2026-10-29 a native speaker
  (RanaKhan77, GitHub issue #23) reviewed the `pilot`, `auth` and `ride`
  batches: 5 fixes applied to `app_bn.arb` (`directions`,
  `thatUsernameTakenTry`, `resumeCarryDiscardIt`, `recenterRoute`, `year`)
  and those batches were removed from the list. The `ride (manual)` batch
  followed: 4 fixes (`recordingNotificationTextUser`,
  `recordingNotificationTextAuto`, `rideRecordingActive`,
  `recordingPermissionDenied`), batch removed. Their suggested app-wide
  শনাক্ত → সনাক্ত sweep was not applied: শনাক্ত is the Bangla Academy form.
  The rest has not been read by
  a native speaker. `arb_parity_test.dart` keeps the list from naming dead
  keys.
- **Bangla on a device:** the 2026-09-21 UI tour walked 82 screens in Bangla
  on the iPhone 17 Pro simulator at text scale 1.0 (0 overflow lines). Not
  covered: a real device (see the device-check follow-up at the top), text
  scale above 1.0 (§83.22), and ~21 sections whose controls the tour finds by
  English text.

### 83.28 — screen tests and goldens

8 `*screen*_test.dart` files, 61 test files that pump a widget, 0 goldens
(2026-10-22). The tests cover the pure calculators exhaustively and the
presentation layer thinly, which is where the UX defects in this section
lived. Same root cause as 83.13.

**2026-10-22 (lane H), now covered** (the §107.2 order):
- Active ride: `test/features/ride/presentation/screens/active_ride_screen_test.dart`.
  Pause/resume, pause disabled during a transition, End Ride hold → summary (not
  the idle redirect), Keep riding, Discard ride (keep / confirm), crash takeover
  stays hidden while `crashAlertsEnabled` is off, restored-ride banner, idle →
  Record. Fake recorder via `implements RideRecordingNotifier`.
- Sign-in: `test/features/auth/login_screen_test.dart`. Validation, trimmed
  email, a Firebase error shown in words, password eye, Sign Up link.
- Sync issues: `test/features/profile/sync_issues_screen_test.dart`, real
  in-memory SQLite outbox. Account scoping, Retry (delivered / failed again),
  Discard (cancel / confirm). **Bug it found, fixed:** the Retry SnackBar never
  showed. `retryDead` revives the row, the list reloads without it, the card
  unmounts, and `if (!mounted) return` swallowed the result.
- Maintenance already had screen tests (`test/features/maintenance/`).

**2026-10-29 (lane E), now covered:** recorder flow (GitHub #50, §90.B9)
in `test/features/ride/presentation/providers/ride_recording_flow_test.dart`:
the real notifier, start → pause → resume → stop, against fake GPS
(`GeolocatorPlatform`), in-memory SQLite and mocked plugin channels; ride
row `active` → `completed`, GPS stream closed on pause and stop, clock frozen
while paused, no-bike start, idle no-ops. Register (GitHub #24):
`test/features/auth/register_screen_test.dart`. Goldens (GitHub #49): 6 PNGs
in `test/goldens/` (cockpit, login, Settings > Advanced; light and dark)
from `test/key_screens_golden_test.dart`, with the real fonts in
`test/fonts/` (see `test/README.md`). They run on macOS only (`@TestOn`);
CI (ubuntu) skips them, because text antialiasing differs on Linux.

**Still open:** `RecordScreen` (its `initState` reads `FirebaseAuth.instance`,
§83.13, so it can't be pumped without Firebase); the crash countdown overlay
itself (private and unreachable while `SensorConstants.crashAlertsEnabled` is
a `const false`; test it when tier 2 ships); settings and onboarding steps
beyond `onboarding_tour_test.dart`; ~29 screens under
`features/*/presentation/screens/` with no test at all (GitHub #24 stays open
for them, one screen per PR); goldens on Linux, if CI should check them too
(regenerate there or add a tolerant comparator). Found while making the
goldens: `_BlankTileProvider` in `app_tile_layer.dart` says "a 1×1 fully
transparent PNG" but its pixel is RGBA (0, 0, 255, 127), half-opaque blue, so maps in tests
and goldens are tinted (harmless; fix the bytes and regenerate the cockpit
goldens). The `_endingRide`
guard in `_cancelRide` has no test of its own (its redirect lands on the same
`/home/record`); the one in `_stopRide` is covered.

---

## 84. Four orphan-candidate Firestore indexes (2026-09-21)

The four indexes the project had but `firestore.indexes.json` didn't are now
declared in the file (12 → 16 on 2026-09-21), so a `--force` deploy can no
longer drop them silently. **Still open:** retire them deliberately. No query
in `app/lib` or `functions/src` uses them (re-checked 2026-10-22):

| Collection | Fields | Why it looks dead |
|---|---|---|
| `liveSessions` | `userId`, `expiresAt` | No matching query; possibly console-made for the §4 TTL work |
| `rides` | `allowedUserIds`, `createdAt` | Superseded by the 3-field `(allowedUserIds, audience, createdAt)` the live query needs |
| `rides` | `isPrivate`, `createdAt` | `isPrivate` predates `audience`; never queried |
| `rides` | `public`, `startTime` | `public` is only a value of `audience`; `startTime` is queried on `groupRides` only |

Before deleting, check the `scripts/` utilities, queries run by hand in the
console, and `functions/`. Then remove each from the file and the console
together. A dropped index breaks its query at once in production
(`failed-precondition`, the §82 failure in reverse). **Never run
`firebase deploy --force` to clear the "4 indexes not in your file"
warning.**

---

## 86. Social redesign (mock was `ANTIGRAVITY_GRILL/new_task`, deleted, see §91.6) was left half-wired with fake data — FIXED (2026-09-27), two follow-ups still open

> The fix, the `groupRides` list-rule deploy and the iOS signing notes are in
> `issues_fixed.md` §86 (moved 2026-10-22).

- **Solo "riding now" cards** for a followed rider who is live but not in a
  group ride were deliberately not built: there is no backend signal for
  "someone I follow is live right now", and `liveSessions`/`livePointers` are
  non-enumerable for privacy on purpose (see the `firestore.rules` comments).
  Needs a design pass on what is safe to show followers.
- **A per-card location label** needs a one-time reverse-geocode at share
  time, cached on the ride doc (`SharedRideEntity` has no place-name field).
  See features.md §7 for why geocoding per card live isn't safe.

---

## 90. Full-codebase audit — 5 parallel reviews (2026-10-06) — MOSTLY FIXED; open: architecture debt, one silent failure

Fixed in code in `6264d72` (2026-10-06). `issues_fixed.md` §90 lists every fixed ID and
keeps the findings as first logged (90.A–90.E, the triage order, the architecture verdict).
Re-checked against `main` (`3ebbd21d`) on 2026-10-22. Still open:

- **90.A13**ALREADY FIXED (checked 2026-11-06, try/catch + SnackBar + test exist; `issues_fixed.md` "2026-11-06 parallel lanes").**  — LOW — deleting from My Shared Rides fails silently.**
  `my_shared_rides_screen.dart:43` awaits `RideShareRepository().deleteSharedRide(rideId)`
  with no try/catch, so a failure shows nothing. *Fix:* try/catch around the delete, with a
  SnackBar on failure.
- **90.B4 — MEDIUM — repositories are hidden singletons** (update to §83.13). 10 repositories
  use a static `_instance` + `factory X() => _instance` (e.g. `cloud_repository.dart:26-28`;
  `forum_repository.dart:135-140` adds a test setter), and `XRepository()` is called 66 times
  outside `data/`. Tests can't fake them. *Fix:* providers for Firestore/Auth/DB/current uid,
  and repositories behind providers.
- **90.B5 — MEDIUM — layering is partly nominal.** 7 presentation files still import
  `cloud_firestore`/`firebase_auth` directly. The other 2026-10-06 counts (presentation files
  importing `data/`, domain leaks, `core/` files importing features) were not re-measured.
- **90.B6 — MEDIUM — bare catches** (update to §83.14). `app/lib` has 29 bare `catch (_)`, all expected (2026-10-29),
  held by the ratchet test in `error_reporter_test.dart`. Many catches only `debugPrint`,
  which is invisible in release (about 42 on 2026-10-06; not re-counted). *Fix:* route
  them to `reportNonFatal` (`core/utils/error_reporter.dart`), then lower the ratchet.
- **90.B7 — MEDIUM — god files.** Over 1,000 lines on 2026-10-22: `ride_recording_provider.dart`
  1,623, `settings_screen.dart` 1,498, `ride_summary_screen.dart` 1,319, `database_helper.dart`
  1,260, `group_ride_map_screen.dart` 1,208, `active_ride_screen.dart` 1,197,
  `shared_ride_detail_screen.dart` 1,094. The planned ride-provider split
  (`RideSessionController` / `GpsPositionHandler` / `CrashAlertCoordinator` /
  `LiveSessionManager`, old §92.A8) was never done.
- **90.B9 — test shape:** done 2026-10-29 (flow test and first goldens, see §83.28 and
  `issues_fixed.md` §122).
- **90.B10 — MEDIUM — dependency majors held back** (unchanged since 2026-10-06):
  `google_sign_in ^6`, the FlutterFire set (`firebase_core ^3`, `firebase_auth ^5`,
  `cloud_firestore ^5`, …), `flutter_riverpod ^2.5`, `go_router ^13`, `geolocator ^11`,
  `flutter_local_notifications ^17`, `permission_handler ^11`, `sensors_plus ^4`,
  `flutter_lints ^3`. *Order:* FlutterFire + `google_sign_in` in one PR, then
  permissions/geolocator/notifications, then go_router/riverpod after launch. Plugin bumps
  need a device pass.
- **90.B13 — LOW — router.** FIXED 2026-10-29 (#61), see `issues_fixed.md`. Left: a device
  pass (tab switching, deep links, ride start from Places while Record is kept alive).
- **90.B14 — LOW — repo hygiene, what is left.** The generated
  `app/lib/l10n/app_localizations*.dart` files are tracked, so every regen adds diff noise.
  (The root clutter is gone, `DOCS/General/screenshots_ui/` was untracked in `44c131eb`, and
  the keystore is no longer at the repo root.)
- **Founder items:** make the `flutter`, `rules` and `functions` checks
  required on `main` (B1); deploy rules and indexes, then run
  `scripts/oneoff/backfill_users_visibility.js`; the Play declarations for background location,
  the full-screen intent and the battery-optimization exemption (B12); before the first
  functions deploy, confirm Cloudinary's folder mode, because the D2 sweep only destroys public
  ids under `<kind>/<uid>/`.
- **Device checks** (never run on hardware): pause stops the Android foreground notification,
  and resume restarts GPS and the notification (C1); `FlutterForegroundTask.isRunningService`
  from the UI isolate (C2); the background isolate sees the ride marker after `prefs.reload()`
  (C3); the C4 pointer transaction; the iOS microphone and camera prompts after `pod install`
  (B2/B3); the 20 s group-ride cadence.

---

## 91. Critique leftovers carried over when `ANTIGRAVITY_GRILL/` was deleted (2026-10-06)

The root `ANTIGRAVITY_GRILL/` folder (the 2026-09-20 critique `Claude_CRTITISIZE.md` and the
Social Redesign mock HTML/PDF) was deleted. The items below were never fixed and weren't
tracked in §83. The original writeup is in git history:
`git show 4b1a1b2^:ANTIGRAVITY_GRILL/Claude_CRTITISIZE.md`. Re-checked 2026-10-22: all still open.

- **91.1 — LOW — `bikesVisibleTo(uid)` does a `get()` of the owner's profile per bike read**
  (`firestore.rules:102-104`). These are billed rules reads and count against the 10/20 access
  limits. Fix: denormalise the visibility onto the bike doc.
- **91.2 — LOW — crash-alert write limiting: known, hardening pending, not eligible.** Latent while
  crash alerts are off; needs the functions deploy (Blaze). Details in the owner's private notes (`DOCS/private/`, git-ignored).
- **91.3 **ALREADY FIXED (checked 2026-11-06, Settings alert-flash switch exists; `issues_fixed.md` "2026-11-06 parallel lanes").** — LOW — the cockpit alert flash can't be switched off.**
  `active_ride_screen.dart:231-243` washes the live map with a translucent colour on brake /
  accel / overspeed / fatigue. Only the overspeed threshold is configurable. Add an off switch
  in settings.
- **91.4 — LOW — eager lists.** FIXED 2026-10-29 (#47), see `issues_fixed.md`. Left: the
  shared-rides list on a rider profile (`user_profile_screen.dart`) is still a `Column` inside
  the page's `SingleChildScrollView`; making it lazy means moving that screen to slivers.
- **91.5 — LOW — the onboarding tour before the first ride is long and English-heavy**
  (`onboarding_manifest.dart`, `kOnboardingManifestVersion = 5`). Consider cutting it to the
  Record tab's hold-to-start. Related: §102.6, §83.26 and §83.23.
- **91.6 — DESIGN — Social Redesign mock deleted.** The §86 follow-ups (solo "riding now"
  cards, per-card location label) were designed against that mock. It's in git history:
  `git show 4b1a1b2:"ANTIGRAVITY_GRILL/new_task/ThrottleIQ Social Redesign – Main.html"`.

---

## 92. Not-yet-done items carried over from `sum_claude.md` / `sum_gemini.md` (2026-10-06) — engineering ideas

Both 2026-09-08 summaries are in git history (`git show 15b42f1:sum_claude.md`, `:sum_gemini.md`).
`optimizerplan.md`, which some items pointed to, was deleted in `8af74c9f` (2026-10-09). The
go-to-market, monetisation and launch-copy parts (old 92.B–92.D) moved to `issues_fixed.md` §92;
their content lives in `DOCS/Handoffs for Non Coding Agents/marketing/`. 92.A8 is now §90.B7
and 92.A9 is §96.1. Ideas, none built unless noted:

- **92.A1 — crash/sensor thresholds are theoretical.** 80 m/s² crash, -4.0/3.5 m/s² brake/accel
  and 100 km/h overspeed were set from first principles. Validate them against real ride
  telemetry across mounts (tank bag, handlebar, jacket pocket). Crash detection runs in shadow
  mode only, so this is what would let it alert. Field notes: `DOCS/General/CRASH TESTING/`.
- **92.A2 — lean-angle telemetry: partly built.** Lean and g charts exist since 2026-10-09
  (§102.5), but they are GPS estimates. No roll-rate lean from the IMU, no corner entry/exit
  asymmetry.
- **92.A3 — threshold presets** (Urban Commute / Highway Touring / Track Day).
- **92.A4 — on-device crash classifier** (TFLite/ONNX trained on real waveforms to tell crashes
  from potholes, speed bumps, railway crossings). Needs the corpus from 92.A1 first.
- **92.A5 — predictive maintenance** from riding intensity (jerk, hard braking, stop-and-go
  time) instead of fixed km intervals. The §95 adaptation factors are a heuristic first step.
- **92.A6 — real map matching** (Valhalla/GraphHopper offline) and a "curviness" route planner.
  The precision-7 geohash baselining is the stopgap.
- **92.A7 — BLE OBD-II / TPMS** for RPM, throttle, coolant temp, tyre pressure.

## 93. Auto-tracking daily summary + beta jam labels — follow-ups (2026-10-06) — device checks left

What shipped is in `features.md`. The done parts (93.1, 93.2, 93.4, 93.5, 93.6) and the 93.8
note moved to `issues_fixed.md` §93. The Bangla review (93.7) is part of the Bangla review in
`needs_attention.md`. Still open:

- **[needs-you] 93.3 Needs a device test:**
  - how quickly auto-tracking stands down after a manual Start;
  - whether the background service on Android can show `flutter_local_notifications`;
  - the 9pm digest replacing the fixed "Tap to see your day" message (the fixed text may show for
    up to about 60 s first);
  - iOS at 9pm, where the background handler may not be alive and opening the app is the fallback.

## 95. Maintenance redesign (2026-10-07) — committed `238d12b`, not checked on a device

What shipped is in `features.md` §5. The closed parts (95.6, 95.8, the fixed half of 95.12) are
in `issues_fixed.md` §95, and 95.13 is in `issues_fixed.md` §95.13. The Bangla review (95.7) is
part of the Bangla review in `needs_attention.md`. Still open:

- **[needs-you] 95.1 Device test.** None of the following has been run on a phone yet:
  - setup → Log a visit → Undo → edit → delete (then reinstall: the deleted
    visit must stay gone);
  - notifications: due-soon/overdue after a ride, scheduled date reminders,
    paperwork, tap → page;
  - the home widget's new wording;
  - PDF share;
  - receipt photo after an app update (iOS container path change is handled by
    `BikeImageResolver`, untested here);
  - the 60-day strip at small widths;
  - Bangla layout.
- **[needs-you] 95.2 Schedule templates are mostly approximate.** _Code side done in #314: templates are generated from suggest.bike `maintenance` data (`node scripts/sync_schedules.js`); this stays open until that data is filled and synced._
  - Only the Bajaj Pulsar 150 template was read off a manual, and that was the
    Indian BS-VI manual.
  - Hornet 160, FZ, R15/MT-15, Gixxer, Apache 160 and the three generic
    templates come from coupon schedules and owner reports. The UI labels them
    "Approximate".
  - Each needs checking against the BD-market manual from ACI Yamaha, BHL Honda,
    Uttara Bajaj, Rancon Suzuki and TVS.
  - Each template's `source` note is English-only.
- **[needs-you] 95.3 Free-service counts per BD distributor are unverified.** The templates
  carry Indian schedules. _Generated templates now carry `freeServices` from suggest.bike (#314); open until the data is BD-sourced._
- **[needs-you] 95.4 Adaptation factors are a heuristic**, not OEM figures:
  - stop-and-go 0.8/0.9 at 35%/20% idle;
  - hard braking 0.85 at ≥ 3 per 100 km;
  - dusty/wet roads 0.7 on the air filter and chain;
  - floor 0.7.

  Validate them with 2–3 mechanics. Adaptation now defaults **off** and is labelled an
  estimate (#314); the rider can switch it on.
- **[doable-now] 95.9 Detected-trip credits go to the active bike**, since a detection carries
  no bike (`detected_odometer_credit.dart:28`, `:102-109` picks `is_active DESC, last_ride_at
  DESC`). A rider who switches bikes without changing the active one credits the wrong bike.
  The credits table is local; the bike's `odometer_km`, which holds the total, does sync. If the
  rider has no bike, the trip credits nothing (`:78`).
  *Mitigated 2026-12-19 (#310):* a weekly "Is N km still right?" check lets the rider catch a
  wrong credit (`issues_fixed.md` #310). Attribution itself is unchanged.
- **[needs-you] 95.10 Open product questions:**
  - ~~Should snooze also support "100 km later"?~~ Addressed in GitHub #312: Remind me later offers 3 days, 1 week or 500 km (`issues_fixed.md`).
  - Should Maintenance get a bottom-nav tab? Garage cards now show "next due". *Addressed by GitHub #313: tapping a bike now lands on its Maintenance page, so a separate tab matters less; the question stays open for the owner.*
  - Should the hero hide when everything is unknown?
- **[needs-you] 95.11 The order button is still a demo.** It is gated to
  `BetaTesters.partOrdering` (`beta_testers.dart:18`). It needs a parts partner before a real
  flow.
- **[doable-now] 95.12 Still open from the 2026-10-07 code review** (not re-checked 2026-10-22
  unless noted; the `odometer_at_add_km` baseline fix landed in schema v31):
  - The home-screen widget text is English and km-only (`home_widget_service.dart`). Alerts
    follow the km/mi choice since §101.R10.
  - On a fresh install, paperwork added *before* the first sync restores still
    replaces the cloud paperwork list. Sync runs at sign-in, so the window is
    small.

---

## 96. Budget-phone readiness for Bangladesh riders (surfaced 2026-10-07, partly started)

The Play Console device count (12,312 phones, `minSdk 24`) already covers the
budget phones sold in Bangladesh, so installing isn't the problem. The risk is
whether the app keeps working on them once installed. Nothing below has been
tested on a real budget phone yet. A full screen-off ride on a 2–3 GB itel,
Tecno or Redmi would check all three.

- **96.1 **PARTLY DONE 2026-11-06: Tecno/Infinix/itel/Samsung guides were already on main and Settings now reopens the guide (#190).** OEM battery managers kill background services — HIGH.** Xiaomi
  MIUI/HyperOS, Tecno/Infinix/itel (HiOS/XOS) and Realme/Oppo (ColorOS) kill
  background services aggressively. That can silently stop auto-tracking and
  crash detection.
  - **Partly done 2026-10-15 (critique B5, not on a device):** Xiaomi/Redmi/POCO,
    OPPO, realme and vivo/iQOO get a one-time guide after the first finished
    ride (`oem_guide_screen.dart`: vendor autostart screen, app info, lock in
    recents, dontkillmyapp link). Manual rides now run in the foreground-task
    service and keep recording when the UI goes away.
  - **Still open (checked 2026-10-22):** Tecno, Infinix, itel and Samsung have no guide
    (`oem_guide_screen.dart` knows only Xiaomi, OPPO, realme and vivo), and nothing in settings
    reopens the guide (only `record_screen.dart:61-76` offers it). See dontkillmyapp.com for
    each brand's steps.
- **96.2 Phones with no gyroscope / weak accelerometer — MEDIUM.** Many budget
  phones have no gyroscope. The manifest already marks the accelerometer and
  gyroscope `required="false"`, so the app installs. Still to check: crash
  detection and lean-angle (`sensor_fusion_coordinator.dart`,
  `vehicle_state_estimator.dart`) degrade gracefully when there's no gyroscope
  stream. They should not crash, show 0° or fake lean, or fire false crash
  alerts. The UI should say clearly when lean angle isn't available on the
  phone.
- **96.3 Low RAM (1–3 GB) — MEDIUM.** The OS is more likely to kill the app
  mid-ride, and map screens can stutter. Check ride recovery after a process
  kill on a low-RAM device, and map/ride-screen performance there. Measure the all-day
  auto-tracking wakelock (§101.C6) on the same phone.

## 101. Full-project audit (2026-10-07, read-only, 7 parallel passes) — MOSTLY FIXED 2026-10-08; open remainder

Every item, with its 2026-10-08 verdict and resolution, is in `issues_fixed.md` §101. Re-checked
2026-10-22:
- **Fixed since the audit:** B2 (`app/ios/Runner/PrivacyInfo.xcprivacy`, `5c2db5bf`); the S2
  code (the `posts`/`replies`/`comments` `userId` overrides are in `firestore.indexes.json`,
  `d1205d53`; not deployed); S12 (`public/privacy.html` shows hello@blankframe.tech, `0c0de47b`);
  the C10 disclosure (`privacy.html` lists Open-Meteo); P3's tile contact (hello@blankframe.tech,
  delivery confirmed 2026-10-22); D3 (`new_gravity.md` deleted in `8af74c9f`); D1
  (`DOCS/General/screenshots_ui/` untracked in `44c131eb`); S13's key question (`git grep
  'BEGIN PRIVATE KEY'` finds no file at `d7ea7fe`, `f1d252d`, `1b1e5cf`, `a572868` or their
  parents).
- **Obsolete:** S6 and the group-ride half of A2. RTDB denies every read and write since
  `8872feff`, and the group-ride RTDB client was removed in `4cb96a8f` (2026-10-14).

**Still open, agent work.** Each was REAL-BUT-SKIP on 2026-10-08 for the reason given in
`issues_fixed.md` §101. Only the items marked "checked" were re-read on 2026-10-22.
- **101.C1** no timeouts on sync `batch.commit()`. A timeout doesn't cancel the write, so this
  needs cancel tokens or idempotent batches first.
- **101.S3** username squatting (tie `usernames` to `users/{uid}.usernameLower`);
  `groupRides/members` writes by non-members (needs a Cloud Function).
- **101.S7** **FIXED in code 2026-11-08 (branch `agent/sec-throttleiq-9`, `issues_fixed.md` "2026-11-08 Hosting"); not live until Hosting is deployed.** Still needs the browser check after that deploy: open a real `/live/<token>` and `/r/<handle>` link and confirm the map, the session and the App Check token load with no CSP or SRI errors in the console.
- **101.S9** `scripts/` pins `firebase-admin ^12`, `functions/` `^14`.
- **101.S11** stale indexes in `firestore.indexes.json` (checked): `liveSessions (userId,
  expiresAt)` though the field is `uid`, the `crashNotifications` COLLECTION_GROUP index, and the
  legacy `rides` indexes. Remove them only together with an index deploy (§84).
- **101.C9** **PARTLY FIXED 2026-11-06 (#188, `issues_fixed.md` "2026-11-06 parallel lanes"): outbox UTC and the router auth-loading hold are done; English channel names and auth-error-as-signed-out remain.** outbox `next_attempt_at` is stored as local time (needs a compat read); the router
  treats auth loading/error as signed out; some notification channel names are English.
- **101.R3** `latestLogFor` picks the highest odometer, not the latest date (needs a product
  rule for odometer resets). (R2 and R5 fixed 2026-10-29, `issues_fixed.md` "Lane G".)
  **101.R9** `forecast_strip`
  diamond semantics, `_UnitSegment` visual size, the swatch Auto tile reads 'Bike color'.
  **101.R10** the recording clock isn't a `Stopwatch`.
- **101.A4** **PARTLY FIXED 2026-11-06 (#185): group-ride card label and username link hint added.** the remaining `GestureDetector` semantics in the `social_feed_tab` group-ride card
  and the username link.
- **101.P5** the English `displayName` fallback is stored in Firestore; no ODbL attribution on
  the places list and detail (the map tiles carry it). **101.P6** done (`searchPlacesByName`
  deleted 2026-10-27, `getGeohashesForViewport` 2026-10-29).
- **101.B3** CI has no release build. **101.B5** proguard keep rules are over-broad;
  `targetSdk` follows Flutter. **101.B8** CI never runs `integration_test/` (coverage
  report added 2026-10-29, #54).
- **101.C6** auto-tracking holds a CPU wakelock all day (`auto_tracking_service.dart:548`
  `allowWakeLock: true`). Measure the battery cost on a budget phone (§96.3).

**Founder items:** the S2 index deploy; GitHub secret scanning (S10, a
repo setting); move local secrets out of the repo tree (S13) and restrict the Firebase API keys
(S14); the Play declarations (B4); a valid App Store marketing version (B7: `pubspec.yaml` is
`1.0.0-beta.4.7.1+29`) once the Apple Developer Program enrolment is done; keep or delete the
reports a deleted rider filed (S4).

- **101.P2 WCAG AA contrast: tokens FIXED on `lane/f-wcag-contrast` (2026-10-22), look needs the
  owner's eye.** Each failing token was moved along its own hue (HSL lightness only) to just past
  4.5:1 on its worst pair (`app_theme_style.dart`). Pairs checked: text tokens on background,
  surface and surfaceVariant. Status tokens on those three, plus on an 18% tint of themselves over
  background/surface, because the forum tags and place badges draw them that way. Primary (links)
  on background/surface. onInk/onInkMuted on ink. Worst pair before → after:

  | Theme | Token | Old → new | Worst ratio before → after |
  |---|---|---|---|
  | light | textTertiary | `#898680` → `#6C6964` | 3.05 → 4.59 (on surfaceVariant) |
  | light | success | `#5D9669` → `#416849` | 2.67 → 4.56 (pill tint) |
  | light | warning | `#CD995C` → `#7F5727` | 2.02 → 4.56 (pill tint) |
  | light | attention | `#B88255` → `#7E5635` | 2.54 → 4.57 (pill tint) |
  | light | danger | `#C34F4B` → `#A33A36` | 3.36 → 4.56 (pill tint) |
  | light | primary (links) | `#537D5C` → `#517959` | 4.33 → 4.56 on background (white on it 4.71 → 4.97) |
  | dark | textTertiary | `#6F6F6F` → `#8D8D8D` | 3.01 → 4.56 (on surfaceVariant) |
  | dark | onInkMuted (on ink) | `#6F6F6F` → `#757575` | 4.18 → 4.56 |
  | dark | danger | `#FA4D56` → `#FA5A62` | 4.34 → 4.57 (pill tint) |

  Dark success/warning/attention already passed, so they are unchanged. The guard is
  `test/core/theme/palette_contrast_test.dart`. **Still open:**
  - Light `secondary` (brand tan `#BD8D65`) is 2.69:1 as text. Its one text use is the forum
    "Gear" tag. Darkening it would turn the tan into the same brown as `attention`.
  - The forum "Guide" tag draws `primary` on its own tint, at 4.05:1 light. Fixing that at
    token level would darken the brand sage to about `#44674C`.
  - White on dark `danger`: badge, report button and `onError` FIXED 2026-10-29 (#42,
    `issues_fixed.md` "Lane G"). Still white-ish on dark danger: the ~6 error snackbars that set
    `backgroundColor: palette.danger` (`onInk` text, about 3:1; e.g. `settings_screen.dart`,
    `report_bottom_sheet.dart` send failure). *Fix:* give them `colorScheme.onError` text, or
    drop the danger fill. `onSecondary: Colors.white` is 2.93 light / 3.64 dark, but nothing in
    lib uses it directly.
  - Light `textTertiary` is now 1.10:1 against `textSecondary` (`#66635D`), so the two levels
    differ mostly by size.
  - Light warning and attention are now near-identical dark browns (they were near-twins
    before as well).

---

## 102. Founder decisions of 2026-10-08 — BUILT and committed (`2f892e35`); one gap left

The decisions (bike archive, Garage tab, English-style Bangla dates) and that day's notes
(E2E, GitHub security, Cloudinary preset, TTL attempt, CI cleanup) moved to `issues_fixed.md`
§102. Their founder items: required CI checks and the Dependabot PRs, the Cloudinary size cap
and usage alert (delete the `preset_test/` assets too), Blaze (for TTL), Pitch Slide 9. Blocking and Cloudinary scope stay in §83.18 and §83.16. Also founder: if
CodeQL default setup still fails for `java-kotlin` and `swift` (it cannot autobuild a Flutter
app), untick both in Settings → Code security. Still open:

- **LOW — expired `liveSessions` docs are never cleaned up.** TTL on `liveSessions.expiresAt`
  needs Blaze (`403: Project throttleiqfb has billing disabled`, 2026-10-08). The fallbacks were
  never built: filter reads on `expiresAt > now`, delete the rider's own expired docs from the
  client, and clear old string-timestamp docs by hand.
- **Device check:** the archive flow's share-sheet export and cleanup options, and the 90-day
  purge on app start.

---

## 102. Themes / analytics / badges / QR / tour pass — open follow-ups (2026-10-09)

Committed since. 102.2 (the done part) and 102.8 (obsolete) moved to `issues_fixed.md` §102. The Bangla
review (102.7, deferred to November 2026) is in `needs_attention.md`. Still open:

- **102.1 Badge counters.** The rarity UI was removed in `12209669` (2026-10-14), so skewed counts
  no longer show. The client still writes `stats/badges` (`badge_stats_counter.dart`) because
  `firestore.rules` pairs those writes with `earnedBadges`. Riders can still self-award
  `earnedBadges` docs (rules gap), and `totalRiders` counts every account. The rules need a
  `firestore:rules` deploy (founder).
- **102.2 (open part) iOS Universal Links are off** (2026-10-09). Team `NJ4675FFUX` is a personal team, which
  Apple never allows Associated Domains, so the entitlement was removed from
  `Runner.entitlements`. iPhone camera scans open the web page, whose "Open in ThrottleIQ" button
  uses `throttleiq://u/<uid>`. After the Apple Developer Program enrolment, re-add the
  entitlement and serve `/.well-known/apple-app-site-association` (application/json, no
  redirect) from blankframe.tech (founder: the enrolment).
- **102.3 QR gaps** (not re-checked): no deferred deep link (after installing, the rider must
  re-scan); a well-formed uid for a non-existent rider still writes a harmless follow doc (rules
  make missing and private look the same); QR buttons only on `/profile`, not the Garage tab
  header; the saved QR PNG keeps the colors of first render.
- **102.4 Widgets:** the theme-following home-screen widgets were never checked on a device. (The
  shape-vibe part is obsolete: two themes since `24024501`.)
- **102.5 Charts remainder:** the bike odometer isn't advanced by a higher fill-up reading (not
  re-checked); fuel units are hard-coded (`'L'` at `add_fuel_log_screen.dart:313`, `'km/L'` at
  `fuel_presentation.dart:22`, `'km/l'`/`'mpg'` at `running_costs_sheet.dart:187`); no tour slide
  for fuel. Lean/g are GPS estimates and legacy rides get elevation only, by design.
- **102.6 Tour:** card tour + "Show me" rather than real-widget coach marks; no floating banner on
  `/profile`. `.agents/skills/onboarding-guardian/SKILL.md` accepts the v4 step list.

## §103 Shared-ride card / owner actions follow-ups (2026-10-15)

All done; see `issues_fixed.md` §103 (103.2, 103.3, 103.5 fixed 2026-10-29).

## §104 Spark quota load test (2026-10-15, `714f8d6`; report `DOCS/For Devs and Contributors/load_test/load-test-2026-10-15.md`)

Emulator simulation of the app's real query shapes (`scripts/loadtest/quota_sim.js`, `npm run loadtest:quota`). Verdict: fail. Reads run out first, at about 18 daily active riders (about 9 at the 50% target).

- **104.2 HIGH — group-ride reads grow with N².** Measured: N² + N reads per 20 s tick. A 20-rider ride uses the whole daily read quota in about 40 min. The RTDB relay is gone (`4cb96a8f`, `8872feff`), so the fix is a wider interval and move gate, or one shared positions doc per ride.
  - **Mitigated 2026-10-22 (branch `fix/reads-104`):** the publish interval now grows with the ride size (20-40 s); details in `issues_fixed.md` §104.2. **Still open:** reads still grow with N² per tick; the real fix (one shared positions doc per ride) needs a rules change, a rules deploy and a data-model move.
  - **Built 2026-10-29 (branch `lane/a-reads-104`), rules deployed 2026-10-29 (`4a16cc37`):** members poll one shared `groupRides/{id}/positions/all` doc per tick instead of listening to `memberLocations`; details in `issues_fixed.md` §104.2. Measured in `quota_sim.js`: 3N reads and 2N writes per tick instead of N² + N and N. **Still open:** (1) deploy `firestore.rules` (additive, build 29 safe); until then the app gets `permission-denied` on its first poll and keeps the old listener. (2) Writes double during the dual write (every publish also writes `memberLocations/{uid}` for build 29 maps), so in a big burst writes now run out before reads (100 riders in 20-rider rides: about 67 min of the 20k writes, about 110 min of the 50k reads; before: 16 min of reads). Once `config/app.minBuild` passes this release, stop writing `memberLocations` (the `shortcut:` in `GroupRideRepository.updateMemberLocation`), drop the fallback listener and the missing-member query, and remove the `memberLocations` rule. (3) A parked small group now costs a little more (each member polls 2 reads per tick even when nobody moved; before, only the 2-min heartbeat cost reads). (4) Found on the way, not changed: leaving or being kicked deletes `memberLocations/{uid}` after the membership write, so the rules (which need membership) deny it and the doc stays; the map hides it because it draws only the roster. Same for the rider's key in `positions/all`. `deleteGroupRide` (no callers) would fail on other riders' `memberLocations` docs for the same reason. (5) Every rider writes the same `positions/all` doc. The interval is 2 s per rider (20 s minimum, 40 s at 20), so the doc takes at most N/(2N) = 0.5 writes/s, half Firestore's sustained per-document limit (the earlier "about 1 write/s" here was wrong). The rules now hard-cap `memberIds` at 20 on the invite-accept and join-by-code paths (2026-10-29), since `maxParticipants` is creator-written and was never bounded; tests in `reads_104_rules.test.js`. Not checked on a device.
- **104.3 MEDIUM — feed vote hydration costs 40 of 63 base reads per page.** 20 vote `get()`s, each with a rules `get()` on the ride (`ride_share_repository.dart:350`). *Fix:* one per-user votes doc or one query.
  - **Partly fixed 2026-10-22 (branch `fix/reads-104`):** rides nobody voted on cost no vote reads now; details in `issues_fixed.md` §104.3. **Still open:** a voted ride still costs 2 reads. One read per page needs a per-user votes doc or a `uid` field plus a collection-group rule and a backfill of production vote docs.
  - **Built 2026-10-29 (branch `lane/a-reads-104`), rules deployed 2026-10-29 (`4a16cc37`):** one collection-group query by the vote docs' full paths fetches a page's votes (max(1, votes found) reads, no rules `get()`); no `uid` field or backfill needed, since the doc id is the voter. Details in `issues_fixed.md` §104.3. **Still open:** deploy `firestore.rules` (additive); until then the first query per app session is refused and the app falls back to one `get()` per voted ride. Not checked against production: whether the collection-group `__name__` query needs an index (the emulator doesn't check; a `failed-precondition` also falls back). Forum vote hydration (`forum_repository.dart`) could use the same rule; not done.
- **104.4 LOW — the per-author restricted query costs 3 reads even when the author has no such posts** (query + 2 rules `exists()`). The `hasRestrictedPosts` flag from §90.A1 was never built.
  - **Not done (2026-10-22, branch `fix/reads-104`):** the flag is a data-model change. Sharing a followers/mutual ride must set it on the author's profile (a rules change for that field), and every existing author needs a production backfill before the feed may skip anyone; skipping before the backfill would hide their followers-only posts. Needs a founder-approved backfill and a rules deploy. Cost today: 3 reads per followed author per first page (`ride_feed_provider.dart`, `restricted:<author>` sources; exhausted authors are not re-queried on later pages).
  - **Rechecked 2026-10-29 (branch `lane/a-reads-104`), still not done:** nothing safe exists before the backfill. The query's 2 rules `exists()` come from `rideVisibleTo` and can't be cut client-side. Remembering "this author had no restricted rides" across refreshes would hide a followers-only ride shared since, and `allowedUserIds` doesn't cover it: it misses rides shared before the follow and mutual rides from before a follow-back. Needs the `hasRestrictedPosts` flag (rules + founder-approved backfill + rules deploy), as above.
- **104.5 Founder:** real per-user usage from Firebase console → Usage. The local gcloud account (Play publisher SA) cannot read Cloud Monitoring.
- **104.6 Outage mode:** merged to `main` in `c751968e` (2026-10-22), not in a release yet. What it does, the rehearsal and the alerting are in `issues_fixed.md` §104; rehearsal report: `DOCS/For Devs and Contributors/load_test/quota-rehearsal-2026-10-21.md`. Still open:
  - **Queued instead of failing since 2026-11-01** (PRs #159-#161, #164, #165; `issues_fixed.md`): ride comments, ride and forum votes, forum follow/unfollow (WriteBatch), plus the time the rider wrote it (`writtenAt`, display-only) and a "Waiting to upload" label. **Deploy `firestore.rules` before the app release that sends `writtenAt`**, or new comments, posts and replies are refused. Not tried on a device or in a real outage.
  - Still transactions, so still fail with the overload message: group-ride join/leave, new chats, place reviews (`review_repository.dart`), onboarding username, custom-forum create, and `profile_repository.dart` (2 call sites). These need a check at write time (name free, seat free); only Blaze fixes them.
  - The "Waiting to upload" label stays until the list reloads, and a queued write the server refuses later (stale cached vote) is dropped without a message.
  - The `SyncManager` writes (`deleteBikeRemote`, `deleteRideRemote`, `deleteMaintenanceRemote`, `deleteFuelLogRemote`, `uploadTrack`, `uploadImpactEvents`) await without a timeout. There a timeout needs a per-write choice between "done" (a later refusal is lost) and "retry" (stacks duplicate writes). The screen writes were fixed on branch `fix/reads-104` (`issues_fixed.md` §104.6, screen writes).
  - A write-only outage is caught only when a transactional upload or outbox delivery fails; until then `SyncManager` can sit on an untimed write.
  - Whether realtime reads get refused later in a spent day.
  - The native Android/iOS SDKs weren't rehearsed (same design as the JS SDK).

## 107. Leftovers from retired working notes: BIGGG_JOBB, DEBT_FIX_PLAN, uiux_critique, websockets_todo, plan_ride_minimize_menu, todo_now_antigravity (2026-10-22)

Those six files are deleted (text in git history: `git show 3ebbd21d:"DOCS/Handoff for agents and Todos/<file>"`). Everything else in them was done, obsolete, or already tracked (§83, §89, §99, §101, §104; owner page). What was still open:

- **107.1 MEDIUM — add three deploy and test rules to `.agents/rules/deploy.md` and `qa-gate.md`.** They were only in `BIGGG_JOBB.md` §3. Source: BIGGG_JOBB §3.5-3.7, §3.9, §3.11.
  - Ship the app before any rule that tightens a write contract. `firestore.rules` deployed first made new chats fail for old builds once (§78.27).
  - Never `firebase deploy --force`: it deletes live indexes missing from `firestore.indexes.json` and breaks their queries at once. When diffing indexes, strip the implicit `__name__` field first.
  - Tests never touch the network (`AppTileLayer` swaps in a blank tile provider under `FLUTTER_TEST`, `app_tile_layer.dart:95`). Cloud Functions cannot deploy on Spark (`artifactregistry` needs Blaze), so server-side code written now fixes nothing until Blaze.
- **107.2 MEDIUM — the order and method for the §83 debt, in one place.** Source: DEBT_FIX_PLAN §1-§5 (details of each item stay in §83.12-83.28). Order by what a rider loses, not by effort.
  1. §83.14: add `reportSilently(e, st, where:)` in `core/` (Crashlytics `recordError`, `fatal: false`, no-op in debug and tests, never throws). Triage every bare `catch (_)` as expected, best-effort or a real failure; start with the empty ones and `features/ride/`, `core/cloud/`. Add a ratchet test that fails when the count of `catch (_)` in `lib/` rises above a checked-in baseline.
  2. §83.13: add `firestoreProvider`, `firebaseAuthProvider`, `currentUidProvider` in `core/cloud/`, convert the direct `.instance` call sites, then give `RideRecordingNotifier` constructor-injected collaborators (Geolocator, foreground service, wakelock, persistence behind small interfaces). Turn the 11 `static final _instance` repositories into providers. One behaviour-neutral PR per step. Add a grep guard so a new `FirebaseFirestore.instance` fails CI.
  3. §83.28: widget tests in this order: ride recording, sign-in, outbox ("Sync issues"), maintenance; then goldens for about 6 screens on the CI machine class.
  4. §83.22: a scale sweep test that pumps key screens at 1.0, 1.3, 1.6, 2.0 and fails on `RenderFlex overflowed`; fix cockpit rows, chips and stat tiles; raise the clamp (`app.dart`) in steps, then add cockpit `Semantics` ("Speed 42 kilometres per hour") through l10n.
  5. §83.26: capture the onboarding screens with `integration_test/ui_tour_test.dart` (seeded data, WebP per locale), delete `onboarding_ui_mockups.dart`, add a manifest-vs-assets test.
- **107.3 MEDIUM — design options for the two server-side gaps** (needs the owner's choice, see §83.16 and §83.18). Source: DEBT_FIX_PLAN §6-§7.
  - Blocking (§83.18): rules can check a `blocked` doc on single-document reads (ride, profile, comment), which is testable in the emulator. They cannot filter a list query, so the feed needs `not-in` (small block lists) or a server edge (Blaze).
  - Cloudinary (§83.16): besides locking the preset in the dashboard (owner page), a signing proxy on a free edge worker that checks the Firebase ID token would work without Blaze, but it is a new vendor. Auto-expire voice notes in the preset.
- **107.4 LOW — cop checkpoints have no abuse limit.** `ride_actions_menu.dart` lets any rider add a public `police` pin, permanent if chosen, with no dedupe or rate limit. Rules only bound `expiresAt` (`firestore.rules`, places create). A Firestore TTL policy on `places.expiresAt` is not set (production config, owner's go-ahead): expired docs stay, and the client hides them in `nearbyViaGeohashRanges`. Source: plan_ride_minimize_menu "Known limits".
- **107.5** Done with §110.1 (2026-10-29, issues_fixed §121).
- **107.6 LOW — marketing idea, not started:** `apify/facebook-posts-scraper` on motorcycle-brand and BikeBD pages, for launch timing and content that gets engagement. Source: todo_now_antigravity §11.
- **107.7 MEDIUM — device checklist for the widgets and gauges (needs a phone; owner page item 5 covers the ride).** Source: todo_now_antigravity §8, F8.
  1. `cd app && flutter run --release -d 00008120-001E5D190A85A01E` (iPhone) or `flutter run` (Android). Launch once so `HomeWidgetService.bootstrap()` writes baseline values to the App Group `group.com.bft.throttleiq`.
  2. Xcode, `ios/Runner.xcworkspace`: the `ThrottleIQWidget` target has a Team and the App Group ticked, with no provisioning warning.
  3. Home screen: Apex Hunter (small and medium: max lean left/right, lean rating badge, symmetry score), Ride Stats and Maintenance (live values, overdue chips), Start Ride and Auto-Tracking (one-tap deep link).
  4. iOS 16+ lock screen: `.accessoryCircular` (lean gauge), `.accessoryRectangular` (the three summaries), `.accessoryInline`.
  5. In app: `DualLeanArcGauge` and `GForceFrictionCircle` stay smooth during a ride and a replay; `ConsumablesHealthCard` wear gauges match the check intervals and respond to taps.
  6. F8: the §97 Places and Forums fixes were checked by code and tests only; look at them on the device too. Also run the ride actions menu (cop checkpoint, parking pin, minimize, strip, Directions to bike) once, from `plan_ride_minimize_menu`'s verification list.

## 108. Leftovers from the retired Antigravity grill (`grillings/`, `issues_solved.md`) (2026-10-22)

The five grill files (2026-09-20 critique plus the `claude_sol.md` verification pass) and `issues_solved.md` were deleted. Fixed parts: `issues_fixed.md` §78. Still-open parts were already in §78 and §91. Code comments that say `grill §N` or `claude_sol §N` point into the deleted text; read it with `git show 3ebbd21d:"DOCS/Handoff for agents and Todos/grillings/claude_sol.md"`. Only items checked against the code on 2026-10-22 and found neither fixed nor tracked are listed here. All LOW.

- **108.1 Auto rides credit a bus or car trip to the bike at once.** `auto_ride_reconciler.dart` attributes the trip to the active bike and calls `incrementStats` at once, even at `bike_confidence='low'`. The "Not a motorcycle ride" action is done (`issues_fixed.md` §108.1, GitHub #56). Still open: defer odometer and maintenance increments until confirmed or 48 h pass; add a bus-pattern and max-speed filter. Source: grill `claude_sol` §2 item 4.2. *Partly mitigated 2026-12-19 (#310):* the weekly odometer check shows km added by auto-detected trips so the rider can correct them.
- **108.2 Forum transactions fail offline: post and reply FIXED 2026-10-29 (#46, `issues_fixed.md` "Lane G").** Still transactions, so still fail offline (with the mapped "You're offline" text): `followForum`/`unfollowForum`, `votePost`, `createCustomForum`, and creating a forum this phone has never seen. An offline reply now shows after the 8 s `ackOrQueued` wait with no "will post when online" note. The `firestore.rules` comments on the reply counter still say "addReply's transaction" (behaviour unchanged; fix the wording with the next rules change).
- **108.3 Haversine: already done** (`3f206216`; `geo_math.dart` is the one copy). Found 2026-11-06: nothing left to change.
- **108.4 FIXED 2026-10-29 (#33, `issues_fixed.md` §103.3): the pace row was removed.** Was: the shared-ride detail still showed runner pace. `shared_ride_detail_screen.dart:358` builds `m'ss" /km`; the ride summary already shows average moving speed. Fix: show km/h there too. Source: `claude_sol` §3 item 3.4.
- **108.6 **ALREADY GONE (checked 2026-11-06: no Rides/Routes stat cards remain on the profile).** Profile stat cards may look tappable and aren't** (Rides, Routes). Not verified by the grill and not rechecked here. Fix: give them `onTap` (`/rides/all`, `/routes`) or restyle. Source: `claude_sol` §3 item 5.5.

Dropped on purpose (no action): weather timezone skew (only wrong when the phone's timezone differs from the ride's; `weather_service.dart:56` notes it), unencrypted SQLite (`allowBackup=false`; rooted-device only), portrait lock (deliberate, `main.dart:66`), the crash-detector findings (shadow mode only, §78.1), and the claims `claude_sol` §6 marked false.

## 109. Leftovers from the retired 2026-10-14/15 critiques (CrtiQue_Oct14.md, CrtiQue_Oct15.md) (2026-10-22)

Both critiques were retired on 2026-10-22 (old text: `git show 3ebbd21d:"DOCS/Handoff for agents and Todos/CrtiQue_Oct15.md"`). Every finding was checked against `main` at `3ebbd21d`. Done in the oct14/oct15 rounds: B1 copy, B2, B3, B4, B6, B7, B9 to B14, N1 to N5, N8 (`kInstallUrl` is `throttleiqfb.web.app/install`), the install-page claims, the dark-map filter, schema v28 and last-writer-wins. Owner-side asks map to owner items (Blaze #3, SECURITY step 3 #2, Play #4, real phone #5, riders #6, Cloudinary #11, App Check #17, Apple $99 #21, pitch #22). What is left for an agent:

- **109.1 N6, 109.2 N7: FIXED 2026-11-06 (#187, `issues_fixed.md` "2026-11-06 parallel lanes").** Still open: the logcat check that "UI gone" never shows in a foreground ride (owner #5); the 12 min idle limit and the 1 s dedup are untested on a device.
- **109.4 LOW: public max speed: OPEN again (owner decision 2026-11-07: do not hide max speed from everyone).** #189 hid it from everyone but the sharer; it was reverted. `social_feed_tab.dart`/`shared_ride_feed_card.dart` and `shared_ride_detail_screen.dart` show max speed on public shared rides again, and `ride_sort.dart` keeps the "top speed" sort. If the safety and Motor Vehicle Act 2018 concern is picked up again, the owner-chosen shape is still to be decided (a sharer opt-in needs a per-ride field and a rules change: the create rule is `hasOnly`, so ship it after `config/app.minBuild` passes build 29).
- **109.5 LOW: write-only badge counters.** Nothing reads `stats/badges` since the rarity UI went (`12209669`). `app/lib/features/stats/data/badge_stats_counter.dart`, `badge_sync_provider.dart`, `profile_repository.dart` (sign-up write coupled to it), the `stats/badges` rules in `firestore.rules` and their rules tests keep a number nobody shows (about 450 lines). Also delete the dead `UserProfileEntity.email` (`user_profile_model.dart:20`; reads null after the email migration). Cut or keep on purpose. Source: CrtiQue_Oct15 §2 and §14.
- **109.6** Same item as §110.4; tracked there.
- **109.7: FIXED 2026-11-06 (#188, `issues_fixed.md` "2026-11-06 parallel lanes").** A remote `updated_at` more than 5 min ahead of the doc's server `syncedAt` is clamped to `syncedAt`.
- **109.8 LOW: first sync after v28 is a full pull** (`sync_manager.dart:231`, `resetPullMarksOnceForV28`): one read per ride, bike, maintenance and fuel row. Fine at 20 riders; a few hundred riders in one day can use up Spark's 50k reads. Watch it with the quota alert (owner #3 status); no code change unless riders grow. Source: CrtiQue_Oct15 N12.
- **109.9: FIXED 2026-11-06 (#190, `issues_fixed.md` "2026-11-06 parallel lanes").** (a) Settings has a "Rides keep stopping?" row on every Android phone; (b) was fixed earlier.
- **109.10: FIXED 2026-11-06 (#186, `issues_fixed.md` "2026-11-06 parallel lanes"), rules deployed 2026-11-07.** Still open: rules cannot loop over `invitedIds`, so a hand-crafted `invitedIds` arrayUnion that skips the marker and the pending row still adds a blocked rider.
- **109.11 LOW, measure first: GPS drops in dense streets.** The 25 m accuracy gate under-counts in Old Dhaka. Kept and dropped fixes per ride are logged (`gps_drop_log.dart`, last 20 rides, in the bug report). Read the numbers from five testers (owner #6) before changing `SensorConstants.maxGpsAccuracyM`. Source: CrtiQue_Oct15 §0.2.
- **109.12 LOW: account deletion via a Spark-compatible request.** Deletion is still an email (`judge.md`: fails Apple 5.1.1(v) until Blaze). Option that needs no Blaze: the app writes `deletionRequests/{uid}` (create-only rule) before deleting the Auth user, and the owner runs an Admin-SDK script weekly that calls the emulator-tested `deleteUserData`. Update the dialog and `privacy.html` to match. Decide together with Blaze (owner #3). Source: CrtiQue_Oct15 §10, top-10 #4.
- **109.13 LOW: Android sensitive permissions and a v1 without auto-tracking.** Owner #8 decided to submit as is. If Play review pushes back, the fallback is: drop `USE_FULL_SCREEN_INTENT` (`AndroidManifest.xml:57`, only crash alerts use it and they are off) and ship v1 without auto-tracking (no `ACCESS_BACKGROUND_LOCATION`, no activity recognition, no bus false positives). Source: CrtiQue_Oct15 §10.
- **109.14 LOW, store readiness: Terms of Service and the widget privacy manifest.** No Terms of Service exists in `public/` or the app (Apple 1.2 wants a no-tolerance clause for user content). `app/ios/Runner/PrivacyInfo.xcprivacy` exists; the widget extension (reads app-group UserDefaults) has none. Sign in with Apple (guideline 4.8) needs the paid program (owner #21). The Bangladesh Personal Data Protection Ordinance 2025 (gazetted 2025-11-06, 18-month window, so about May 2027) needs a lawyer's read. Source: CrtiQue_Oct14 §10-11, Oct15 §10-11.
- **109.15 REFERENCE (not a task): competitor and demand facts from the critiques.** Direct competitors for the garage wedge: BDHonda+ (Honda Bangladesh: service booking, maintenance guidance, service-centre finder) and My Suzuki (service history, ride tracking); both cover only their own brand. Medium: Trackers BD and Finder GPS (hardware trackers), Meetap (BD rider community), crash-detection apps EatSleepRIDE, Detecht, Triumph SOS, RealRider. Facebook groups and BikeBD own social. Pitch line the critique found defensible: "one service book for any bike, at any garage", in Bangla, offline. Buyers in order: B2B fleets, garages and parts sellers (leads), oil and parts sponsors, premium exports. Demand evidence on 2026-10-15: 19 APK downloads across 20 GitHub releases, 4 stars, no rider count. The iDEA pitch lists three named team roles and an advisory panel while git shows one author, and targets 50,000 users in year one (owner #22). Sources: BikeBD posts on BDHonda+, My Suzuki and Trackers BD (`bikebd.com/blog`), plus App Store listings; the full list is in the retired file.

## 110. Leftovers from the HANDOFF to-do and unverified lists (2026-10-22)

Open developer items found while rewriting `HANDOFF_Document.md` that no other section tracks. Owner items went to the owner page; device checks are in the handoff's "Built but never run on a real phone" list.


## Cloud Functions audit leftovers, architect to-do #5 (2026-10-22, lane C)

- **The report purge re-reads every old report on each run.** Pass 1 pages through all reports reviewed before the 90-day cutoff, including those already purged. At very high volume it could use the whole 480 s budget, and pass 2 (closed reports about deleted riders) would then never run. Already marked `shortcut:` in `report-retention.ts`. *Fix when needed:* a `purged` flag plus a composite index.
- **The auto-report can reopen a reviewed report.** `onMessageCreate` writes `reports/auto_chat_<chat>_<msg>` with `set` and `status: "pending"`. If the trigger were ever retried after an admin closed it, the report would go back to pending and lose its review fields. v2 Firestore triggers don't retry by default, so this can't happen today. *Fix if retries are turned on:* `create()`, treating ALREADY_EXISTS as done.
- **Erasure loads each query fully into memory.** The owned-query, anonymise, report and chat-message steps `.get()` all matching docs before batching. That's fine for one rider's data, but not bounded. Not changed.

## 112. Password link /r/@handle follow-ups (2026-10-25)
- Background auto-detected rides (AutoTrackingService isolate) don't share to the password link; only rides recorded through RideRecordingNotifier do.
- Password guess limiting: known, hardening pending, not eligible. Needs a Cloud Function (Blaze). Details in the owner's private notes (`DOCS/private/`, git-ignored).
- Deployed 2026-10-25: firestore.rules and hosting (live `/r/` page asks for the password). NOT deployed: functions (account-erasure deletes `handleLinks`). Like every function here, it waits on Blaze (owner item #3): deploy refuses on Spark. Use the npm `firebase-tools` (`"$(npm prefix -g)/bin/firebase"`); the standalone `/usr/local/bin/firebase` crashes in the functions predeploy (`reading 'stdin'`). Not tried end to end on a device.
- BN strings for the new keys await native review (bn_pending_review.txt).

## 115. Critique of 2026-10-27, leftovers (`DOCS/old/critic oct27.md`)
Findings 1-9, 11-18 and 20 were fixed 2026-10-27 (see `issues_fixed.md` §115). Finding 10 (keys in the Drive-synced folder) was dropped by the owner: Drive is considered safe. Still open:
- **#19** RTDB code (`core/realtime/`, typing channel, viewer RTDB path, `firebase_database`) is still on `main`, unused. Parking it on a branch is the owner's call. (`features/indriyo` is no longer unused: since 2026-10-29 it ships in every build behind Settings → Advanced → Indriyo, owner's choice.)
- **#8** the app now thins shared-ride and public-route polylines to ≤ 1,000 points (`23d7e7cb`, `core/utils/polyline_simplify.dart`), but build 29 still sends the raw track, so the rules have no cap yet. Add `polyline.size() <= 1000` once `config/app.minBuild` passes that release. Shares already in Firestore keep their old long polylines. Making a route public now also replaces the owner's stored route trail with the thinned copy (≥ 5 m accuracy).
- **#16** votes now carry `uid` (`7a3b2add`) and erasure finds them by query, but the full-scan "delete legacy votes" step stays (marked `shortcut:`): build 29 writes `{value}` only and overwrites a backfilled `uid` on a vote flip. Once `config/app.minBuild` passes that release: run `scripts/oneoff/backfill_vote_uid.js` again, make `uid` required in `voteDocValid`, and delete the scan step.

## Lane H leftovers: Settings and UX GitHub issues (2026-10-29)
- **#35 Fuel charts don't follow km/mi (still open).** The unit labels now come from the ARBs (`unitLitre`, `unitKmPerLitre`, `unitMpg`), and every place spells it `km/L`. The third criterion, "charts follow the km/mi choice", is not done. The only km/mi choice is `maintenanceImperialProvider` (pref `maintenance_imperial_units`). No analytics chart reads it: `ChartPresentation.unit` takes only `AppLocalizations`, `kmHeader` is hard-coded to `km`, and the plotted values come in km straight from `chart.preview()` / `chart.detail()` (`stats_screen.dart`, `analytics_detail_screen.dart`). To do it, pass `imperial` into `ChartInput` or `ChartPresentation`, then convert the values (mpg, ৳/mi, mi) in `fuel_charts.dart` together with their units, table and insights. Decide first whether the distance and speed charts on the same screen should switch to mi as well. Switching only the fuel charts would leave that screen mixing km and mi.
- **#43 Home-screen widgets (still open).** The values the app writes now follow the rider's language and km/mi choice (see `issues_fixed.md`, Lane H). Still to do:
  - **iOS labels.** The static labels in `ios/ThrottleIQWidget/ThrottleIQWidget.swift` are English literals: "START RIDE", "AUTO-TRACK", "This week:", "WEEK:"/"TOTAL:", "SERVICE", "OVERDUE"/"DUE", "Next:", "APEX HUNTER", and the gallery names. So are the `Placeholder.noData` / `noService` defaults shown before the app first writes anything. To fix: add the strings to a `Localizable.xcstrings` in the widget target, or have Flutter publish them as extra `ti_label_*` keys.
  - **Android labels.** The static labels come from `res/values-bn/strings.xml`, so they follow the phone's language, not the in-app language setting.
  - **Lean ratings.** STREET, CANYON, SPORT and KNEE DOWN (`resolveLeanRating`) are still English.
  - **Refresh.** Changing the language or km/mi does not refresh the widgets. They update on the next refresh: app start, ride save or a maintenance change.
  - **Device check.** Check on a device, with Bangla and miles selected, on both platforms.

## 123. Security sweep of 2026-10-30, leftovers (`security_sweep_2026-10-30.md`, PR #98)
The fixed rows are in `issues_fixed.md` §123. Still open:
- **C6 skipped (GitHub #84):** the legacy-votes full scan in account erasure stays; same condition as §115 #16. C1 turned on retries, so each retry pays for that scan again.
- **C5 shortcut**FIXED 2026-11-06 (#185, `issues_fixed.md` "2026-11-06 parallel lanes"): the app now caps contacts at 5.** :** the app has no limit on emergency contacts (`emergency_contacts_provider.dart`). The function sends to the first 5 by document id. Cap contacts at 5 in the app, or let the rider choose, before `DELIVERY_IMPLEMENTED` goes on.
- **Rules vs builds ≤ 26:** builds 26 and older have no update gate; their writes were not checked against the tightened rules (profile, notifications, routes, follows, roster).
- **firebase-admin 14 in `scripts/`:** stays on 13.10; 14 drops `admin.firestore()` / `admin.auth()` / `admin.credential`, used about 80 times in the scripts. Optional: add `/scripts` to `.github/dependabot.yml`.
- **Owner-only (GitHub #92 #93 #94 #96 #97):** account cleanup, media upload limits, API key restrictions, `secret/`, functions on Blaze. Rules deployed 2026-10-31. Details in the owner's private notes (`DOCS/private/`, git-ignored).

## 124. osv-scanner ignores glob/minimatch advisories until 2026-12-31 (2026-10-31, updated 2026-12-09)
The `security / dependencies` job failed on `1044c3ea`: GHSA-3g3m-2fjr-6pw4 (`glob` 10.5.0) and GHSA-g3hv-75wg-m249 (`minimatch` 9.0.9), published 2026-10-30, in `functions/package-lock.json` only. Path: `firebase-admin` > `@google-cloud/firestore` > `@google-cloud/firestore-api` > `google-gax` 5.0.8 > `rimraf` 5 > `glob` > `minimatch`. `google-gax` declares `rimraf` but its build never requires it, so neither package loads. Fixes exist only in `glob` 14 / `minimatch` 11.
- **Done:** `functions/osv-scanner.toml` ignores both IDs until 2026-12-31, with reasons.
- **Confirmed:** the `security` run on `65353330` is green.
- **2026-12-09:** the job failed again on 12 packages (52 advisories) in `functions/` and `scripts/`. Fixed: overrides for `tar` ^8.1.5 (`scripts/` only; `firebase-tools` 15.38 still asks for ^7.5.21) and `websocket-driver` ^0.8.3, plus in-range updates of `cross-spawn` 7.1.1, `fast-xml-parser` 5.12.1 and `ws` 8.23. Two new advisories on the same chain, GHSA-c6wh-w8c3-cv3g (`glob`, ignore patterns with braces in root) and GHSA-c859-jr93-m5j4 (`minimatch.escape`), are ignored until 2026-12-31 in both `osv-scanner.toml` files. In `scripts/` that `glob` is also loaded by `firebase-tools` (dev tooling, our own fixed patterns).
- **2026-12-31:** `google-gax` no longer pulls `rimraf` in `functions/`, so that ignore file is deleted. Lockfiles updated (`@grpc/grpc-js`, `tar`, `ws`, `js-yaml`, `minimatch` 11). `firebase-tools` 15.40 still pins `glob` 10/14 and `tar` ^7, so the `tar` override stays and five IDs are ignored in `scripts/` only.
- **Open:** when the ignores expire (2027-03-31), recheck `firebase-tools` (16 is out, a major bump) for `glob` 15 and `tar` 8; drop what no longer applies.

## 125. Before a public bug bounty: security docs leak and drift (2026-11-01)
Found while planning the swag bug bounty (published 2026-11-01, GitHub #166).
- **Done 2026-11-08:** `SECURITY.md`, this file, `security_sweep_2026-10-30.md`, `needs_attention.md` and `HANDOFF_Document.md` now name open security items only as "known: <area> hardening pending, not eligible"; the details moved to the owner's git-ignored `DOCS/private/` notes (git history before this change still has them). The stale "live viewer has no App Check" lines were corrected (enforced 2026-11-01, live viewer on reCAPTCHA Enterprise). Researchers are told to run the emulators with `--project demo-throttleiq`. `.agents/rules/parallel-agents.md` now keeps security work off public issues.
- **Owner:** turn the private notes into draft GitHub security advisories if wanted; run the test-account cleanup and update or close #92–#94 to match; decide the Google Maps places (owner item #1).
- **Rule for agents:** never write how to exploit an open weakness into a tracked file. Name the area here, put the details in `DOCS/private/` or a draft advisory.

## 126. "Summarize new issues" workflow fails on every new issue (2026-11-01)
`.github/workflows/summary.yml` (actions/ai-inference) fails in ~6s with `Cannot use 'in' operator to search for 'choices' in OK`. `models.github.ai` (inference and catalog) answers a plain-text `200 OK`, so the GitHub Models API looks retired or changed. Seen on runs #91–#115 (issues #115–#166).
- **Fixed 2026-11-01:** workflow now calls the Gemini API with `curl` (model `gemini-3.5-flash-lite`, repo secret `GEMINI_API_KEY`); `gemini-2.5-flash` returned 404. Verified on test issue #169 (summary comment posted). Move this section to `issues_fixed.md`.
- **Restricted 2026-11-08:** the job runs only for issues from the owner, org members and collaborators (job-level `if:` on `author_association`); outsiders' issues get no summary. This replaced the 2026-11-02 per-day quota for outsiders.
- **Open:** roll out to the other repos via a shared reusable workflow (not built; waits on the owner choosing repos and the public shared repo).

## 127. Glovebox: bike documents and licence wallet, with optional encrypted sync (2026-11-03, GitHub #171)
Idea only, nothing built. Riders keep photos of registration, tax token, insurance, fitness and their driving licence per bike, with expiry reminders. Public `help wanted` + `advanced` issue: https://github.com/blankframe-tech/ThrottleIQ/issues/171
- **Phase 1 (local only):** `image_picker` copy into the app documents dir, metadata in `sqflite`, excluded from OS backups, reminders through the maintenance scheduler.
- **Phase 2 (opt-in cloud sync):** client-side encryption so the server holds ciphertext only, owner-only storage rules with rules tests, cleanup in `onUserAccountDeleted`. No `firebase_storage` or `local_auth` dependency exists yet.
- **Open design questions:** crypto scheme, key recovery (loss means unrecoverable data), whether expiry metadata stays unencrypted, whether to add `local_auth`. Phase 2 waits for a design posted on #171.
- **Not started:** no schema, strings or code. Move to `features.md` when Phase 1 ships.

## 128. App privacy hygiene before TestFlight and the next Play review (2026-11-08)
Code done on `agent/sec-throttleiq-11`; waits on the next AAB and iOS build.
- **Default @handle:** a new rider starts as `rider_` plus six random letters or digits (`defaultUsername()` in `profile_repository.dart`), never anything taken from the email. Onboarding prefills it and the rider can pick their own. Test: `test/features/profile/default_username_test.dart`.
- **Android backup and device transfer:** `android:dataExtractionRules` (`res/xml/data_extraction_rules.xml`) excludes every domain from cloud backup and phone-to-phone transfer on Android 12+, next to `allowBackup="false"` for older Android.
- **Full-screen intent:** `requestPermissions()` no longer asks for it while `SensorConstants.crashAlertsEnabled` is off. The manifest still declares it (owner item 8). Test: `test/core/services/notification_permissions_test.dart`.
- **iOS backup:** after each open, `DatabaseHelper.excludeFromBackup` marks `throttleiq.db` and its `-wal`/`-shm`/`-journal` files excluded from iCloud and Finder backups through the `throttleiq/backup` channel in `AppDelegate.swift`. This matches Android; the owner can still choose to keep iOS backups. Test: `test/database/backup_exclusion_test.dart`.
- **Delete account** now also clears Firestore's offline cache (`terminate()` then `clearPersistence()`) and the live-link key on the phone, best effort after the Auth account is gone (`afterDeleteAccount` in `authNotifierProvider`).
- **Decision recorded:** open reads of places, reviews and forum posts by signed-in riders are accepted as public content. Firestore App Check has been enforced since 2026-11-01 (`HANDOFF_Document.md`). The remaining gap is that there are no per-rider volume or rate limits (§62.12).
- **Open: device checks.** On an iPhone release build, the app's size under Settings > iCloud > Manage Storage > Backups should drop; on Android 12+, the merged manifest shows `dataExtractionRules`. After Delete account, sign in with another account and confirm Firestore still loads.

## 129. Shared route ends: what trimming still leaves (2026-11-08, branch `agent/sec-throttleiq-1`)
Shared rides and public routes now hide each end inside a circle around a secret decoy point, different per rider and per place (`privacy_zone_clipper.dart`, `privacy_zone_salt.dart`). That stops the start or end being recovered as a point. It is still approximate:
- **Residual area.** Someone who sees many of a rider's shares can still narrow an end down to an area several hundred metres across. The share sheet says the hiding is approximate, and new shares default to followers. A real fix is a rider-set privacy zone (pick home on a map, hide everything inside it), or no route line on public shares. Owner decision.
- **Place anchors.** Each place's decoy is tied to an anchor stored in `users/{uid}/private/privacy` (`anchors`, rounded to ~100 m, owner-only). A rider who first shares from a spot ~1 km from home can get a second anchor near home later, so a handful of early shares use the other decoy. Offline shares with no cached privacy doc use a one-off random decoy.
- **Loop rides** keep a middle section that passes near home (only the leading and trailing runs are trimmed).
- **Old shares** keep the old clip until the owner runs `scripts/oneoff/reclip_shared_routes.js` (see `scripts/README.md`).

## 130. Social "You don't have permission to view this" on an iPhone build: cause was a missing flag, not the rules (2026-11-09, FIXED for that build)
A release build installed with plain `flutter run --release` (no `--dart-define=APP_CHECK_DEBUG=true`) uses App Attest, which the personal Apple team cannot pass, so Firestore (App Check enforced since 2026-11-01) refused every read with `permission-denied`: Social Rides stayed loading, People and Forums showed `errPermissionDenied`. Fix: build with `scripts/deploy.sh` or add `--dart-define=APP_CHECK_DEBUG=true` (the owner's debug token is already registered; `guides/app_check.md` option B). Never put that flag in the AAB. The rules were also redeployed from `main` (`629cd4ab`) the same day, which was not needed for this bug. Hit again on the +40 install (2026-11-12); the deploy skill's step 3 and `.agents/rules/deploy.md` now carry the flag (fixed 2026-11-12, uncommitted).

## 131. Forgotten ride cut: open checks (2026-12-04, branch `feat/forgotten-ride-cutoff`, uncommitted)
"Still riding?" notification after 5 min still + an end-sheet switch that cuts the ride back to when the bike stopped (`features.md`, "Forgotten ride cut").
- **Device checks.** Not run on a phone. Check the notification fires with the screen off (Android foreground service; iOS may suspend the app while still, so it can be late), and the cut on a real forgotten ride (distance, time, elevation on the summary).
- **Jam false alarms.** A 5+ min crawl under ~11 km/h also gets the notification once. Tune `ForgottenRideWatch.vehicleSpeedMs` / `idleLimit` if testers complain.
- **Not auto-ended.** Recording and live sharing keep running until the rider ends the ride; auto-end/auto-pause is an owner decision.
- **Not rebuilt after a cut:** hard-brake/overspeed counts and lean/g peaks (tail events are rare).
- **Bangla strings** await review (`bn_pending_review.txt`).

- **Maintenance sheets (2026-11-19 review, `DOCS/Handoffs for Non Coding Agents/thisweek/feedback.html`)**: still open: quick service and check details sheets are English-only (about 22 hardcoded labels); quick sheet has no Undo after saving; two logging UIs and two check-detail UIs overlap; `consumables_health_card.dart` may be dead code. Fixed since: CALIBRATE is hidden when a check has no config, the quick sheet warns on a low odometer, and it no longer guesses the shop kind.
- **Key-screen goldens fail on the owner's Mac (2026-11-19)**: all 6 in `test/key_screens_golden_test.dart` (login, cockpit, Settings > Advanced) are off by ~0.4% pixels, so the macOS `scripts/check.sh` (and the pre-push hook) fails; CI skips the file. These screens didn't change, so it's probably font or Flutter version drift: confirmed: they fail the same on `39cac5c2` (before the maintenance work); regenerate with `--update-goldens`.

## 132. `cla` and `Greetings` fail at startup on pull requests (2026-12-09)
Every `pull_request_target` run of `cla.yml` and `greetings.yml` has ended in `startup_failure` since 2026-12-03 (15 on 2026-12-08, including release PR #255). The last good runs were on 2026-12-01. Neither file has changed since 2026-11-28, and both still pass on `issues` / `issue_comment` events.
- **Likely cause:** a repo or `blankframe-tech` org Actions setting changed around 2026-12-02 (maximum workflow permissions, or the allowed-actions policy). The agent's `gh` token gets HTTP 403 on `actions/permissions`.
- **Owner:** open a failed run (e.g. https://github.com/blankframe-tech/ThrottleIQ/actions/runs/48176819345) for the exact error, then check Settings → Actions → General for the repo and the org.
- **Impact:** neither check is required, so merges aren't blocked, but outside contributors aren't asked to sign the CLA.

## 133. Max speed and auto-ride follow-ups (2026-12-14, after #257–#262, #268)
- **iOS accuracy (2026-12-20):** a pocket iPhone ride (10.4 km, same ride as a handlebar-mounted Android) had only 6 of 695 fixes at ≤ 8 m (mean 11.6 m; Android 2.2 m), so its summary max read 25.6 km/h while its points reach 74 km/h. The gate is now ≤ 9 m (`SensorConstants.maxSpeedFixAccuracyM`), which sits between those real fixes (8.0–8.9 m) and the #258 burst (≥ 9.66 m); a narrow margin tuned on two rides. Owner: export the swapped ride (iPhone mounted, Android in pocket) to tell OS from placement, then revisit. The iPhone also scored 100 vs Android 64 because it counted 0 hard brakes vs 6: the pocket phone can't feel braking, so scores aren't comparable across mounting styles. The 20 Dec ride in the app still shows the old max (past rides aren't recomputed).
- **First fix of a segment:** a spike on the first fix after start or resume has no previous fix to compare with; only the accuracy gate can catch it.
- **Ungated fallback:** when no fix in a ride is ≤ 9 m, the max falls back to all non-clamped fixes, which can include a warm-up burst like #258.
- **Old rides on other devices:** `RideMaxSpeedHeal` only heals rides whose `ride_points` are on this device; others wait for the recording device to sync. A shared ride's top-level snapshot keeps its old `maxSpeedKmh` until re-shared.
- **Auto-detected trips older than 14 days** never become ride rows: their fixes are already purged (`AutoRidePromoter.lookback`). Detections split by a recorded ride stay summary-only.

## 134. Follow-ups from the 2026-12-18 parallel session (#284–#288)

- The tour's `tour_auto.jpg` (Settings) is still a phone capture from 2026-12-23; the other pictures were recaptured on 2026-12-25 (`app/test/tour_captures.dart`). All are dark and English only.
- Simple mode is stored per device and not cleared on sign-out, so a second new account on the same phone still gets the full first-run tour.
- Review photos (#286): rules deployed 2026-12-19; the functions part (account deletion removes review photos) waits on Blaze.
- CI `dependencies` fails on every branch: GHSA-rfgr-cjwv-66j6, semver 7.8.5 → 7.8.6 in `functions/` and `scripts/` lockfiles.
- `app/test/features/routes/navigation_replay_test.dart` (if still present) uses a fixed temp path `tiq_no_speed.gpx`; overlapping gates delete each other's file.
- Overlapping `check.sh` runs clash on emulator port 8080; workaround `CHECK_FIREBASE_CONFIG=<copy of firebase.json on other ports>`.
- Forum post bodies render as plain `Text`: links (e.g. the suggest.bike guide posts) are not tappable.
- A single review photo renders as a full-width 160 px banner (reused forum widget).
- Own-profile badge section has no widget test; nothing from this session was checked on a device.

## 135. Places "Search wider": server-side per-uid limit once on Blaze (2026-12-19, #300)

- The wider-search caps (`app/lib/features/poi_directory/domain/wide_search.dart`: 25 km 5/h 12/day, 100 km 2/h 4/day, 250/400 docs per search) are enforced in the app only. A modified client, or clearing app data, bypasses them, and Firestore rules can't count reads on Spark.
- Upgrade once the project moves to Blaze: a callable Cloud Function that does the search (text match server-side, bounded query) and keeps a per-uid quota in Firestore; the app then calls it instead of `RidePlacesCache.widen`.
- Known limit meanwhile: a range over its limit keeps only its first places in geohash order (one corner of the cell, not the nearest). Fine while places outside Dhaka are few.
- Not checked on a device: the 25 → 100 km flow and its messages.

## 136. ThrottleX (`com.alloy.throttlex`) benchmark — unwired telemetry widgets, analytics roadmap & store alignment (2026-12-22)

Captured from comparing `com.alloy.throttlex` (`ThrottleX: Lean Angle Tracker`) against ThrottleIQ. Full teardown and prioritized backlog: [`throttlex_benchmark_and_analytics.md`](../For%20Devs%20and%20Contributors/architecture/throttlex_benchmark_and_analytics.md).

- **Store/GTM:** `play_listing_v1/en.md` leads with `ThrottleIQ: Bike Service Book` while `play_listing_v3/make.mjs` opens screenshots with `01_record` / `02_feed` / `03_analytics` before `04_garage`. Align copy and slide order around one clear hero promise so ThrottleIQ stays distinct from `ThrottleX`, and publish web FAQ/setup docs (pocket-friendly GPS lean + OEM battery guides).
- **Built 2026-12-22 (in `1.0.0+48`; the new screens are not yet checked on a phone):** L/R lean saved per ride (schema v34); lean and G gauges, lap timer and voice coach in the cockpit ⋮ menu (hidden in Simple mode); sensor check on the Record tab; ride summary cards (cornering, G-G scatter, speed mix, corners, skill radar, per-100-km, climb, jam fuel cost); replay lean; four analytics charts (lean balance, harsh events per 100 km, speed by start hour with jam share); KML and PDF export. Lean, G and corner figures replayed from stored points are estimates.
- **Still open:** public finished-ride web card (needs a public collection, deny tests, hosting page and account-deletion cleanup); using Record and Garage before sign-in (needs a local identity and a safe hand-over of rows on sign-in); one-time Pro unlock (needs a price and a Play product); rigid-mount 100 Hz IMU mode; hill vs flat km/L (fuel is only known per fill-up); speed-band and jam-fuel trends across rides; web FAQ / OEM setup page and Play screenshot order (store/GTM). Keep `SensorConstants.crashAlertsEnabled = false` and no `SEND_SMS` until BD road calibration.
