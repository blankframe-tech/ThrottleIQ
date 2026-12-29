# ThrottleIQ Deployment Workflow — Always-On Rule

Whenever the user asks to "deploy", "ddeploy", "release", or "publish", you MUST execute the complete standard deployment pipeline:

## Deployment Pipeline Steps

1. **Pre-flight QA & Guardian Verification**
   - Run `scripts/check.sh` once (analyze, tests, guards, format; 0 failures required).
   - Run Onboarding Guardian audit: verify manifest slides against app routes and compile check.

2. **Version Bump & Git Push**
   - Verify/bump version in `app/pubspec.yaml` (e.g. `1.0.0-beta.2.x+y`).
   - Derive the tag name (e.g. `beta-v2.x`).
   - Commit only `app/pubspec.yaml`: `chore(release): bump version to <version>`. `deploy.sh` stops if any other tracked file is dirty; commit or drop that work first.
   - Push. On `main`, `deploy.sh` pushes `release/<tag>` and opens a PR into `main` (main takes changes only through PRs); merge it with a merge commit once the checks pass, so the tagged commit lands on `main`. On any other branch it pushes that branch.

3. **Deploy Release to Connected iPhone**
   - Detect connected iOS device via `flutter devices` (e.g., Abraar’s iPhone `00008120-001E5D190A85A01E`). Look for Abraar's iphone as the first priority.
   - Run the app in release mode on the device:
     ```bash
     cd app && flutter run --release --no-resident --dart-define=APP_CHECK_DEBUG=true -d <device_id>   # flag required (personal team cannot pass App Attest); never in the AAB
     ```

4. **No Android build.** (The AAB is for Play Console and is built without `APP_CHECK_DEBUG`; only the iPhone run in step 3 uses the debug token. `deploy.sh` aborts if the define reaches the AAB.) Android installs come only from Google Play; the deploy pipeline builds no APK, only and AAB. When you make the AAB, write its release notes (since the last AAB build) in every app language. Two markdown files sit beside the AAB: `release-notes-<code>.md` holds only the text to paste into Play, `build-details-<code>.md` holds the branch, commit and commit list. Run `node scripts/play_store.js status` first: the notes cover what changed since the build that is live on Play.
   - **versionCode:** the pubspec build number (after `+`). The `config/app.minBuild` gate compares it and Play rejects a reused code, so bump it every release.

5. **Publish GitHub Release Tag (notes only, no binaries)**
     ```bash
     gh release create <tag> --title "ThrottleIQ — <tag> (v<version>)" --notes "<changelog + https://throttleiqfb.web.app/install>"
     ```

6. **Repeatable Script Alternative**
   - You can execute the entire flow via:
     ```bash
     bash scripts/deploy.sh
     ```
   - Flags available: `--skip-qa`, `--skip-android`, `--skip-ios`, `--skip-github`, `--device <id>`, `--tag <tag>`.
