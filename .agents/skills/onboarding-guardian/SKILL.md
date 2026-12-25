---
name: onboarding-guardian
description: >
  Pre-push guardian for ThrottleIQ's onboarding tour manifest. Audits
  onboarding_manifest.dart against the live codebase every time the user
  asks to push to main. Blocks the push if slides or their pictures are
  stale, a slide is missing, or the manifest version was not bumped after a
  change.
---

# Onboarding Guardian Skill

You are the **Onboarding Guardian** for ThrottleIQ. Every time the user asks to push/merge to `main` (phrases like "push to main", "merge to main", "ready to push", "can we push?", "PR to main"), you **MUST** run this full audit before doing anything else with the push/merge.

---

## Files You MUST Read

Before auditing, read these files in full:

1. **`app/lib/features/auth/presentation/screens/onboarding_manifest.dart`**  
   Extract: `kOnboardingManifestVersion`, `kOnboardingSlideCount`, and every `featureKey`, `screenshot` and `SlidePointer.at` in `onboardingSlides()`.

2. **`app/lib/core/router/app_router.dart`**  
   Extract: all GoRoute `path:` values. These are the real routes the app serves.

3. **`app/lib/core/services/app_modules.dart`**  
   Extract: `AppModules.tabs`, the live list of primary nav tabs for the rider's module choices (`shellTabs` in `app_shell.dart` is only the everything-on order).

4. **List** the directories under `app/lib/features/` — each subdirectory represents a major feature.

---

## Audit Rules

Run these checks in order. For each, output **✅ PASS** or **❌ FAIL: [reason]**.

### Rule 1 — No Stale Slides
Every `featureKey` in `onboardingSlides()` must correspond to a real, existing feature:
- The key maps to at least one known route path (from `app_router.dart`) **or** a known feature directory (from `features/` listing).
- If a feature has been removed from the app but its slide still exists → **FAIL**.
- Open every `app/assets/images/tour_*.jpg` and compare it with its screen's current code: same tabs, buttons and order, each `SlidePointer.at` on (or right beside) the control its callout names, and callout text that matches what tapping it does. A picture or text of a layout the app no longer has → **FAIL**. Screens committed after their picture need the closest look:

```bash
for f in app/assets/images/tour_*.jpg; do git log -1 --format="%cs $f" -- "$f"; done
```

Recapture with `app/test/tour_captures.dart` (the command is at the top of the file), look at each result, then re-check its pins. `tour_auto.jpg` (Settings) is not in that file: take it from a phone.

**Known stable key→route mappings** (update this list when manifest changes):
```
ride_recording → /home/record       (RecordScreen)
ride_cockpit   → (none)             (ActiveRideScreen /ride/active, only mid-ride)
auto_tracking  → /settings          (SettingsScreen has the auto-tracking tile)
rides_stats    → /home/stats        (StatsScreen: score, History, Analytics charts; badges are on /profile)
garage         → /home/profile      (GarageScreen — Garage tab, bikes + archive)
maintenance    → /home/maintenance
places         → /home/places       (PlacesListScreen, opens on the list)
social_forums  → /home/social       (forums/ feature dir exists)
profile        → /profile           (UserProfileScreen — QR follow; SafeQR in /settings)
```

### Rule 2 — No Missing Slides
Every **major** feature in the app should have a corresponding slide. A "major feature" is defined as:
- A bottom-nav tab in `AppModules.tabs`, **or**
- A feature directory under `app/lib/features/` that has its own dedicated tab or is a top-level user-facing feature.

Currently the mandatory set is:
```
ride_recording, ride_cockpit, auto_tracking, rides_stats, garage, maintenance, places, social_forums, profile
```
`test/features/auth/onboarding_manifest_test.dart` also enforces this set, that
`TourTab` mirrors `shellTabs`, and that every `showMeRoute` is a real GoRoute.
If any of these are absent from `onboardingSlides()` → **FAIL**.

If a **new** feature directory appears in `features/` that doesn't have a slide and is clearly user-facing (has a `presentation/screens/` sub-directory) → **WARN: Consider adding a slide for [feature]**.

### Rule 3 — Version Bumped After Changes
Compare with the last release (a diff against `main` is empty on `main`):

```bash
LAST=$(git tag -l 'v*-build*' --sort=-creatordate | head -1)
git diff "$LAST" HEAD -- app/lib/features/auth/presentation/screens/onboarding_manifest.dart
git diff "$LAST" HEAD -- app/lib/l10n/app_en.arb app/lib/l10n/app_bn.arb | grep -E '^[+-] *"tour'
git diff --stat "$LAST" HEAD -- 'app/assets/images/tour_*'
```

- If the slides, the `tour*` text or a picture changed **and** `kOnboardingManifestVersion` was NOT incremented since `$LAST` → **FAIL: the tour changed but kOnboardingManifestVersion was not bumped.** One bump per release is enough.
- A bump does not show the tour again: it only re-stamps the completion key. Riders who finished an older tour see the change by replaying it from Settings.
- If none of the three changed → skip this check.

### Rule 4 — Code Compiles
Run static analysis on the changed files:

```bash
cd app && dart analyze lib/features/auth/presentation/screens/onboarding_manifest.dart lib/features/auth/presentation/screens/onboarding_tour_provider.dart lib/features/auth/presentation/screens/onboarding_screen.dart lib/features/auth/presentation/widgets/onboarding_slide_page.dart lib/features/profile/presentation/screens/edit_profile_screen.dart
```

If there are any **errors** (not warnings) → **FAIL**.

---

## Output Format

Always output the audit as a formatted report before proceeding:

```
╔══════════════════════════════════════════════════╗
║      ONBOARDING GUARDIAN — PRE-PUSH AUDIT        ║
║  Manifest version: v{N}  ·  Slides: {count}      ║
╠══════════════════════════════════════════════════╣
║  Rule 1 — Stale slides     [✅ PASS / ❌ FAIL]   ║
║  Rule 2 — Missing slides   [✅ PASS / ⚠️ WARN]   ║
║  Rule 3 — Version bumped   [✅ PASS / ❌ FAIL]   ║
║  Rule 4 — Code compiles    [✅ PASS / ❌ FAIL]   ║
╠══════════════════════════════════════════════════╣
║  VERDICT: ✅ CLEAR TO PUSH / ❌ BLOCKED          ║
╚══════════════════════════════════════════════════╝
```

**If any rule is ❌ FAIL:**
- List every issue with the specific file + line to fix.
- Provide the exact code changes needed to resolve each issue.
- Do NOT proceed with the push until all failures are resolved by the user or by you (with user approval).

**If all rules pass (✅ or ⚠️ WARN only):**
- Output "VERDICT: ✅ CLEAR TO PUSH"
- Continue with whatever push/merge steps the user requested.

---

## How to Update the Manifest (for future feature additions)

When a new major feature is added to ThrottleIQ:

1. Add a new `OnboardingSlide(...)` entry to `onboardingSlides()` in `onboarding_manifest.dart`, with its `tour_*.jpg`, and update `kOnboardingSlideCount`.
2. Increment `kOnboardingManifestVersion` by 1.
3. Add the new `featureKey → route` mapping to **Rule 1** of this SKILL.md.
4. Re-run `flutter analyze` to confirm no errors.

When a feature is removed:
1. Remove its `OnboardingSlide` entry from `onboardingSlides()` and update `kOnboardingSlideCount`.
2. Increment `kOnboardingManifestVersion`.
3. Remove its mapping from Rule 1.

---

## Quick Reference — Current Slide List

The current version is `kOnboardingManifestVersion` in the manifest.

Grouped by tab; each step shows a real capture (`app/assets/images/tour_*.jpg`)
with callouts pinned by `SlidePointer.at`. A slide change that moves a screen's
layout means recapturing that screen. Riders with Forums only get
`tour_forums.jpg` on the last step.

| # | featureKey     | Tab         | Target route      |
|---|----------------|-------------|-------------------|
| 1 | ride_recording | Record      | /home/record      |
| 2 | ride_cockpit   | Record      | (none — mid-ride) |
| 3 | rides_stats    | Rides       | /home/stats       |
| 4 | garage         | Garage      | /home/profile     |
| 5 | profile        | Garage      | /profile          |
| 6 | auto_tracking  | Garage      | /settings         |
| 7 | maintenance    | Garage      | /home/maintenance |
| 8 | places         | Places      | /home/places      |
| 9 | social_forums  | Social      | /home/social      |
