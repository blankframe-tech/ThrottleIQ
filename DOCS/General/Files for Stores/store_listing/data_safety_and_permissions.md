# Play Console — Data Safety form & background location declaration

Based on the actual permissions in `app/android/app/src/main/AndroidManifest.xml` and the data flows in the codebase (Firebase + Cloudinary). Fill these into Play Console → App content.

## Paste-ready answers (checked against code 2026-12-23)

**Do this before the next release:** Play Console → App content → Data safety →
**Import from CSV** → `throttleiq_data_safety.DRAFT.csv` (it has Health info ticked) → review
the preview → Save → submit with the next release. Deploy the privacy page
(`bash scripts/deploy_hosting.sh`, and push landing-page) before submitting.

Overall: collects data **Yes**; encrypted in transit **Yes**; users can request deletion
**Yes**; deletion URL `https://www.blankframe.tech/throttle-iq/accdel.html`.

| Data type | Collected | Shared | Optional | Purposes |
|---|---|---|---|---|
| Name | Yes | Yes | No | App functionality, Account management |
| Email address | Yes | No | No | App functionality, Account management, Fraud prevention |
| User IDs | Yes | Yes | No | App functionality, Account management, Fraud prevention |
| Precise location | Yes | Yes | Yes | App functionality |
| Approximate location | Yes | No | Yes | Analytics |
| Health info (SafeQR medical card, "Did you fall?" answer) | Yes | No | Yes | App functionality, Analytics |
| Other in-app messages | Yes | No | Yes | App functionality, Fraud prevention |
| Photos | Yes | Yes | Yes | App functionality |
| Voice or sound recordings | Yes | Yes | Yes | App functionality |
| Contacts (emergency contacts, follows) | Yes | No | Yes | App functionality |
| App interactions | Yes | No | Yes | Analytics |
| Other user-generated content | Yes | Yes | Yes | App functionality, Fraud prevention |
| Other actions (impact records) | Yes | No | No | App functionality, Analytics |
| Crash logs | Yes | No | No | Analytics |
| Device or other IDs | Yes | No | No | App functionality, Analytics |

Still your call (see `data_safety_review.DRAFT.md` §3): whether fuel and service costs count as
Financial info (left unticked), and checking Google's Firebase data-disclosure page.

## Privacy policy URL (App content → Privacy policy)

```
https://www.blankframe.tech/throttle-iq/privacy/
```

Source: `public/privacy.html`, deployed from a pushed `main` with `bash scripts/deploy_hosting.sh`. Must be live and anonymously reachable **before** submitting — a background-location app is rejected without it. The answers below must stay consistent with what that page says; if you change one, change the other.

## Permissions actually declared in the manifest
- `ACCESS_FINE_LOCATION`, `ACCESS_COARSE_LOCATION`, `ACCESS_BACKGROUND_LOCATION`
- `FOREGROUND_SERVICE`, `FOREGROUND_SERVICE_LOCATION`
- `POST_NOTIFICATIONS`, `VIBRATE`, `RECEIVE_BOOT_COMPLETED`
- `INTERNET`, `ACCESS_NETWORK_STATE`
- `REQUEST_IGNORE_BATTERY_OPTIMIZATIONS`
- `ACTIVITY_RECOGNITION` (both the Android and the GMS variant): auto ride detection
- `RECORD_AUDIO`: group-ride push-to-talk voice clips (`record` package). **Must be declared on the form. See "Audio" below.**
- `USE_FULL_SCREEN_INTENT`: the crash-countdown alert over the lock screen (`NotificationService.showCrashAlert`). Crash detection is off in every build and `showCrashAlert` now returns early while it is, so nothing uses this today, and `requestPermissions()` no longer asks riders for it while crash alerts are off; consider dropping the permission until the detector ships. Since Android 14, Play only auto-grants this to calling/alarm apps, so expect a Play Console declaration for it (issues_open.md §69.O8)
- `AD_ID` is explicitly **removed** (`tools:node="remove"` in the manifest), so answer "No" to advertising ID
- `CAMERA`: scanning a follow QR code, and taking a photo the rider chooses to attach. `WRITE_EXTERNAL_STORAGE` (max SDK 29): saving the QR image.
- No `READ_CONTACTS` or `SMS` permission. Photos come from `image_picker` (system photo picker) and emergency contacts are typed in manually, not read from the phone's contact list.

## Data Safety form — suggested answers

### Does your app collect or share any of the required user data types?
**Yes**

### Location
| Type | Collected? | Shared? | Purpose |
|---|---|---|---|
| Precise location | Yes | Yes* | App functionality (ride recording, live share, nearby places) |

\* Mark "Shared" — a live-share link (and the optional `/r/` password link, which also keeps the last ride's end point between rides) exposes real-time location to whoever holds the link, and a shared/public ride can expose the route to other users. If you're not comfortable calling that "shared" in the Play sense, an alternative is to restrict this answer to "collected, not shared" only if you remove/disable the live-share and public-feed features before launch — but as shipped today, mark it shared.

### Personal info
| Type | Collected? | Shared? | Purpose |
|---|---|---|---|
| Name | Yes | Yes (if you use social/profile features) | Account management, social features |
| Email address | Yes | No | Account management |

### Photos or videos
| Type | Collected? | Shared? | Purpose |
|---|---|---|---|
| Photos | Yes | Yes (if attached to a shared ride/review) | App functionality |

### Audio
| Type | Collected? | Shared? | Purpose |
|---|---|---|---|
| Voice or sound recordings | Yes | Yes (with the other members of that group ride) | App functionality (group-ride push-to-talk) |

Source: `GroupRideRepository.sendVoiceNote` uploads the clip (max 60 s,
min 0.8 s, enforced in `firestore.rules`) to Cloudinary and stores its URL
in `groupRides/{id}/voiceNotes`, readable by the ride's creator, members and
invitees. The Cloudinary URL itself is public to anyone who has it. Until
2026-09-19, `public/privacy.html` said "no microphone" (issues_open.md §69.O1),
which contradicted this. It's corrected now; deploy hosting before
submitting the form.

### App activity
| Type | Collected? | Shared? | Purpose |
|---|---|---|---|
| Other user-generated content (forum posts, replies, comments, ride captions, place reviews) | Yes | Yes | App functionality (community features) |

### Messages
| Type | Collected? | Shared? | Purpose |
|---|---|---|---|
| Other in-app messages | Yes | No | App functionality (one-to-one direct messages between riders) |

On account deletion (owner decision 2026-10-21) the rider's message texts are
deleted and their side of each chat is anonymised ("Deleted rider"); the other
rider keeps their own messages. This still counts as deleting the user's data.

Reported content (2026-10-21): a report on a message or forum post keeps a
copy (text, post title and image links, author uid, time) for moderation,
readable only by the admin, deleted 90 days after review. A pending report
keeps it even if the author deletes their account; the uid is removed once
the report is closed. This is retention for a safety purpose ("fraud
prevention, security, and compliance" on the Play form) and is stated in
`public/privacy.html` §8; the data type stays "Other in-app messages" /
"Other user-generated content", collected, not shared.

Source: `app/lib/features/chat/` — real, live one-to-one chat, message text
stored in Firestore (`firestore.rules`' `/chats/{chatId}/messages`, readable
only by the two participants). Mark "Shared: No" — unlike forum posts,
these are never publicly readable. Added 2026-09-05 alongside the matching
`public/privacy.html` update (that page had the same gap — see
`DOCS/Handoff for agents and Todos/issues_fixed.md` §59); this is the second of the two places that
page's own consistency rule (above) requires updating together.

### App activity → App interactions (added 2026-09-21, issues §83.27)
| Type | Collected? | Shared? | Optional? | Purpose |
|---|---|---|---|---|
| App interactions | **Yes, on by default** | No | **Yes — opt-out:** the rider can switch it off (Settings → Privacy & Safety) | Analytics |

Source: `app/lib/core/analytics/analytics_service.dart` (Firebase Analytics). Screen
views (route *patterns*, never resolved ids) and a **closed list** of funnel events
(`sign_up`, `login`, `ride_started`, `ride_ended`, `ride_shared`, `bike_added`,
`route_saved`, `year_in_review_shared`, `ride_image_shared`) with at most one coarse parameter
(`method`/`source`/`slide`, the last being which story page was shared, e.g. `distance`). No user id, name,
email, location or ride figures are ever sent, and there is no code path that could
send them. Off in debug builds. Advertising ID is not collected (`AD_ID` permission is
removed; `google_analytics_adid_collection_enabled` and the ad-personalisation /
ad-storage / ad-user-data defaults are set to `false` in the manifest and Info.plist).
**This replaces the previous instruction to NOT declare App interactions** — that was
true until `firebase_analytics` was added. `public/privacy.html` was changed in the same
pass (its "No behavioural analytics" bullet no longer exists); keep the two consistent.

**On by default (2026-10-14):** `AnalyticsService.init` reads `analytics_enabled` with a
default of `true`, so collection starts on first launch and stops only if the rider
turns it off. Play counts an opt-out as "Users can choose whether this data is
collected", so App interactions is declared collected, not ephemeral, optional, for
Analytics. `throttleiq_data_safety.csv` now says exactly that (it had App interactions
unticked), and adds Analytics as a purpose of Device or other IDs (Firebase Analytics
keys events to the app-instance id).

**Founder action:** the Play Console Data Safety form has to be updated to match this
table before the next release that ships this code. Import the CSV or set it by hand.

### Crash detection records (added 2026-10-22, issues §110.5)
| Type | Collected? | Shared? | Optional? | Purpose |
|---|---|---|---|---|
| App activity → Other actions (impact records: the "Did you fall?" answer, surface and severity, motion-sensor figures and a 12 s sensor clip, phone placement, app on screen, charging) | Yes | No | No | App functionality, Analytics |
| Location → Approximate location (the research copy's ~1.2 × 0.6 km map cell) | Yes | No | **Yes — opt-in** (Settings → Privacy & Safety → Help improve crash detection) | Analytics |

Source: shadow-mode crash detection (2026-10-15). Every impact record is backed up to the
rider's private `impactEvents` (only that account reads it; its precise position is already
covered by Precise location → App functionality). With the opt-in on, an answered record is
also copied to the `crashEvents` research set: no exact position, no sensor clip, no typed
text, but the account ID, so it is de-identified, not anonymous. That copy is the Analytics
purpose. Matches `public/privacy.html` §7.

**Founder check:** Play has no "sensor data" type, so Other actions is the closest fit. Two
calls for you (or the lawyer, needs_attention): whether the fall answer and severity count as
Health info, and whether to tick Personal info → User IDs (the account ID rides on every
cloud record, not just this one; the CSV leaves it unticked).

**Research-sharing facts, checked against code (2026-11-06, issues §78.1 store forms).**
Use these for the Play form, the App Store label and the review notes; all match `public/privacy.html` §7 and §8.
- **What:** per-rider copy `users/{uid}/impactEvents` (time, exact lat/lng, speed before/after, peak force, free fall, rotation, 12 s sensor clip, app on screen, charging, phone placement, the rider's answer). Research copy `crashEvents` (answer, surface, severity, measured figures, speed before, placement, engine size and bike class, platform, hour-floored UTC time, local hour and weekday, ~1.2 × 0.6 km geohash cell, `ownerUid`, rules and consent version). No name, exact position, sensor clip or typed text. (`impact_event_payload.dart`, `cloud_repository.dart` `uploadImpactEvents`)
- **When:** the private copy is saved during any recording ride and synced with the ride (not opt-in; the live alarm stays off). The research copy is written only after the rider answered "Did you fall?" or reported a miss AND turned on Settings → Privacy & Safety → Help improve crash detection (off by default; a read failure counts as off). Answers given before opting in are included.
- **Not shared:** no third party reads either copy. `crashEvents` has `allow read: if false` for clients; owner-only rules on `impactEvents`. Declare Shared = No.
- **Withdraw:** turning the setting off re-queues the rider's rows and the next sync deletes their `crashEvents` copies.
- **Account deletion:** `functions/src/account-erasure.ts` deletes `crashEvents` where `ownerUid` = uid and recursively deletes the user's subcollections (including `impactEvents`).
- **Retention:** no automatic expiry. Private copies and research copies stay until the rider deletes the account or (research only) turns the setting off (privacy §8). No retention job exists for sensor windows (issues §78.1).
- **Owner to confirm:** (1) whether the fall answer and severity count as Play "Health info" / Apple "Health & Fitness" (also noted above). (2) Privacy §7 says the research copy has "date and time"; code floors `createdAt` to the UTC hour and adds local hour and weekday. Wording is safe (less precise than stated), but confirm you want it left. (3) The research copy is not "anonymous": whether the lawyer wants Data Safety to tick Personal info → User IDs. (4) Deleting a single ride removes the local impact records only; the cloud `impactEvents` copy goes with the account (privacy §7). Confirm that is the behaviour you want to state, since Play asks whether users can request deletion of that data (answer today: via account deletion).
- **CSV:** `throttleiq_data_safety.csv` already carries this (Other actions: collected, not shared, required, App functionality + Analytics; Approximate location: collected, not shared, optional, Analytics). No change needed; the CSV cannot hold the notes above. Re-import it after (1) or (3) change.

### Apple App Store privacy label (draft; no iOS draft existed in this folder before)
Apple counts data linked to the account ID as "Data Linked to You"; nothing here is used for tracking. Status of the iOS release is not covered here; **owner to confirm** the whole table before the first iOS submission.
| Apple data type | Linked to you | Tracking | Purpose | Note |
|---|---|---|---|---|
| Sensitive Info / Other Data Types: impact record (fall answer, motion-sensor figures, 12 s sensor clip, placement) | Yes | No | App Functionality | Private copy, always synced with the ride. Owner to confirm: Apple has no sensor type; Other Data Types is the closest. |
| Location → Precise Location (impact position in the private copy) | Yes | No | App Functionality | Already declared for ride trails. |
| Location → Coarse Location (research copy's ~1.2 × 0.6 km cell) | Yes (carries account ID) | No | Analytics | Opt-in only (Help improve crash detection). |
| Other Data Types: research record (answer, surface, severity, figures, bike class, platform, hour) | Yes (carries account ID) | No | Analytics | Opt-in only. |

**Firebase App Check** (issues §83.19) is not user data: it sends a Play Integrity /
App Attest attestation. It is disclosed in `public/privacy.html`; nothing to declare on
the form beyond what is already there.

### App info and performance (Diagnostics)
| Type | Collected? | Shared? | Purpose |
|---|---|---|---|
| Crash logs | Yes | No | Analytics (Firebase Crashlytics — app stability/crash monitoring) |

Source: `app/lib/main.dart` wires `FlutterError.onError`, `PlatformDispatcher.instance.onError`, and a `runZonedGuarded` handler to `FirebaseCrashlytics.instance`, gated off in debug builds (`setCrashlyticsCollectionEnabled(!kDebugMode)`) so only real installs report. Update `public/privacy.html` to mention crash diagnostics if it doesn't already, so this stays consistent with the form.

### Device or other IDs
| Type | Collected? | Shared? | Purpose |
|---|---|---|---|
| Device or other IDs | Yes | No | App functionality and Analytics (Firebase installation ID and the Analytics app-instance ID, created by the Firebase SDKs) |

Note: `firebase_messaging` was declared in `pubspec.yaml` but nothing in `app/lib/` ever called it — removed 2026-09-19 (issues_fixed.md §69.O7) rather than left as dead weight. No FCM registration token is requested or stored today. Do not describe push tokens as collected unless the dependency is added back and actually wired up.

### Is all user data encrypted in transit?
**Yes** (Firebase/Cloudinary use HTTPS/TLS)

### Do you provide a way for users to request data deletion?
**Yes: in-app, plus a web/email route.** From the build that includes the 2026-12-22 audit fixes,
Settings → **Delete Account** removes the sign-in, the phone's data and most cloud data
(`account_cloud_erasure.dart`: rides and tracks, shared rides, bikes, maintenance and fuel logs,
saved routes, emergency contacts, medical card, follows, notifications, live links). Forum posts,
comments, reviews, places, messages, group rides, uploaded photos, crash research records and
profile/username records are deleted **by hand within 30 days** of an email to
hello@blankframe.tech (`DOCS/For Devs and Contributors/guides/account_deletion_runbook.md`).
The in-app dialog and §9 of the privacy policy say this. Do not describe the whole deletion as
automatic on the form.

### Security practices
- Data is encrypted in transit: Yes
- Users can request data deletion: Yes
- Independent security review: No (unless you've had one)

---

## Background location — required extra steps

`ACCESS_BACKGROUND_LOCATION` is a **restricted permission**. Only one feature asks for it: **automatic ride detection** (Settings → "Detect rides automatically", off by default). A ride the rider starts by hand does not: it runs under a foreground service of type `location`, with a visible notification, and while-in-use location only. This split is the core of the declaration; Play rejects background-location requests that a foreground service already covers.

Google requires, in addition to the Data Safety form:

1. **Prominent in-app disclosure** shown *before* the request. It exists: turning on "Detect rides automatically" shows the "Background location" dialog (`ensureBackgroundLocationDisclosure` in `app/lib/features/ride/presentation/widgets/recording_gate.dart`, copy `backgroundLocationRationale`). It names the data (location), the purpose (detect and record rides), says it happens "even when the app is closed or not in use", and comes before the system's "Allow all the time" prompt. "Not now" makes no request. Once accepted it is not shown again. Starting a ride by hand never shows it and never asks for "Allow all the time".
2. **Permissions Declaration form** in Play Console (appears under App content once a background-location-using APK/AAB is detected): explain, in your own words, why the app needs background location. Suggested answer:

> "ThrottleIQ has an optional, off-by-default feature, 'Detect rides automatically', that notices when the rider starts riding and records the ride without them opening the app or tapping Start, so service reminders based on distance ridden stay accurate. It uses the platform activity-recognition signal and turns GPS on only once vehicle motion is seen, which happens while the app is closed. That needs background location. Rides the rider starts by hand use a foreground service with while-in-use location and do not request background location."

3. A **short video** is usually requested. Record: Settings → turn on "Detect rides automatically" → the disclosure dialog → Continue → the system prompt → "Allow all the time" → the "Watching for rides" notification → close the app → ride → the detected ride appearing afterwards. Separately, show that a manual ride start asks only for "While using the app".

---

## Content rating questionnaire — heads up

The app includes user-generated content (forums, ride sharing, reviews) and location sharing between users, which typically pushes content ratings up from "Everyone." Answer the IDARC questionnaire honestly based on the actual social/UGC features; don't rely on this doc for exact answers since it changes by region — just know to expect a rating above the lowest tier because of UGC + location-sharing, not because of anything alarming in the app itself.
