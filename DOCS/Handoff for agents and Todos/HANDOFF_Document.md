# ThrottleIQ — Handoff Document

_Last updated: 2026-12-26._

**Branches (2026-10-25):**
- `main` and `mayabi` are the only long-lived branches (`experimental` is gone from `origin`). On 2026-10-25 every lane, `worktree-agent-*`, `fix/reads-104`, `integration/agent-rooms-2026-10-22` and `indriyo` branch was merged into `main` (or already in it) and deleted locally and on `origin`.
- `lane/f-wcag-contrast` (WCAG AA palette, owner item 24) was merged into `main` on the owner's instruction, 2026-10-25.
- Three Dependabot branches exist on `origin` (owner item 16).

**Indriyo** (digital rearview mirror / ADAS HUD, `app/lib/features/indriyo/`) lives in `main` since 2026-10-25. Since 2026-10-29 it is in every build, switched on per phone in Settings → Advanced → Indriyo (pairing: stream address, Test connection, Demo mode; `IndriyoSettingsNotifier`, prefs `indriyo_*`). The `INDRIYO` dart-define is gone. It is off by default and demo mode is off by default, so riders without the camera never see it. Tests: `test/features/profile/advanced_settings_screen_test.dart`, `active_ride_screen_test.dart`. The HUD has never run with a real camera. `255bf4ce` was installed as a release build on the owner's iPhone on 2026-10-29. Build trap: after the Firebase 4.x upgrade, `flutter run` failed with `failed to find blueprint corresponding to PIF GUID ... PACKAGE-RESOURCE:mobile_scanner`; fixed by `flutter clean` plus deleting `~/Library/Developer/Xcode/DerivedData/Runner-*`.

**`mayabi`** (Maya Ride integration kit, worktree `.claude/worktrees/mayabi`, 8 commits ahead, last merged `main` 2026-10-22). The kit is `mayabi/` (package `throttleiq_mayabi`), plus `functions/src/partner-api/` on our side. Owner decision 2026-10-17: never merged into `main`, and no cherry-picks into `main` without asking. Details and go-live steps are in the HANDOFF on that branch and in its `mayabi_todos.md`; the pilot is owner item 7.
- Keep it current by merging `main` into it (since 2026-10-22; no rebase, so no force-push), then `scripts/check.sh`, then `git push origin mayabi`. Expect conflicts in `app_en.arb`/`app_bn.arb`, `active_ride_screen.dart`, `firebase.json`, `functions/src/index.ts` and `scripts/check.sh`.
- After a merge that touches a vendored app file, copy it again into `mayabi/lib/src/vendor/` (`test/vendor_sync_test.dart` fails on drift).
- Releases from that branch: its `scripts/deploy.sh` tags `<tag>-<branch>` and publishes a non-latest prerelease, so `releases/latest` stays a `main` build.

## Start here

- **Quality gate:** `scripts/check.sh`, once per change set (CI and the pre-push hook run it too). Rules: `.agents/rules/qa-gate.md`.
- **Deploy and release:** the `deploy` skill / `scripts/deploy.sh` (`.agents/rules/deploy.md`). Firebase deploy order (rules, indexes, Hosting, functions): `SECURITY.md` "Owner runbooks".
- **Parallel agents:** one worktree per agent (`.agents/rules/parallel-agents.md`). Always-on tools: `.agents/rules/efficiency-tools.md`.
- **Open work:**
  - Developer issues: [`issues_open.md`](issues_open.md) (§N numbers never change; fixed ones move to `issues_fixed.md`).
  - Owner items (accounts, money, devices, decisions): [`needs_attention.md`](needs_attention.md) and `~/Everything/dev/housekeeping/OWNER_WORKS.md` (the old owner page, items 0–36, is archived at `~/Everything/dev/housekeeping/Extras/archive/owner_works_now.html`). "Owner item N" in this file means that page.
  - External review and score: `judge.md` (repo root).
- **What is built:** [`features.md`](features.md). Architecture: `DOCS/For Devs and Contributors/architecture/` (`arch.md`, `PRD.md`, `auto_tracking_plan.md`, `vehicle_state_engine.md`). Machine setup: `DOCS/For Devs and Contributors/guides/SETUP.md`.
- **Updating this file:** change "Current status" when it changes, and add a dated log entry at the top of "Recent sessions". Drop log entries a newcomer no longer needs; git keeps the history.

## Current status

### Release

- **`1.0.0+49` (2026-12-22; same code as +48, whose versionCode Play had already used):** telemetry extras (§136, schema v34), trimmed Android keep rules (101.B5; a release APK only launched to sign-in on an emulator, so check Google sign-in, sync and notifications on an Android phone before promoting it), and the open Dependabot updates (mockito 5.8.1 left out: it does not resolve with this Flutter SDK). AAB and EN/BN notes: `app/build/app/outputs/bundle/release/`; the Play upload is manual.

- **`deploy.sh` guard:** the AAB step aborts if `APP_CHECK_DEBUG` is among the build defines; the AAB is for Play Console (Play Integrity) and only the iPhone run uses the debug token (without it App Attest fails on the personal team and Firestore reads are `permission-denied`).
- **Latest release:** `v1.0.0-build56` (`1.0.0+56`, 2026-12-27) on GitHub. Build 55 is live on Google Play in 177 countries (checked 2026-12-27).
- **Earlier release, for reference:** `beta-v4.16.0` (`1.0.0-beta.4.16.0+41`, 2026-11-26) on GitHub, notes only, tagged at the bump commit `0e7d603a` (release PR #244). Ships Simple mode (#240–#243) and the Maintenance Records screen and quick-sheet fixes. AAB +41 signed with the upload key (versionCode 41 checked in the merged manifest), notes (EN + BN) in `app/build/app/outputs/bundle/release/release-notes-41.md`; **not uploaded to Play yet** (manual). Installed on the iPhone (debug provider). +40 (2026-11-12) was built but never released; its Crashlytics fixes ship in +41. Android ships through Google Play only: the install page https://throttleiqfb.web.app/install/ has only the Play invite flow. No release carries an APK or AAB any more (all removed 2026-10-24).
- **`config/app.minBuild = 35`** (set 2026-11-01 with App Check enforcement). Builds 27–34 see the update screen; builds 26 and older have no gate. From build 38 the gate is live (a snapshot listener), so raising `minBuild` reaches riders with the app open, and its button opens Google Play on Android.
- **Old update link:** builds 27-29 link `https://blankframe.tech/ThrottleIQ/install`, which reaches the install page only through a redirect page in the landing-page repo (`throttle-iq/old-install-link.html`). Keep that page while those builds exist.
- **Google Play:** public and in production since December 2026 (version 1.0.0). Earlier history: `1.0.0-beta.4.12.0+35` uploaded to the Play Console on 2026-10-31 (before it, the last build on record on the internal track was `1.0.0-beta.1+3` from 2026-08-29, which has no update gate). Owner item 4.
- **iPhone:** no TestFlight or App Store build. The founder's iPhone gets `flutter run --release` builds signed by personal team `NJ4675FFUX`. Apple enrolment: owner item 21.

### On `main`, not released yet

Everything after `5a935e93` (the 4.7.1 bump):
- Ride ⋮ actions menu, minimize and a ride-in-progress strip (`cc84defc`, `features.md`).
- Speed colours on the full-screen ride map; live-share teardown also removes `/live_shares/{token}` (§99.4).
- Update-gate link points at Hosting (`f4642301`); the place detail screen hides the Google column (§105).
- Moderation: `public/community.html`, findable reports, rules-checked report snapshots with 90-day retention (`DOCS/General/Files for Stores/moderation_policy.md`).
- Chat anonymisation on account deletion (`functions/`, needs Blaze to run).
- App Check sideload gate (`d92f694e`). A build with it must ship through Google Play: once App Check is set up, a sideloaded Android release build blocks itself. Settle owner items 17 and 32 before the next release.
- Live-ride places from an on-device cache with `updatedAt > lastPull` pulls, 10 km around the rider every 5 km (was 25 km straight from Firestore; §104.1, `issues_fixed.md`).
- Quota outage mode (§104.6), the `dispose()` fix (`4b914c10`, §106), and the dark-mode map filter (`fb3b9297`).
- Feature tour v5: real-screen captures with pinned callouts, one accent colour, steps grouped by tab (`ea939409`, `features.md`).

- Critique 2026-10-27 fixes (`DOCS/old/critic oct27.md`, `issues_fixed.md` §115): counter, forum, block and shared-ride rules; sync after a ride ends and on resume; Edit Bike no longer undoes km; restored rides keep event counts; blocked riders hidden in comments and forums; forum follow fixed. Follow-ups 2026-10-28: shared and public route lines capped at 1,000 points, vote docs carry `uid`, `syncOdometer` fixed, `fake_cloud_firestore` tests. Owner steps: `needs_attention.md` (vote `uid` deploy and backfill before the release; cleanup after it becomes minBuild; phone checks; critique #19). Leftovers: `issues_open.md` §115.

- 2026-10-29 parallel lanes (A–K, see Recent sessions): ride delete rolls back bike stats, GPX import and "Export my rides", "Not a motorcycle ride", ride replay, Year in Review, tab state kept across switches, Settings OEM guide and cockpit-flash switch, forum replies queue offline, Firebase providers, bare-catch triage, first goldens and the text-scale sweep, CI pinned and once per PR. **Needs a rules deploy** for the §104.2 shared group-ride positions doc and the §104.3 own-votes query (both fall back until then; additive, build 29 safe). New plugin `file_selector`: run `pod install` before the next iOS build.

- **Security sweep 2026-10-30 (PR #98, `31bd0b41`):** 25 fixes across rules, functions, scripts, CI, the app and docs; C6 skipped. Rules and functions are **not deployed**; the app parts (live-link password minimum 12, token no longer logged) ship with the next release. Plan, results and deploy notes: `security_sweep_2026-10-30.md`; leftovers `issues_open.md` §123.

Shipping these is owner item 26.

### Production backend

| Part | State |
|---|---|
| Firestore rules and indexes | Rules deployed 2026-12-09 from `main` `dea7e78d`. The only change since 2026-11-09 is the off-road `jump` impact label (#239). Indexes unchanged. Before that: redeployed 2026-11-09 from `main` `629cd4ab`. Earlier: deployed 2026-10-27 from `5bbb53f1` (includes §104.1 places `updatedAt` and the 2026-10-27 follow-graph/places/reviews/legacy-blocks rules). **Email migration ran 2026-10-27:** 53/53 profile emails moved to `private/account`, 8 verified got an `emailLookup`, re-run reports 0 (owner item 2 done). The critique-fix rules and indexes (`7822003a`, `c3f9072c`) were deployed the same day (`SECURITY.md` step 10). **Deployed 2026-10-29 from `4a16cc37`:** the vote `uid` rules and `votes.uid` index (`7a3b2add`), the §104.2 positions doc, the §104.3 own-votes list rule and the 20-rider cap. Vote backfill ran 2026-10-29 (110/110; re-run once `config/app.minBuild` passes the next release). **Not deployed yet:** the 2026-10-30 security sweep rules (PR #98, nine tightenings with deny tests; GitHub #97). |
| Hosting | Deployed 2026-10-27 (`privacy.html` §5: email no longer visible to riders, effective date 27 Oct; earlier §1/§8/§9 and `community.html`). |
| Cloud Functions | Never deployed: the project is on Spark (owner item 3). So `onUserAccountDeleted`, `purgeOldGpsTracks`, the report-snapshot purge and chat moderation don't run. Account deletion is manual: `DOCS/For Devs and Contributors/guides/account_deletion_runbook.md`. |
| Quota alert | Live since 2026-10-21 (`scripts/monitoring/firestore-quota-alert.yaml`, policy `alertPolicies/13055223357814148266`). Production used 3-14% of daily reads in the week before. |
| `places` collection | 1,238 docs, including 717 from a Google Maps scrape (2026-10-19). Take-down decision: owner item 1 (`scripts/oneoff/revert_google_places.js`, ready, never run). |
| Realtime Database | No instance; `database.rules.json` denies everything. The dormant client code in `app/lib/core/realtime/` waits on the quota decision (owner item 3). |
| App Check | **Firestore enforced since 2026-11-01 09:22 UTC.** Android: Play Integrity (Play app-signing SHA-256; Play Console linked to `throttleiqfb`). Web: live viewer on reCAPTCHA Enterprise (web app `1:603325098273:web:be5218289b72e2d9fcf660`, key `6Lc02wou…`, min score 0.5). iOS: only the owner's iPhone, via a registered debug token (`deploy.sh` passes `APP_CHECK_DEBUG=true`); App Attest waits on the paid team. Sideloaded/self-built Android builds and other iPhones lose Firestore. Rollback: App Check → APIs → Cloud Firestore → Unenforce. Runbook: `DOCS/For Devs and Contributors/guides/app_check.md`. |

### Built but never run on a real phone

Owner item 5 covers the core ride; the rest stays here until someone checks it. Simulator E2E (`integration_test/e2e_test.dart`) passes 4/4 but mostly proves launch and teardown.
- **Recording:**
  - A manual ride of 10+ min with the screen locked.
  - Swipe the app away mid-ride: the restored ride must include the missing minutes (B5). Repeat on a Xiaomi or realme with default settings (OEM guide).
  - Ride-start permission flow (B4); minimize and the ride-in-progress strip; the phone-placement pill.
  - Route navigation records the ride (§78.21): turn banner at real corners, off-route at 100 m, closing the banner leaves recording on.
  - GPS-speed fallback (§49), gyro heading (§78.12).
- **Crash detection (shadow mode):** `ImpactDetector` at 50 Hz on a mount and in a pocket, the battery cost of 50 Hz (§78.1), and the "Did you fall?" card.
- **Off-road mode (2026-11-20, #239):** cockpit icon chip (`rideTerrainProvider`, session-only, reset each ride start) sets `ImpactDetector.offRoad`: ask bar 5 g (`impactAskThresholdOffRoad`, uncalibrated), a landing after free fall needs the bike lying down (`_rotationHeld`) to reach tier 1, tier 2 needs `_rotationHeld`. Stamped as `features.terrain = offRoad`. New answer "No, a jump or landing" = label `jump` (rules deployed 2026-12-09). Merged in PR #253; the chip sits inside the cockpit's `if (!simple)`. Open: tune the 5 g bar from jump-ride labels (`crash_stats.js` counts `jump` as a false question).
- **Offline:** in airplane mode, end a ride (must finish at once), share with a photo (must return quickly and post once when back online), and kill and reopen mid-ride (§25, §26). The quota strip has only been seen in tests.
- **Auto-tracking (§93.3, §37):** stands down after a manual Start; a jam-split commute counts as one ride; the 9 pm digest; the active-hours window. Note battery % over a day (101.C6).
- **Live share:** in traffic the viewer must never show "updates delayed"; teardown after a kill.
- **Two accounts, two phones:**
  - Group ride: invite, join by code, the "joined" notification, stale dots.
  - Push-to-talk voice notes through a Bluetooth headset.
  - Chat: both directions, the blocked sender, report from chat, the deleted-rider view.
  - The Riding Now strip, and bike visibility tiers.
- **Sync:** two phones on one account (last-writer-wins, UTC ride times); the v29 schema upgrade over a real install; GPS trails restored after a reinstall; Google sign-in.
- **Places:** 1,238 places render in Dhaka, the full-screen map, the carousel against the bottom nav, and the GPS-off flows.
- **Maintenance redesign (§95.1)** and its notifications.
- **Widgets:** `home_widget` 0.10 on both launchers, and the iOS App Group setup (§98).
- **Themes:** both themes across real screens, plus the dark map filter.
- **Other:**
  - A test crash reaching the Crashlytics console.
  - SafeQR scanned off real paper.
  - Bangla on a real device.
  - Account deletion with re-auth.
  - The App Check gate on a sideloaded release build (owner item 32).
- **Vehicle State Engine tuning:** see `vehicle_state_engine.md`.

### Before launch (developer side)

- §104.1: nearby places re-read every 5 km, now 2.4× more reads after the Google import. Fix before launch.
- §104.2-104.3: built 2026-10-29, waits for the rules deploy; §104.4 needs the follower backfill (`issues_open.md` §104).
- §110.4: admin email fallback, waits on the owner setting the `admin` claim.

## Decisions in force

| Area | Decision |
|---|---|
| Firebase plan | Spark until the owner decides (owner item 3). Functions, TTL and full deletion wait on Blaze. |
| Crash detection | Shadow mode only: nothing alerts anyone. Keep it off until it is calibrated on real rides. |
| Multi-device edits | Last-writer-wins (founder C4, 2026-10-14). |
| Detected trips | Add their km to the active bike's odometer (§93.1, 2026-10-07). |
| Deleting a bike | Archives it (§102). |
| Bangla dates | English-style dates in the Bangla font, Western digits (§102). |
| Analytics | On by default, disclosed opt-out (owner item 14, 2026-10-22). |
| Deleted rider's chats | Anonymised, not deleted (owner item 13, 2026-10-21). |
| Moderation | Reports plus manual admin review within 24 h (owner item 15). |
| Google data in Places | Ratings dropped (2026-10-19). Keeping or removing the scraped places: owner item 1. |
| First Play submission | Keeps background location and the full-screen intent, with declarations (owner item 8, 2026-10-21). |
| App Check | Enforced on Firestore since 2026-11-01 (see the backend table). Left: App Attest once the paid Apple team is set up. |
| Apple Developer Program | Enrol (owner item 21, 2026-10-21). |
| Map tiles | Thunderforest `atlas` in release builds; the key is in gitignored `secret/tiles.env`, which `scripts/deploy.sh` reads. Free tier: 150k tiles a month. |
| Impact records | Cloud `impactEvents` copies outlive a local ride delete (2026-10-15 merge). |
| `mayabi` | Never merged into `main` (2026-10-17). |
| Routes section | Archived 2026-12-18 (#285): UI removed, backend data and rules kept; Saved is a chip in Places. Record and restore steps: [`DOCS/For Devs and Contributors/decisions/2026-12-18-routes-archived.md`](../For%20Devs%20and%20Contributors/decisions/2026-12-18-routes-archived.md). |
| Forums | Simplified 2026-12-19 (#298): feed first, Post button, Brands board, 5 shown topic boards, keyword topic suggester. Pulse, Hubs, Notice Board card, Brand paddocks, Rider clubs and Create a forum hidden in the app only; all forum data, rules and indexes kept. Record and restore steps: [`DOCS/For Devs and Contributors/decisions/2026-12-19-forums-simplified.md`](../For%20Devs%20and%20Contributors/decisions/2026-12-19-forums-simplified.md). |
| Outside contributions | LICENSE is BSL 1.1 since 2026-11-07 (was TSAL v1.1): Additional Use Grant bans competing ride/motorcycle/car apps, each version turns Apache-2.0 two years after publication; brand in `TRADEMARKS.md`. Contributions need `CLA.md`, signed by PR comment via `.github/workflows/cla.yml`; signatures on branch `cla-signatures` (keep it unprotected). PRs go to `main` (2026-10-28). |

## Key facts

| Thing | Value |
|---|---|
| Firebase project | `throttleiqfb` (asia-south1), Spark plan |
| App id | `com.bft.throttleiq` (Android and iOS) |
| Version, schema | `1.0.0+50`; local DB schema v35 (`database_helper.dart`) |
| Tests | 2026-10-21/22: about 2,300 Flutter tests, 315 rules tests, functions unit and emulator suites. All through `scripts/check.sh`. |
| File storage | Cloudinary, cloud `vjvcigkt` (upload hardening pending: owner item 11). No Firebase Storage. |
| Signing | `throttleiq-release.keystore` (repo root, gitignored, backed up 2026-09-21) and `app/android/key.properties`. Moving it out of the Drive-synced repo: owner item 9. |
| Accounts | GCP project owner: `blankframe.technologies@gmail.com`. In-app admin: `the.abraar.rar@gmail.com` (`admin` claim, or the email fallback in `firestore.rules`, §110.4). Privacy and deletion contact: hello@blankframe.tech. |
| Play publishing | Service account `throttleiq-play-publisher` in GCP project `throttle-iq-gcc1`; key in gitignored `secret/`. |
| Founder's iPhone | udid `00008120-001E5D190A85A01E` |
| Privacy policy | https://www.blankframe.tech/throttle-iq/privacy/ |
| Judgement calls | `DOCS/For Devs and Contributors/architecture/assumptions.md` |
| Offline writes | A write the rider asked for goes through `app/lib/core/cloud/outbox_service.dart`, never a bare `await` on Firestore: an awaited write with no connection never completes (and doesn't throw). Optional telemetry uses a best-effort write with a timeout. |
| Android version codes | The AAB carries the pubspec build number. Bump it for every release; Play rejects a reused code. |
| Release assets | None. `deploy.sh` builds the AAB locally for a manual Play Console upload; GitHub releases hold notes and the install link only. |

## Operational notes

- **Firebase CLI:** use `npx firebase-tools@15` (the standalone binary's npm crashes in predeploy). Never run a bare `firebase deploy`; name the targets.
- **Emulator port:** port 8080 is taken on this Mac. Point `CHECK_FIREBASE_CONFIG` at a copy of `firebase.json` with the Firestore emulator on 8181; the rules tests read `FIRESTORE_EMULATOR_HOST`.
- **Gate base:** when `origin/main` carries another session's rules or functions changes, run `scripts/check.sh --base <fork point>` so the gate doesn't run suites this machine can't.
- **Index check:** Firestore adds an implicit `__name__` field to every composite index. Strip it before diffing the live indexes against `firestore.indexes.json`. Never clear the undeclared ones with `--force` (§84).
- **Admin scripts:** they need throttleiqfb credentials (`GOOGLE_APPLICATION_CREDENTIALS`, or `gcloud auth application-default login` as the GCP owner, then `set-quota-project throttleiqfb`). gcloud's default account here is the Play-publisher service account; use `--account` for the owner. How to run each script: `scripts/README.md`.
- **iOS install:**
  - `flutter run --release -d <udid>` works over USB; skip wireless.
  - If its install step fails, build with `flutter build ios --release`, then `xcrun devicectl device install app --device <udid> build/ios/iphoneos/Runner.app` and `xcrun devicectl device process launch --device <udid> com.bft.throttleiq`.
  - An ad-hoc-signed framework (`codesign -dvv` shows `TeamIdentifier=not set`) means a stale build: `flutter clean && flutter pub get`.
  - Personal-team profiles expire; rebuild to re-sign.
  - `flutter devices` may miss the phone; use `--device-timeout 30`.
- **Don't kill other sessions' processes:** scope any kill to `pkill -f "flutter run -d <udid>"`, and never `xcrun simctl shutdown all` (it broke another agent's E2E run on 2026-10-18).
- **Shared working tree:** one session commits. Never `git add -A`, `dart format lib` or `git checkout -- app` in a tree another session uses.
- **Screen content on a physical iPhone:** there is no screenshot tool. Use the VM service: `curl "$VM_URI/getVM"` for the isolate id, then `curl "$VM_URI/ext.flutter.debugDumpApp?isolateId=$ID"`.
- **Text scale:** the test iPhone runs at `textScaler` 1.1176 with bold text; widget tests run at 1.0.
- **JDK:** Android Studio is not installed. Homebrew `openjdk@21` is, with `JAVA_HOME` set in `~/.zshrc` (§89). Use `$JAVA_HOME/bin/keytool`; `/usr/bin/keytool` is Apple's stub and prints an empty fingerprint.
- **SVG text:** `rsvg-convert` and `flutter_svg` drop `<textPath>` text silently. Place curved text glyph by glyph (see `app/assets/icons/throttleiq-icon-dark.svg`) and rasterise to check.
- **Play Console API:**
  - Uploads use the `/upload/androidpublisher/v3/...` path.
  - After a failed upload, start a new edit; the old one is deleted.
  - `gcloud auth print-access-token` needs `--scopes=https://www.googleapis.com/auth/androidpublisher`.
  - Testers can only be added in the Console UI (the API takes only a Google Group). The app category and the content rating are UI-only too.
  - The Data safety API (`applications.dataSafety`) rejected the CSV for a missing `PSL_SUPPORTED_ACCOUNT_CREATION_METHODS` field. Export the Console's CSV first (owner item 4).
- **Claude tooling:** the Artifact tool cannot delete a published page (the owner deletes it on claude.ai). The `logo-creator` skill needs `GEMINI_API_KEY`, `REMOVE_BG_API_KEY` and `RECRAFT_API_KEY`, none of them set.

## Known limitations

- **Crash detection alerts nobody.** `SensorConstants.crashAlertsEnabled` is `false`; the thresholds are uncalibrated; the crash Cloud Function has no SMS or email provider and has never been deployed. No copy may claim otherwise (§78.1).
- **Navigation is geometric:** it follows a saved route's polyline, with no street names or rerouting. No routing engine exists (`assumptions.md`).
- **Nearby places** are fetched for a 25 km radius and filtered in memory; `GeohashUtil.getNeighbors` is not used by any query (§104.1).
- **Spark quota:** reads run out at about 18 daily riders (§104). Outage mode softens it; it doesn't raise the limit.
- **Auto-tracking on iOS** doesn't survive a force-quit (a platform limit). Android OEM battery managers can still kill it; riders get a one-time guide (§96.1).
- **Module choices** ("Your ThrottleIQ") are stored on the device, not synced.
- **No in-app admin UI:** moderation runs on a console query (`DOCS/General/Files for Stores/moderation_policy.md`).
- **No paid tier,** and no revenue model.

## Recent sessions (newest first)

### 2026-12-27: build 56 (global bikes, GDPR policy)

- **Bike catalogue:** `bike_catalog.dart` covers brands worldwide; `bikeCatalogBrandsForCountry` and `modelsForBrand` put the rider's country (`phoneCountry()`) first. 16 more brand forums in `kBrandPaddocks`; the Brands board queries them in chunks of 30.
- **Privacy policy:** rewritten for EU and UK GDPR (`public/privacy.html`). It says there is no EU or UK representative, and that usage counting is on by default under legitimate interests. Not read by a lawyer.

### 2026-12-27: build 55 (ride links, two phones in step)

- **Ride link:** sharing a ride's picture saves `rideLinks/{rideId}` (anyone may `get`, only the owner lists or writes) and sends `https://throttleiqfb.web.app/ride/<id>`: the app (`/rides/link/:rideId`) or `public/ride.html`. Photos only when the ride is posted publicly. **Rules go live before the app build:** ride and bike deletes now also delete `rideLinks`. The iPhone opens the web page first (no Universal Links on a personal team).
- **Maintenance settings:** merged item by item against `maintenance_settings_base` (schema v36, the copy this phone and the cloud last agreed on). `mergedAt` equal to `updatedAt` marks a write by this kind of build; a write by build 54 or older never overwrites a phone that already has a base. See `MaintenanceSettingsSync`.
- **Deletions:** `deletedRows` also lists `bikes` and `oldRides` (deleted before build 54, sent once, never touching bike totals). A bike with anything newer or not uploaded stays, is uploaded again and comes off the list. Bikes deleted before build 55 are not sent: the other phone may hold the only copy.
- **Miles:** maintenance interval, warning and setup fields take the rider's unit (`typedToKm`).
- **Not checked on real phones:** any of the two-phone parts, and the link on Android with and without the app.

### 2026-12-26: build 54 (riders outside Bangladesh, name search, skills review)

- **Country and language:** `phoneCountry()` (mobile network, then time zone) picks the Emergency number (`emergency_numbers.dart`), the first currency (`core/services/currency.dart`, amounts are relabelled and never converted) and the first km/mi choice (`unit_choice.dart`). Print money with `money()` / `moneyRate()`, dates with `l10n.shortDate` and friends (`app_dates.dart`), odometers with `parseLocalizedDistance`.
- **Riders:** search by name (`nameSearch` on `users`, backfilled for all profiles; run `scripts/oneoff/backfill_name_search.js` again once most riders have build 54), readable default usernames, and joining a group ride starts the rider's own recording.
- **Removed:** the beta "I'm in a jam" button. The `jamLabels` rules and its account deletion stay, because builds up to 53 still write it.
- **Two phones on one account:** deletions reach the other phone through `users/{uid}/private/deletedRows`, an unarchived bike stays, and settings backups merge. Not yet tried on two real phones.
- **Live link:** its key is kept in `users/{uid}/private/liveLink`, so it can be closed after a reinstall. The web viewer speaks all 18 languages.
- **Not checked on a phone:** the maps' start position without GPS, Urdu layout, push to talk with a sliding thumb, widgets with long month names.

- **DOCS tidy, 2026-12-22 (uncommitted):** back to six folders plus local-only `private/` (map: `DOCS/README.md`). Posters, marketing kit, partnerships, private videos and the old ignored-file mirror moved to `../throttle_iq_assets/`, next to the repo (not git). Older entries below may name the old paths.
### 2026-12-19: Maintenance overhaul (plan phases 1–6)

- **Merged:** Phase 6 baseline + receipt backup (#309), Phase 2 odometer check (#315, schema v32).
- **Integration PR (`feat/maintenance-overhaul`) carries the rest:** bike tap → its maintenance page (#313/PR #319), schedules generated from suggest.bike (#314/PR #317), bike notes/to-dos/costs (#311/PR #316, schema v33, **rules deploy needed**), one logger + km snooze (#312/PR #318), plus review fixes (to-do spend dated when ticked, UTC odometer stamps).
- **suggest.bike must be pushed first** (owner review: 6 local commits on its `main`, 55 of 104 bikes with `maintenance`, notes in its `docs/maintenance-research/`). Until then `scripts/check.sh`'s schedule step fails on any machine whose `../suggest.bike` lacks those commits; regenerate with `node scripts/sync_schedules.js`.
- Not checked on a device: plan "Verification" list and `issues_open.md` §95.1.

### 2026-12-18/19

- **Five parallel agents, merged one by one:** settings #284 (PR #289), Places #285 (PR #291), rides/profile #287 (PR #292), Hubs seed #288 (PR #290), review photos #286 (PR #295). See `features.md`.
- **Settings (#289):** overspeed limit, map alert flash, batch export and the password link moved to Advanced; one Simple mode switch on the main page (same `appModulesProvider.simple`). "Password link" was read as the public live link tile; move it back if the owner meant something else.
- **Places (#291):** Routes archived (decision: `DOCS/For Devs and Contributors/decisions/2026-12-18-routes-archived.md`, last commit with it `d27a567b`). Removed with it: the `features/routes/` module, `/routes*` routes, every "Save as route" button, the followed-route line, `NavigationBanner` and "ridden N×" on the active ride. Kept: `users/{uid}/routes` data, its rules and index, `RouteRepository`, `routeId` fields, ~40 unused routes l10n keys. Saved is a chip after All.
- **Rides/profile (#292):** History-first Rides tab, avatar → profile with badges, shared rides behind a button. Followers/following "—": `count()` is server-only and failed or hung (quota, flaky link); `countWithFallback` times out after 6 s and falls back to a plain read, refusing a cache-only answer (stays "—" offline). Code review fixes in `246246ac`.
- **Review photos (#295):** see `features.md`. Rules deployed 2026-12-19; the `onUserAccountDeleted` change waits on Blaze like the rest of `functions/`.
- **Hubs:** 36 suggest.bike articles (32 maintenance/riding guides + 4 /guide/ pages, EN + BN) **posted to production** on 2026-12-18 as the owner's admin account (`the.abraar.rar@gmail.com`) via `scripts/oneoff/seed_suggest_bike_guides.js` (idempotent, `seedSource: 'suggest.bike'` on every post). Links in post bodies are not tappable (plain `Text`).
- **Release beta-v4.19.0 (`1.0.0-beta.4.19.0+44`):** `deploy.sh --skip-ios` (gate passed 179 s), release PR #296 merged, GitHub release `beta-v4.19.0` created, AAB 102.6 MB built from `e2b6e2f1`, EN/BN notes in `release-notes-44.md` (412 / 392 chars). Not installed on the iPhone (not reachable). Owner: upload the AAB + notes to Play. `firestore.rules` deployed 2026-12-19 (review photos live; only rules change since the 12-08 deploy). Functions deploy refused: Spark plan, needs Blaze (owner item 3), so `onUserAccountDeleted` still doesn't delete review photos.

### 2026-12-14

- **GitHub #259, merged in PR #267:** `RideMaxSpeedHeal` runs once per version from `app.dart`, caps any stored finished-ride `max_speed_ms` above the thinned-gap 12 m/s² physical ceiling down to `max(rebuildRideAggregates, avg_speed_ms)` with `synced = 0` so Firestore updates too (`3cf8c9b3`: 65.94 → 11.24 m/s).
- **GitHub #257 / #258, merged in PR #266 (follow-up #268, PR #269):** max speed no longer comes from a Doppler spike from rest or a poor-accuracy (> 8 m) GPS warm-up burst; ride 3cf8c9b3 replays at 11.24 m/s instead of 65.9. See `issues_fixed.md`.
- **Auto-detected rides in the Rides list (#261, PR #264):** `AutoRidePromoter` (run by `AutoRideReconcilerService` on launch/foreground, at most every 15 min unless new detections arrived) turns each finished jam-merged detected trip from the last 14 days into a ride row (`is_auto = 1`, confidence `low` so `BikeConfirmationCard` asks multi-bike riders). The detections end `reconciled` with fixes dropped, so a deleted auto ride stays deleted; their `detection_odometer_credits` are removed and the km moved from `odometer_km` to `total_distance_m`/`ride_count`. Skipped while a detection is recording, within 20 min of the trip's end, or when a detection is split across a recorded ride. Ride detail shows an "Auto-detected" chip that opens `BugReportSheet` with the ride id and times in `details` (shared through the native share sheet, as before). The Settings history sheet and `recentDailyRideSummariesProvider` were removed; the row opens `/rides/all`. Not checked on a device.
- **Follow-up #268 (PR #269):** a second Doppler spike right after a rejected one is now clamped (0 + 12 m/s² × dt) and can't set the max; before, a rejected fix (speed 0, clamped) let the next Doppler speed through unbounded.
- **Themes (#260, PR #265):** Dark Classic is the default; the Light / Dark / System setting is gone (each theme has one brightness); the picker is a dropdown in Settings → Appearance with Dark Classic, Neo White, Neo Dark, Retro White and White Editorial. Nocturne and Classic light were dropped; old prefs migrate once on launch (`migrateLegacyTheme`).
- **Year in Review sample video (#262, PR #263):** rendered from the real story pages with sample stats (4,730 km, 200 rides on 121 days, 207 h, October, Night Owl, 290 km, 132 km/h, RXS 146/200): `DOCS/Handoffs for Non Coding Agents/year_in_review/` (`render.sh`, MP4). A second, git-ignored render `DOCS/private/throttleiq_2026_year_in_review_v2.mp4` came from another session.
- **Reviewed after an outside session merged #263–#267:** all five checked against the code and the ride data; only the #268 gap and a stale Nocturne comment needed fixing.
- **Workspace:** the owner's uncommitted `fix/retro-panel-shadow` work went to `main` as #270 / PR #271 and the branch was deleted. A patch of it and the ride 3cf8c9b3 evidence (screenshot, CSV, JSON, GPX; real GPS, kept out of git) are in git-ignored `DOCS/private/backup/`.
- **`app/pubspec.lock` regenerated for Flutter 3.44.9 (on the beta-v4.18.0 release branch):** Dependabot #230/#231 had resolved transitive packages above what the pinned SDK allows (meta 1.19.0, matcher 0.12.20, test_api 0.7.14, ...), so every `flutter pub get`, CI included, rewrote the lock and `deploy.sh` stopped with "tree changed after the gate". If a Dependabot pub bump touches SDK-pinned packages again, run `flutter pub get` with 3.44.9 and commit the result.
- **Release beta-v4.18.0 (`1.0.0-beta.4.18.0+43`):** release PR #272 merged (merge `136b2ee4`, release build from `83415e3c`); GitHub release `beta-v4.18.0` created; AAB (102.8 MB) built, EN/BN notes written in `release-notes-43.md` (416 / 408 chars). Installed on the owner's iPhone over Wi-Fi (`flutter run --release`, App Check debug token). The first AAB build failed on a `dl.google.com` drop and the retry stalled ~45 min on a hung Maven download before finishing. Owner: upload the AAB and notes to Play.

### 2026-12-09

- **Theme picker, merged in PR #251:** Settings → Advanced → Theme offers Neo (default), Classic (`main`'s Calming / Carbon Mono), Retro (light), Nocturne (dark) and Editorial (light). `AppThemeFamily` (`app_theme_style.dart`) owns palette, shape (`sport` / `curvy` / `retro`, the last with hard card shadows) and type (`AppTypeSet`, read with `context.typeSet`). The hard-coded Barlow call sites in maintenance now go through `context.typeSet`. The choice is saved under the prefs key `theme_family`. The old palettes were darkened where they missed AA (`palette_contrast_test` now covers every palette). Restored the IBM Plex and Space Grotesk fonts, and added IBM Plex Mono 400/500 and IBM Plex Sans 500. `test/theme_sweep_test.dart` renders every key screen in every non-Neo theme. `check.sh` is green. Not run yet: an on-device check and the E2E test.

- **Merged into `main`, branches deleted (local and remote):** #251 (Neo restyle, theme picker, the Neo mockups and early-tester docs; the old `DOCS/old/ui_stuff` removed), #252 (the #105 design note; #105 stays open), and #253 (off-road mode; closed #239; cockpit goldens updated). `pr-245-review`, `worktree-wf_9e4e76be-557-{2,4,5}` and `fix/bn-nothing-found-newline` were already in `main`. `mayabi` is untouched.
- **Firestore rules deployed** from `main` `dea7e78d` (the `jump` label).
- **`security / dependencies` fixed** (issues_open §124): `scripts/` overrides `tar` ^8.1.5 (21 advisories; `firebase-tools` still asks for ^7). Both lockfiles override `websocket-driver` ^0.8.3 and take in-range updates of `cross-spawn`, `fast-xml-parser` and `ws`. Two new `glob`/`minimatch` advisories are ignored until 2026-12-31 in both `osv-scanner.toml` files. The rules (493), RTDB (22) and functions emulator (36) suites pass with tar 8. Not tried with tar 8: a `firebase deploy` of hosting or functions.

- **Release beta-v4.17.0 (`1.0.0-beta.4.17.0+42`):** release PR #255 merged (release commit `316753b8`); GitHub release created; AAB built with the map-tile provider from `secret/tiles.env`, EN/BN notes in `release-notes-42.md`. Installed on the owner's iPhone over Wi-Fi with `devicectl`. Owner: upload the AAB to Play.
- **Retro shadows everywhere (#270, merged in PR #271 on 2026-12-14):** the owner saw no hard shadows in Retro. Since the Neo restyle, most screens draw `EditorialCard` or their own bordered boxes, not `AppCard`/`StatCard`. New `context.panelShadow` (`app_theme_context.dart`): `EditorialCard`, `MetricCard`, `AppCard`, `StatCard` and 62 hand-built surface panels in 39 files now use it. `InkPanel` (the black hero) has no shadow; `Card` widgets don't either (Material elevation can't draw an offset shadow).
- **CI: `cla` and `Greetings` fail at startup on every `pull_request_target` run since 2026-12-03** (workflow files unchanged since 2026-11-28; the same workflows pass on `issues` / `issue_comment`). Likely a repo or org Actions setting; the agent's token can't read it (HTTP 403). Owner: open a failed run's page for the reason. Neither check is required, but outside PRs aren't asked to sign the CLA.

### 2026-12-05

- **Neo v5 restyle, merged in PR #251 (2026-12-09):** the two themes now follow `DOCS/old/Neo/ThrottleIQ_Neo_v5.html` ("sport"): `sportLight`/`sportDark` palettes (race red accent, AA-tuned), Barlow Condensed italic display + Barlow body (bundled in `assets/google_fonts/`, IBM Plex/Space Grotesk removed), `AppShapeProfile.sport` (4-8 px corners). Goldens regenerated; `check.sh` green. Not done: the mockup's new tab layout (Sessions/Map/Garage/Paddock), per-screen layouts (lean meter, plate header), uppercase headings; the year-in-review story keeps its own lime/magenta. E2E (`integration_test/e2e_test.dart`) not run: no simulator booted.

### 2026-11-26

- **Simple mode redesign merged** (PR #243, `5e5087d7`): People / Home / Rides / Bike tabs, Home like Record (bike photo, this month, hold-to-start), Simple cockpit with timer and Share only and battery saver on. Details in `features.md`. The off-road branch (#239) will conflict in the cockpit top bar; its chip belongs inside `if (!simple)`.
- **Release `beta-v4.16.0` (+41):** `scripts/deploy.sh --skip-ios`, then `flutter run --release --no-resident` to the iPhone separately (wireless; a USB cable wasn't seen by the Mac). AAB handed to the owner for the Play upload.

### 2026-11-08

- **Shared-list field checks, group-ride notifications tied to a real ride, legacy comment-delete clause dropped** (branch `agent/sec-throttleiq-2`, not merged or deployed): rules plus app hardening, details in `issues_fixed.md` (top entry). Owner: merge, then deploy rules (`needs_attention.md`) before any +38-or-later upload; the app parts ship with the next AAB.
- **Repo tooling hardened (CI, CLA, owners, exporters):**
  - `summary.yml` runs only for issues from the owner, members and collaborators (§126).
  - `cla.yml`: write token at job level, skips comments on plain issues, allowlist is bots only (maintainers sign once too).
  - `security.yml`: PR scans take `.gitleaks.toml`, `.gitleaksignore` and every `osv-scanner.toml` from the base branch.
  - `ci.yml`: firebase-tools is a locked devDependency in `scripts/` (no global install); an `@opentelemetry/core` override keeps OSV clean.
  - `.github/CODEOWNERS` covers `.github/`, `.claude/`, `.githooks/`, `.agents/`, `scripts/check.sh`, `scripts/deploy.sh` and the scan configs. Takes effect once the ruleset requires code-owner review (owner, #16).
  - `.claude/settings.json` no longer enables the ponytail marketplace; install it at user scope (`.agents/rules/efficiency-tools.md`).
  - `deploy.sh` on `main` pushes `release/<tag>` and opens a PR instead of pushing `main`.
  - `crash_stats.js` and `export_impact_events.js` CSVs prefix cells that start with `= + - @`, tab or CR with `'` (`scripts/csv_cell.js`).
- **Shared-route and photo location privacy** (branch `agent/sec-throttleiq-1`, not merged or released):
  - `PrivacyZoneClipper` centres the hidden circle on a secret decoy point 130-600 m from the start/end, not on the start/end, and trims a random 0-50 m extra per share. The decoy differs per place: `PrivacyZoneSalt.seedsFor` derives each end's seed as HMAC(zoneSalt, anchor), with place anchors (1 km reuse radius) appended to `users/{uid}/private/privacy`. Tests: a circle fit through 6 shares misses the start by >100 m for >=95% of 500 simulated riders, and an offset learned at a known workplace misses home by >100 m for >=95% of 1000 (the same attack with one seed per rider succeeds ~97% of the time). Offline: one-off random seeds, not 0. Residual risk: issues_open §129.
  - The share screen defaults to followers and says the end hiding is approximate (`routeEndsHiddenNote`, BN pending review).
  - `CloudinaryUploadService.upload` re-encodes every photo without EXIF/XMP/IPTC (orientation baked in, long edge capped at 2048 px, JPEG q85) and refuses formats package:image cannot decode (HEIC). Every uploading image picker asks for maxWidth/maxHeight 2048. The outbox gives each queued photo upload 45 s (`kOutboxPhotoUploadTimeout`) instead of 8 s, skips a photo that cannot be re-encoded instead of failing the share, and resumes by `nextPhotoIndex` so a skipped photo cannot cause a re-upload. Weather lookups round lat/lng to 2 decimals.
  - Owner, after the build is on Play: `scripts/oneoff/reclip_shared_routes.js` (re-clips old shared rides and public routes; dry run by default) and `scripts/oneoff/strip_cloudinary_exif.js` (strips metadata from images already on Cloudinary; dry run by default). Then deploy `public/privacy.html` (photo rows, Open-Meteo row, route trimming).

### 2026-11-01

- **App Check enforced on Firestore; bounty published** (commits `ef3fab79`..`aabd4c92`, release `1.0.0-beta.4.15.0+38`):
  - App Check API on; Android Play Integrity, web reCAPTCHA Enterprise (live viewer deployed to Hosting), owner's iPhone on a debug token. Enforced 09:22 UTC; `minBuild` 35.
  - Sideload screen: "Apply for alpha testing" (WhatsApp, asks for the Play email), "Try demo mode" (feature tour; Show-me hidden; ends back on the screen), Play Store.
  - Update gate: live `config/app` listener; Android button opens Google Play, iOS keeps the install page (shortcut until an App Store listing).
  - `SECURITY.md`: swag bounty (tee + cha-nashta-adda; international pays shipping), known issues not eligible, safe harbor. Pinned announcement issue drafted.
  - E1 #92: Play review password rotated (owner, 2026-11-01); test-account cleanup still to run (owner, `needs_attention.md`).
  - Cloudinary: upload limits partly set (details in the owner's git-ignored `DOCS/private/` notes).
- **`deploy.sh` follows the new deploy rule:** it builds the AAB again (step 3/5, `--skip-android` to skip) and writes `release-notes-<versionCode>.md` beside it. The file lists the commits since the last AAB (taken from the newest notes file's `built from … at <sha>` line) and has `<en-US>` / `<bn-BD>` TODO blocks that the deploy agent fills in. It stops before committing if the versionCode isn't above the last AAB's (so the next build needs `+38`). The iPhone step prefers Abraar's iPhone. The `deploy` skill and the rule's flag list are updated to match. Not run end to end yet.
- **Build 1.0.0-beta.4.14.0 (+37):** AAB for a manual Play upload; release notes (EN + BN) in `app/build/app/outputs/bundle/release/release.md`. Adds the Year in Review story and video, and the Log Fuel widget. Release build installed on the iPhone. +36 was already built, so its versionCode can't be reused.
- **Build 1.0.0-beta.4.13.0 (+36):** pubspec bumped and AAB built from `53f1d1c9` (upload key `8542b8ad…`) for a manual Play upload; bilingual Play release notes in `app/build/app/outputs/bundle/release/release note.md`. Carries the year in review redesign and follow-ups. Release build installed and launched on the iPhone. `check.sh` not run for this build; no GitHub release or tag.
- **Log Fuel widget + quicker fuel form** (PR #151, merged into `main`): a home-screen button (Android + iOS) opens the add-fill-up form for the active bike; the form derives litres from taka (price from the last fill) and has a "km ago" backdate for the odometer. `check.sh` green, debug APK builds, Swift typechecks; not yet tried on a phone (the widget has to be added from the picker after install). See `features.md` §7a.
- **Year in review follow-ups:** issues #140–#145, PRs #146–#150 merged; #144 (QR only to Google Play) stays open until the App Store listing exists. See `issues_fixed.md`.
- **Year in review redesign:** GitHub issues #112–#125, PRs #126–#139 merged into `main`; see `issues_fixed.md` ("GitHub #112–#125"). `check.sh` green on the tip before merging. On the iPhone and in build +36.

### 2026-10-31

- **Build 1.0.0-beta.4.12.0 (+35):** AAB built from `main` after `903cb6dd` (upload key `8542b8ad…`, versionCode 35 checked in the built manifest) and uploaded to the Play Console by the owner; `check.sh` green (2,515 tests). The two `posts` indexes (#50) show Enabled. Carries everything since +34: the 2026-10-29 lanes and the sweep's app fixes. Release build installed and launched on the iPhone. No GitHub release or tag yet.
- **Rules and indexes deployed by the owner:** the sweep rules (PR #98), then `firestore:rules` again from `main` at `1044c3ea`, so `903cb6dd` (follower counts) is live too.
- **`security / dependencies` failed on `1044c3ea`:** two new advisories on `glob`/`minimatch`, which reach `functions/` only through an unused `rimraf` in `google-gax`. `functions/osv-scanner.toml` ignores them until 2026-12-31 (issues §124).

### 2026-10-30

- **Security sweep, merged into `main` (PR #98, merge `31bd0b41`):** the plan from the morning scan (`security_sweep_2026-10-30.md`) was filed as GitHub issues #65–#97, all assigned to the-abraar, then fixed by four parallel agents in worktrees (A deps/CI, B rules, C functions, D scripts/app/hosting/docs), one commit per row, merged one group at a time. `scripts/check.sh` passed on the merged branch (rules 416/416, functions 15/15), plus `scripts` tests 101/101 and the functions emulator suite 26/26; CI passed on the PR, and the PR was merged on the owner's instruction. Each rules and functions fix has a test that failed first.
  - Done: 25 rows; the 25 fix issues closed with the PR. CodeQL #46/#24/#28 dismissed (#91), the 15 mockup alerts close with the deleted files. Push protection was already on (#95).
  - Skipped: C6 (#84, legacy-votes scan still needed) and the legacy-likes part of C3.
  - Changed from the plan: B3 route name cap 300 (not 100), B6 caps generous, firebase-admin 13 not 14 in `scripts/`.
  - Owner: deploy rules, Cloudinary preset, API keys, review password, `secret/` (GitHub #92 #93 #94 #96 #97, owner page item "Security sweep 2026-10-30", `needs_attention.md`).
  - Machine note: port 8080 is held by Docker on the Mac, so local rules runs need a copy of `firebase.json` with other emulator ports (`CHECK_FIREBASE_CONFIG`); add it to `.git/info/exclude` so `check.sh` can stamp a pass.
  - Not checked: nothing on a device; Admin SDK writers against the new rules; builds 26 and older.

### 2026-10-29

- **Parallel lanes A–K, merged into `main` (each lane's details in `issues_fixed.md`, leftovers in `issues_open.md`):**
  - A §104.2/104.3: one shared `positions/all` doc per group ride (polled, dual-written with `memberLocations`) and one collection-group query for a feed page's votes. Rules added, not deployed. §104.4 left for the backfill.
  - B §103: ride delete takes its km and count off the bike once (`RideDao.deleteWithTombstone`); shared-post delete errors shown; rider card and pace fixes (#28 #33 #34 #60).
  - C §83.13: `firestoreProvider` / `firebaseAuthProvider` / `currentUidProvider`, injectable recorder collaborators, ratchet on direct `.instance` (#51, partly).
  - D §83.14/§110: bare catches triaged (baseline 31), dead code deleted, locale prefs and bug-report version fixed (#22 #29 #30 #31 #39).
  - E §83.28: recorder flow test, macOS-only goldens, text-scale sweep with the real fonts and three overflow fixes (#49 #50; #24 #48 partly).
  - F CI: actions pinned to SHAs, CI once per PR, coverage artifact, pre-push works in a linked worktree (#53 #54 #55).
  - G bugs: jerk on near-identical fixes, maintenance day counts, receipt photo delete, odometer warning, dark badge contrast, forum reply offline, People-tab overflow (#57 #59 #41 #40 #42 #46 #20).
  - H settings/UX: settings split, OEM guide brands and reopen tile, cockpit flash switch, Garage QR button (#52 #36 #37 #32 #44; #35 #43 partly).
  - I perf: RecordScreen `select`, lazy rider-club list, `StatefulShellRoute` keeps tab state (#45 #47 #61).
  - J: GPX import on bike detail (credits the bike), "Not a motorcycle ride", export rides from "Update required" (#58 #56 #38). New dependency `file_selector`.
  - K: animated ride replay, shareable Year in Review (#62 #63).
  - Not checked on a device: all of it. Owner: deploy `firestore.rules` (§104), `pod install` for `file_selector`.
- **Indriyo training data (no code change):** licences checked for two Bangladesh traffic datasets. DhakaAI is CC0 at its source (Harvard Dataverse, doi:10.7910/DVN/POREXF; the Kaggle mirror's GPL 2 label is not the authors') and can train the shipped detector. RSUD20K is CC BY-NC 4.0, so internal evaluation only. Owner items #58 (DhakaAI: photo provenance, GPU account, device test) and #59 (RSUD20K decision); agent/owner split in `needs_attention.md`, plan in `DOCS/For Devs and Contributors/architecture/indriyo_ideas.md`.

### 2026-10-28

- **Opened to outside contributors (on `main`):** LICENSE → TSAL v1.1 with §1A (fork/modify only to send a PR), new `CLA.md`, `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md` (Contributor Covenant 2.1), `.github/ISSUE_TEMPLATE/` (bug, feature, translation; security → private advisory), PR template, `.github/workflows/cla.yml` (CLA Assistant Lite, pinned SHA). README Contributing/License updated; it used to say branch from `experimental`, which is 87 commits behind `main`. On GitHub: label `translation`, branch `cla-signatures`, starter issues #20–#24 (#25 closed, already fixed by `c4243606`). On 2026-10-29, 37 more contributor issues were opened (#27–#63, all `help wanted`, 13 `good first issue`), drafted from these docs; security, rules, crash/safety, deploy, prod-data and owner-only items were kept off GitHub, and sync clock-skew (last-writer-wins) was held in-house. #27 is fixed (`issues_fixed.md` §120). Discussions on and topics set (via blankframe-tech, same day). Owner: lawyer review, outreach (owner items 53–54).
- **Security scanning in CI (uncommitted):** new `.github/workflows/security.yml` (push, PR, weekly Monday 03:00 UTC): `secrets` runs gitleaks (`.gitleaks.toml` = default rules + the four Firebase client API keys, exact match only), `dependencies` runs osv-scanner on `app/pubspec.lock` and `functions/package-lock.json`. Neither has run yet (local download blocked); `npm audit` on functions: 0. First CI run may go red on an existing pub advisory. Owner: make both jobs required + turn on GitHub secret scanning (owner item 16).
- **Critic oct27 #1–3 verified fixed** (`7822003a`): rules suite 387/387 locally. `.agents/rules/qa-gate.md` rule 4 now requires deny (attacker) tests with every `firestore.rules` change. Enabling secret scanning via `gh api` returned 404 (no admin on this token), so it stays with the owner.
- **Left for the owner (nothing agent-only remains):** owner items #55 (OK to commit and push the security scans), #56 (release, then raise `minBuild`; unblocks the §115 cleanup: comment-delete clause, polyline cap, vote `uid`), #57 (park the RTDB code and indriyo off `main`?), plus #16 (required checks, secret scanning; needs the admin account), #17 (App Check) and #3 (Blaze).

### 2026-10-25

- **Password link /r/@handle (uncommitted, not deployed):** the Settings toggle now asks for a password (8+ chars); every in-app ride auto-shares to `/r/<handle>`; the viewer asks for the password and shows the last ride's end point after the ride. Doc `handleLinks/{sha256("throttleiq-r:uid:password")}`; `livePointers/{uid}` is owner-only now; erasure deletes `handleLinks`. check.sh green apart from the rules step (port 8080), which passed on 8181 (326/326); functions emulator 15/15. Needs rules + hosting deploy and an app build. Marketing brief + poster: `Handoffs for Non Coding Agents/marketing/lost_phone_password_link.DRAFT.md`, `posters/batch_four/`. Follow-ups in issues_open §112.
- **Rider profile showcase (uncommitted, 2026-10-25; release build installed on the iPhone, not yet tapped through):** `/profile/:uid` now shows longest ride, day streak and earned badges, and the rider's shared rides as feed cards (`SharedRideFeedCard`, extracted from the feed) with sort chips and up to 5 pinned rides (`pinnedRideIds`, pin from the card menu on your own profile). Visibility: public, plus followers/mutual by the live follow graph (`riderSharedRidesProvider`). **`firestore.rules` changed** (pin cap 5, bounds on the two new `publicStats` fields): needs a rules deploy; the app works before it (the old rules don't reject the new fields). Tests: `profile_rides_test.dart`, `rider_shared_rides_provider_test.dart`, `badges_test.dart`, rules tests in `firestore_rules.test.js`.
- **Build 1.0.0-beta.4.10.0 (+32), 2026-10-25:** AAB built at `4b0687b6` (signed with the upload key `8542b8ad…`) for a manual Play upload; not uploaded yet. Adds per-ride fuel cost (`ride_fuel.dart`) and the brand/model dropdown fix (§114). Release build installed and launched on the iPhone. No GitHub release or tag yet.
- **Build 1.0.0-beta.4.11.1 (+34), 2026-10-28:** AAB built for a manual Play upload (upload key `8542b8ad…`). Adds the GPS jump speed fix (issues §118): a derived speed beyond 1.2 g from the previous fix is dropped as a position jump (it caused a 133 km/h max). The owner's ride was corrected on the phone. No GitHub release or tag yet.
- **SafeQR sync, 2026-10-28 (issues §117):** medical card moved from SharedPreferences to `users/{uid}/private/medical` so a reinstall keeps it; privacy page and Data Safety draft updated. In the +33 AAB. Owner steps in `needs_attention.md`.
- **Build 1.0.0-beta.4.11.0 (+33), 2026-10-28:** AAB rebuilt after the SafeQR sync commit (upload key `8542b8ad…`) for a manual Play upload; supersedes +32, which was never uploaded. Adds the rider profile showcase, SafeQR sync (§117), the oct27 critique fixes and WCAG contrast. Release build installed on the iPhone. No GitHub release or tag yet.
- **Release beta-v4.9.0 (+31):** rules + hosting deployed; functions wait on Blaze (§112). Installed on the iPhone (launch failed only because the phone was locked). GitHub release tagged at `2c0e2661`. `deploy.sh` no longer builds any Android artifact (no `--skip-android`): Android ships only through Play, uploaded by hand.
- **On `main`, `check.sh` green:** tour steps lay out screenshot left and text right with no scrolling; Highway Radar banner and map pins removed; the Places tab now shares the on-device places cache, with **Settings → Offline places → Clear**; new forum post page (`/forums/new`): write first, then **Share** picks All Riders plus up to 5 groups (`alsoIn`, `collectionGroup('posts')`). Details in `features.md`. Rules and indexes deployed 2026-10-25; owner item 50 is confirming the `posts` indexes are Enabled. Not checked on a device.
- **check.sh with port 8080 taken:** another local app held 8080, so the rules emulator could not start. `CHECK_FIREBASE_CONFIG` pointing at a copy of `firebase.json` with other emulator ports (and absolute rules/index paths) works.

### 2026-10-24

- **Release `beta-v4.8.0` (+30):** `scripts/deploy.sh --skip-ios` from `007c3593`, shipping everything merged since `beta-v4.7.1` (quota outage mode, moderation, places cache, tour v5, ride actions menu, the 2026-10-22 agent-room lanes). The AAB was handed to the owner for a Play Console upload. `config/app.minBuild` stays 29.
- **APKs retired:** every APK/AAB asset deleted from GitHub releases, every release body now opens with the Play install link, the APK card removed from `public/install/index.html`, and `deploy.sh` builds only the AAB and attaches nothing.

### 2026-10-22 (agent rooms run): eight lanes from `DOCS/agent_rooms/`, merged and pushed

- Coordinator branch `integration/agent-rooms-2026-10-22`, one worktree per lane, a fresh reviewer per lane, `check.sh` once after the last merge; `main` fast-forwarded to `a0bf4f4f`. Nothing deployed, nothing on a device.
- Code: `fix/reads-104` merged, keeping main's §104.1 places cache (§104.2 interval, §104.3 vote skip, §104.6 screen-write `ackOrQueued`); §80 step 1 (no legacy likes sweep); `crashEvents.createdAt` floored to the UTC hour; functions: bounded purges with a time budget, retry-safe erasure, report-first moderation (`ba11d594`); `reportSilently` plus a bare-`catch (_)` ratchet at 54 (§83.14); 21 widget tests (§83.28) that found and fixed the Sync issues Retry message.
- Branches: `main` merged into `mayabi` and `indriyo` (no rebase), pushed. WCAG palette on `lane/f-wcag-contrast`, not merged.
- Drafts for the owner (all marked DRAFT): `DOCS/agent_rooms/drafts/` (deploy/test rules, §84 index audit, prize plan, decision cards for the Maps data and Blaze), signed-upload design, `public/.terms.DRAFT.html`, Data Safety CSV and review, forum starter posts, SafeSpot flyer, Play reviewer video script. Maya meeting prep is local only (`../throttle_iq_assets/General/partnerships/`).
- Owner page items 46-50 added (likes steps 2-3, privacy.html gaps, Verified vs SafeSpot, Maya pricing in public, CodeQL check). Room to-dos carry dated status lines.

### 2026-10-22 (tour): feature tour shows the real screens

- Each step shows a capture of its real screen (`app/assets/images/tour_*.jpg`, 456 KB, from the dark UI screenshots) with the numbered callouts pinned on it. The schematic spotlight and the miniature nav bar are gone.
- One accent (`tourAccent`: primary, body ink where primary fails 3:1) instead of five per-step colours.
- Order walks the app once: Record, cockpit, Rides, Garage, Profile, Auto tracking, Maintenance, Places, Social. A manifest test fails if a tab comes up twice. `kOnboardingManifestVersion` 5.
- Limits: the captures are dark mode only, so light-mode riders see dark screens; with ride tracking off or forums-only the captures still show the full app's nav and tabs. Recapture a step when its screen's layout changes and re-check its `SlidePointer.at` pins.

### 2026-10-22 (engineering tasks): Gradle wrapper 8.14 & GPX export UTC fix

- **§110.3 fixed:** Upgraded Gradle wrapper to 8.14 (`gradle-8.14-all.zip`) in `app/android/gradle/wrapper/gradle-wrapper.properties`. Verified with `./gradlew --version` and `./gradlew tasks --dry-run`.
- **§109.3 fixed:** GPX and JSON exports write UTC ISO-8601 strings (`.toUtc().toIso8601String()`) for ride start/end time in `ride_summary_screen.dart` and normalized in `ExportService.generateGPX`, eliminating Strava timezone skew. Added unit tests in `export_service_test.dart` (4 passing).

### 2026-10-22 (later): production deploy checked; places cache; Data Safety drafts

- **Deploy:** the owner ran `firebase deploy --only firestore:rules,firestore:indexes,hosting` (no index-deletion prompt). Still open from `SECURITY.md` step 3: the email migration, then `privacy.html` §5 and Hosting again. Cloud Functions still wait on Blaze.
- **§104.1 fixed:** `RidePlacesCache` keeps live-ride places on the phone and pulls only `updatedAt > lastPull`; whole geohash cells are re-read every 3 days. Radius 25 → 10 km, still every 5 km. New rule: places `updatedAt` must equal `request.time`. Details and limits in `issues_fixed.md` §104.1.
- **§110.5 fixed:** the Data Safety CSV and notes cover impact records and the crash research copy. The owner fills the Play form (needs_attention).

### 2026-10-22: DOCS clean-up; branches retired and synced; no app change

- **Layout:** `DOCS/` has five folders (map: `DOCS/README.md`). The handoff folder holds five living files: this one, `features.md`, `issues_open.md`, `issues_fixed.md`, `needs_attention.md`.
- **Retired** (all items checked: done, obsolete, tracked, or moved): `BIGGG_JOBB.md`, `DEBT_FIX_PLAN.md`, `uiux_critique.md`, `websockets_todo.md`, `plan_ride_minimize_menu.md`, `todo_now_antigravity.md` (leftovers §107); `grillings/` and `issues_solved.md` (§108); `CrtiQue_Oct14.md`, `CrtiQue_Oct15.md` (§109); stale HANDOFF to-dos (§110). Old text: `git show 3ebbd21d:"DOCS/Handoff for agents and Todos/<file>"`. Code comments keep their `grill §N` and `CrtiQue_Oct14 B7` labels.
- **Pruned:** `issues_open.md` holds only open work (fixed and obsolete sections moved to `issues_fixed.md` with their numbers; next free §111). `features.md` and this file were rewritten to the current state. `needs_attention.md` lists only open owner items, numbered as on the owner page.
- **Marketing:** the 13 lead notes, the critique, Hooked analysis and name list are merged into `marketing/marketing.md` and `marketing/marketing_kit.md`; the deck outline is `marketing/pitch_deck.md`. The Facebook cover now says Live Share, not Crash Detection.
- **Posters:** `posters/batch_two/` holds 49 posters from `batch_one/` that used old skins, redone in Carbon Mono or Calming light (mapping in `posters/generator_helper_files/README.md`). The 12 already on brand are only in `batch_one/`.
- **Branches:** `feat/quota-outage` merged (`c751968e`); it, `feat/crash-shadow-mode` and `data/apify-dhaka-places` deleted; `experimental` = `main`. `indriyo` and `mayabi` got the same `DOCS/` (a docs-only commit each; code not merged).

### 2026-10-21

- **Scripts layout (`03a209b5`, committed 2026-10-22):** the one-off admin scripts are in `scripts/oneoff/`. Run them as `node oneoff/<name>.js` from `scripts/`; the `npm run` names are unchanged. `check.sh`, `deploy.sh`, `crash_stats.js`, `export_impact_events.js` and `ste_sentence_length.js` stay in `scripts/` (`publish_release.sh` was deleted 2026-10-27, critic #20).
- **Quota outage mode (§104.6), merged 2026-10-22, not released, not on a device:**
  - When the Spark daily quota runs out, sync and the outbox pause, riders see `OverQuotaBar`, and sync resumes after the reset.
  - The owner email alert is live: re-apply steps in `scripts/README.md` "Firestore daily quota".
  - Rehearsal on a throwaway project: `DOCS/For Devs and Contributors/load_test/quota-rehearsal-2026-10-21.md`. `count()` and transactions fail once reads run out, which triggers the pause; gets and listeners keep working; nothing is lost.
  - E2E 4/4 on an iPhone 17 simulator with `4b914c10`.
  - Left: the release (owner item 26) and the Bangla review of `overQuotaBar` and `errTooManyRequests` (owner item 28).
- **Moderation, deletion and App Check (details: `judge.md`, 2026-10-21 updates), pushed, nothing deployed:**
  - Written policy and `community.html`.
  - Reports store the document path and a rules-checked snapshot, with 90-day retention.
  - A deleted rider's side of each chat is anonymised.
  - The App Check sideload gate.
  - The `RideRecordingNotifier.dispose()` fix (§106).
  - A dry-run revert script for the Google Maps import.
  - The local `test` branch merged (its dark-mode map filter kept) and deleted.
  - `DOCS/General/screenshots_ui` untracked (558 MB, backed up outside git).
- **Facebook bike-group research:** 375 posts from three public groups for $2.65 (the Apify limit is now $10 a month). Write-up: `DOCS/old/apify/2026-10-21_fb_bike_groups.md`; lessons in `DOCS/old/apify/README.md` (raw data gitignored).
  - Top topic: the BRTA front number-plate rule, deadline 2026-11-15 (owner item 35).
  - The Apify token is in `~/.secrets/throttleiq/apify_token`; rotate it (owner item 9).

### 2026-10-19: Google Maps gap-fill in production; Google ratings dropped (§105)

- **Data:** `places` went from 521 to 1,238: 717 new Dhaka fuel, garage and parts places (`createdBy: 'system:gmaps-seed-dhaka'`, keyed by `googlePlaceId`), 80 enriched, and all 69 Google ratings set to 0 (no undo).
  - The importer wrote `verified: true` on the 717.
  - `judge.md` 2026-10-19 explains the Google terms risk. Owner item 1 decides; the export is at `~/.secrets/throttleiq/gmaps-dhaka-2026-10-19.json`.
- **App:** place detail hides the Google column when a place has none. `scripts/oneoff/import_google_places.js` replaced the hand-written ratings script.
- **Read cost:** §104.1 now reads 2.4× as many places per fetch.

### 2026-10-16 and 2026-10-17

- **Release `beta-v4.7.1` (+29):** the live-share write gate, the full-screen map controls fix, the rules warning fix and the visibility backfill script.
- **Ride actions menu, minimize, ride-in-progress strip (`cc84defc`):** `features.md` "⋮ ride actions menu". Not released.
- **§99.4:** the queued live-share teardown also removes `/live_shares/{token}`.

### 2026-10-15

- **Releases `beta-v4.6.0` (+27) and `beta-v4.7.0` (+28):** `scripts/deploy.sh --skip-ios`, then `flutter run --release` to the iPhone separately. Neither was uploaded to Play.
- **Every fix branch merged (`1349db5`):** all `fix/oct14-tiq-*`, `fix/oct15-throttleiq`, `oct14-int` and `merge/oct15-origin-main`, plus `feat/crash-shadow-mode`. Three sessions shared one tree that day, which is where the "one session commits" rule comes from.
- **Live-share writes (`ce82025`):** `shouldWriteLiveSession` (`live_session_coordinator.dart`) writes `liveSessions/{token}` only on a new token, a status change, 100 m of movement or 15 s since the last write. A stopped rider writes every 20 s, inside the viewer's 30 s "updates delayed" warning. The Spark ceiling rose from about 55 to at most 111 live-share hours a day. The real fix is owner item 3.
- **Spark load test:** `scripts/loadtest/quota_sim.js` (`npm run loadtest:quota`). Reads run out at about 18 daily riders. Report: `DOCS/For Devs and Contributors/load_test/load-test-2026-10-15.md`; issues §104.
- **Agent round:**
  - PRD style check closed (PRD §13).
  - The `publicStatsValid` compile warning is gone; `scripts/test/rules/rules_compile.test.js` fails on any compiler issue.
  - `scripts/oneoff/backfill_users_visibility.js` is written but not run (owner item 2).
- **Merge of `origin/main` into the fix round:**
  - Schema v29: both sides had a v28 (`schema_v29_merge_test.dart`).
  - `crashAlertsEnabled` gates the crash notification and overlay.
  - With Ride tracking off, nothing reads location.
  - `BikeDao.delete` removes the bike's impact rows.
  - `privacy.html` describes impact records and the opt-in research copy.
- **Shadow-mode crash detection:**
  - Built: a tiered `ImpactDetector`, 50 Hz sensors, `impact_events` with 12 s sensor windows, the phone-placement pill, the "Did you fall?" card, "Report a crash", private `impactEvents` sync and opt-in `crashEvents`.
  - No alert goes out. Open items: §78.1.
  - The 2026-10-14 crash report is in `DOCS/General/CRASH TESTING/`, with a public write-up at blankframe.tech/throttleiq/crash/1.
- **Re-critique fixes (CrtiQue_Oct15 N1-N5):**
  - Android version codes follow the pubspec build number.
  - Email lookups need `email_verified`.
  - The install page says there is no iPhone build and makes no tracking claims.
  - `AutoTrackingService.start()` asks for no permissions unless `enable()` passes `askForMissingPermissions`.
- **Modules:** Settings → Your ThrottleIQ (Community: Everything / Forums only / Off; Places & routes; Ride tracking). The feature tour follows the modules. Details: `features.md`.
- **Ride recording B4, B5, B12:**
  - A ride start asks only for while-in-use location. The background-location disclosure moved to the auto-tracking switch.
  - On Android the ride runs in the `flutter_foreground_task` service. After 20 s without a UI heartbeat the service saves the fixes. A dead service posts "Recording stopped, tap to resume".
  - A one-time OEM battery guide (Xiaomi/Redmi/POCO, OPPO, realme, vivo/iQOO).
  - `RideDao.setStatus`; `GpsDropLog` goes into bug reports; the IMU g bar stays hidden until the axis is calibrated.

### 2026-10-14

- **Two themes:** Calming (light, default) and Carbon Mono (dark); Settings › Appearance is System / Dark / Light. Removed: the 7 colour families, the Boxy vibe, the colour picker, the 28-combination UI tour and its PDF generator, and slide-to-start. A rider's saved brightness picks the nearest theme.
- **Sync, schema v28:**
  - `updated_at` (UTC) and touch triggers on rides, bikes and maintenance logs; ride times rewritten to UTC.
  - Last-writer-wins through read-then-write transactions.
  - Not covered: deletions, a wrong phone clock, and bike totals (whole-row LWW).
  - Details: `arch.md` §5 "Multi-device conflicts".
- **Shell and claims:**
  - The `config/app.minBuild` forced-update gate (`app_update_gate.dart`, fails open).
  - The delete dialog and `privacy.html` §9 send deletion requests to hello@blankframe.tech (handled by hand within 30 days).
  - Crash and SOS claims removed from the listing and pitch.
  - `PrivacyInfo.xcprivacy` in Runner; split-per-ABI APKs.
- **Cut:** challenges, top-speed badges, the badge-rarity UI, the RTDB group-ride client (`4cb96a8f`), `storage.rules` and the old poster scripts.
  - The retired speed badge ids stay in `firestore.rules` and `badge-catalog.ts`, because old builds still award them.
  - `seed_police_checkposts.js` and `_v2.js` stay: v1-v3 seed different batches.
- **Rules B1-B3, B9:**
  - Email moved to `users/{uid}/private/account`; find-by-email goes through `emailLookup/{sha256}`.
  - `/users` lists need `limit <= 20`; block checks on chats, notifications and follows.
  - `onUserAccountDeleted` also removes chats and the email lookup; `purgeOldGpsTracks` keeps 12 months.
  - RTDB rules deny everything; `config/{doc}` is world-readable.
  - `scripts/oneoff/migrate_emails_private.js` has not been run (owner item 2).

### 2026-10-13

- Five Dependabot PRs merged as one tested set. Not checked on a device: the home-screen widgets on `home_widget` 0.10.
- `indriyo` merged `main` (it was 272 commits behind) and its HUD was adapted to `context.palette`.

## Ideas not built

From competitor research and founder sessions; none is scheduled. Monetisation and launch phases: `issues_open.md` §92.
- Weekly riding report or digest (§92.B8), and a shareable "Year in Review" card.
- Ride replay: animated playback with speed and lean overlays on the summary map.
- Curvy-route planner with voice navigation (needs a routing engine, §92.A6), and a scoped-down multi-stop trip planner built from the rider's own past routes.
- "Arrived safely" alerts for live-share viewers (a geofence on the live session).
- Rider-dropped hazard pins (pothole, gravel, flood) that expire after 24-48 h. Today the ride menu can only drop a temporary police checkpoint.
- Crash escalation ladder (notify contacts, then SMS with location if nobody acknowledges). Needs Blaze, an SMS provider and calibrated detection.
- Clubs with events and RSVP; smoothness-based leaderboards (not speed).
- Auto-pause in traffic. Jam time is already reported, but the ride keeps recording.
- iOS start/stop widget: needs App Intents (iOS 17+); today's iOS widgets only deep-link.
- ThrottleIQ Partner: one place for a spouse or parent to follow several riders. A second product with its own consent model; not before real users.
- Seasonal or limited badges, a shareable badge card, club badges. The badge completion reward ("all badges = engine oil") is an open owner call (owner item 23).
- Places: offline cache, closed-place reports, live confirmations, route search. A home-screen widget update was requested 2026-10-15 but never specified.
- Resale PDF with ride history and score (the service-record half exists).

### Reference: the paid background-location plugin

Auto-tracking replaced `flutter_background_geolocation` (paid) with `flutter_activity_recognition` + `flutter_foreground_task` (free) on 2026-08-28 (`issues_fixed.md` §50). The old code is in `DOCS/old/background_geolocation/`. Revisit only if beta riders lose detected rides to the gaps below.

| | Paid plugin | Free stand-in (current) |
|---|---|---|
| Cost | One-time per app id, quote from transistorsoft | $0 |
| Android, swiped from recents | Survives | Survives (foreground service) |
| Android OEM battery killers | Vendor-tuned per OEM | Battery-optimisation prompt and the OEM guide only |
| iOS, user force-quit | Stops (platform limit) | Stops |
| iOS, killed by the OS for memory | Relaunched by significant-location-change | Gone until the next manual open |
| Active hours | Native start/stop | Checked at trip start only; a trip running at the window's end finishes |
| Maintenance | One vendor dependency | Two free dependencies (`flutter_activity_recognition` was last published about 24 months before 2026-08-28) |

- **2026-11-09 iPhone and Play build:** an iPhone run without `--dart-define=APP_CHECK_DEBUG=true` loses all Firestore reads (`issues_open.md` §130); the deploy skill's step 3 still omits the flag. Play already had versionCode 38, so `app/pubspec.yaml` was bumped to `+39` locally (uncommitted) and the AAB rebuilt.
