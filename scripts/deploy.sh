#!/usr/bin/env bash
set -euo pipefail

# ─────────────────────────────────────────────────────────────────────────────
# ThrottleIQ End-to-End Deployment Script
#
# Pipeline:
#   1. Commit release changes
#   2. Quality gate (scripts/check.sh) and push the current branch (on main:
#      push release/<tag> and open a PR, since main only takes PRs)
#   3. Build the Android AAB (no APK) and write two files beside it:
#      release-notes-<code>.md (only the text to paste into Play, all languages)
#      and build-details-<code>.md (where it was built from, commits)
#   4. Build and launch release build on connected iPhone
#   5. Create GitHub Release with tag and notes only (no binaries)
#
# Android ships only through Google Play; the AAB upload (versionCode =
# pubspec build number) is done by hand. build-details lists the commits since
# the last AAB build. The notes' text comes from
# DOCS/.../play_listing_v1/release_notes_build<versionCode>.md: write that first,
# in every app language, or the file is a TODO per language.
#
# Usage:
#   bash scripts/deploy.sh [OPTIONS]
#
# Options:
#   --skip-qa         Skip static analysis and unit test suite
#   --skip-android    Skip the AAB build and its release-notes draft
#   --skip-ios        Skip building and installing on connected iPhone
#   --skip-github     Skip creating GitHub release tag
#   --device <id>     iOS device id (default: Abraar's iPhone if connected, else first iPhone)
#   --tag <tag>       Specify release tag (defaults to derived from pubspec.yaml)
#   --help            Show this help message
# ─────────────────────────────────────────────────────────────────────────────

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
APP_DIR="${REPO_ROOT}/app"

AAB_DIR="${APP_DIR}/build/app/outputs/bundle/release"
ABRAAR_IPHONE_ID="00008120-001E5D190A85A01E"

SKIP_QA=false
SKIP_ANDROID=false
SKIP_IOS=false
SKIP_GITHUB=false
IOS_DEVICE_ID=""
RELEASE_TAG=""
RELEASE_NOTES=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --skip-qa)
      SKIP_QA=true
      shift
      ;;
    --skip-android)
      SKIP_ANDROID=true
      shift
      ;;
    --skip-ios)
      SKIP_IOS=true
      shift
      ;;
    --skip-github)
      SKIP_GITHUB=true
      shift
      ;;
    --device)
      IOS_DEVICE_ID="$2"
      shift 2
      ;;
    --tag)
      RELEASE_TAG="$2"
      shift 2
      ;;
    --notes)
      RELEASE_NOTES="$2"
      shift 2
      ;;
    --help|-h)
      sed -n '3,30p' "$0" | sed 's/^# \?//'
      exit 0
      ;;
    *)
      echo "Unknown argument: $1" >&2
      exit 1
      ;;
  esac
done

echo "========================================================"
echo "           🚀 ThrottleIQ Deployment Pipeline            "
echo "========================================================"

# 1. Version extraction
PUBSPEC_VERSION=$(grep '^version:' "${APP_DIR}/pubspec.yaml" | sed 's/version: //; s/"//g; s/'\''//g')
echo "📦 App Version in pubspec: ${PUBSPEC_VERSION}"

if [ -z "$RELEASE_TAG" ]; then
  # Derive tag from pubspec version: e.g. 1.0.0-beta.2.6+11 -> beta-v2.6
  if [[ "$PUBSPEC_VERSION" =~ beta\.([0-9.]+) ]]; then
    RELEASE_TAG="beta-v${BASH_REMATCH[1]}"
  else
    # The build number is part of the tag: a hotfix reuses the versionName.
    RELEASE_TAG="v${PUBSPEC_VERSION%%+*}-build${PUBSPEC_VERSION##*+}"
  fi
fi
echo "🏷️ Target Release Tag: ${RELEASE_TAG}"

VERSION_CODE="${PUBSPEC_VERSION##*+}"
# Last AAB build = the highest versionCode among the .md files next to the
# AAB; its "built from <branch> at `<sha>`" line marks where its changes ended.
PREV_AAB_CODE=""
PREV_AAB_COMMIT=""
for f in "${AAB_DIR}"/*.md; do
  [ -f "$f" ] || continue
  code=$(sed -nE 's/.*versionCode ([0-9]+).*/\1/p' "$f" | head -n 1)
  if [ -n "$code" ] && { [ -z "$PREV_AAB_CODE" ] || [ "$code" -gt "$PREV_AAB_CODE" ]; }; then
    PREV_AAB_CODE="$code"
    PREV_AAB_COMMIT=$(sed -nE 's/.*built from .* at `([0-9a-f]+)`.*/\1/p' "$f" | head -n 1)
  fi
done
# Play rejects a reused versionCode: stop before anything is committed or pushed.
if [ "$SKIP_ANDROID" = false ] && [ -n "$PREV_AAB_CODE" ] && [ "$VERSION_CODE" -le "$PREV_AAB_CODE" ]; then
  echo "❌ versionCode +${VERSION_CODE} is not above the last AAB build (+${PREV_AAB_CODE}). Bump the build number in app/pubspec.yaml." >&2
  exit 1
fi

# Notes that are incomplete or over Play's limit stop here, not after the build.
if [ "$SKIP_ANDROID" = false ]; then
  node "${REPO_ROOT}/scripts/release_notes.js" "${VERSION_CODE}" >/dev/null
fi

# 2. Commit (before the gate, so the gate stamps the exact commit pushed)
echo ""
echo "==> [1/5] Committing release changes..."
cd "${REPO_ROOT}"
# Never auto-stage new files (issues §101.S9): a stray secret dropped in the
# tree (.env.production, a .p12, a service-account key) would otherwise be
# committed and pushed. Anything untracked must be committed or ignored by
# hand first.
UNTRACKED_FILES="$(git ls-files --others --exclude-standard)"
if [ -n "${UNTRACKED_FILES}" ]; then
  echo "❌ Untracked files in the working tree — refusing to auto-commit them:"
  echo "${UNTRACKED_FILES}" | sed 's/^/    /'
  echo "Commit them yourself, add them to .gitignore, or remove them, then re-run."
  exit 1
fi
# Only the version bump is committed here: any other dirty tracked file is
# unfinished work that must not ship under a "chore(release)" commit.
OTHER_DIRTY="$(git diff --name-only HEAD -- . ':(exclude)app/pubspec.yaml')"
if [ -n "${OTHER_DIRTY}" ]; then
  echo "❌ Tracked files other than app/pubspec.yaml have uncommitted changes:"
  echo "${OTHER_DIRTY}" | sed 's/^/    /'
  echo "Commit or stash them yourself, then re-run."
  exit 1
fi
if ! git diff --quiet HEAD -- app/pubspec.yaml; then
  echo "Committing the app/pubspec.yaml version bump..."
  git add app/pubspec.yaml
  git commit -m "chore(release): bump version to ${PUBSPEC_VERSION}"
else
  echo "Working tree is clean."
fi

# 3. Quality gate: scripts/check.sh is the single gate (also run by CI and
# the pre-push hook). It stamps the commit, so the push below doesn't re-run it.
if [ "$SKIP_QA" = false ]; then
  echo ""
  echo "==> [2/5] Running quality gate (scripts/check.sh)..."
  bash "${REPO_ROOT}/scripts/check.sh"
  echo "✅ QA Gate Passed!"
else
  echo ""
  echo "==> [2/5] QA Gate skipped (--skip-qa)"
fi
# The gate regenerates files (flutter gen-l10n). If that changed anything, the
# build below would not match the commit it is recorded against.
git diff --quiet HEAD || { echo "❌ tree changed after the gate:"; git diff --name-only HEAD | sed 's/^/    /'; echo "Commit or revert these, then re-run."; exit 1; }

CURRENT_BRANCH=$(git rev-parse --abbrev-ref HEAD)
PUSH_FLAGS=()
[ "$SKIP_QA" = true ] && PUSH_FLAGS+=(--no-verify)
if [ "$CURRENT_BRANCH" = main ]; then
  # main takes changes only through pull requests, so a release made on main
  # goes up as release/<tag> with a PR. Merge it with a merge commit (not a
  # squash) so the commit the release tag points at lands on main.
  git fetch -q origin main
  if [ "$(git rev-list --count origin/main..HEAD)" = 0 ]; then
    echo "origin/main already has ${CURRENT_BRANCH} at $(git rev-parse --short HEAD); nothing to push."
  else
    RELEASE_BRANCH="release/${RELEASE_TAG}"
    echo "Pushing main to origin/${RELEASE_BRANCH}..."
    git push ${PUSH_FLAGS[@]+"${PUSH_FLAGS[@]}"} origin "HEAD:refs/heads/${RELEASE_BRANCH}"
    # Not `gh pr view`: that also finds an already merged PR for the branch.
    if [ -n "$(gh pr list --head "${RELEASE_BRANCH}" --state open --json number --jq '.[].number')" ]; then
      echo "PR for ${RELEASE_BRANCH} already open."
    else
      gh pr create --base main --head "${RELEASE_BRANCH}" \
        --title "chore(release): ${PUBSPEC_VERSION}" \
        --body "Release ${RELEASE_TAG} (${PUBSPEC_VERSION}), opened by scripts/deploy.sh. Merge with a merge commit once the checks pass."
    fi
  fi
else
  echo "Pushing ${CURRENT_BRANCH} to origin..."
  git push ${PUSH_FLAGS[@]+"${PUSH_FLAGS[@]}"} origin "${CURRENT_BRANCH}"
fi
echo "✅ Git push complete!"

# Map tile provider (issues §78.16). The public OpenStreetMap tile server is not
# for a released app (its usage policy asks apps not to bulk-fetch). Export
# TILE_URL_TEMPLATE / TILE_API_KEY / TILE_ATTRIBUTION before running this script
# and they are passed to every release build below as --dart-define; AppTileLayer
# reads them. Whatever is unset is simply not defined. See app_tile_layer.dart.
# Local, git-ignored provider settings (secret/tiles.env) fill in whatever isn't exported.
TILES_ENV="$(dirname "$0")/../secret/tiles.env"
# shellcheck disable=SC1090
[ -z "${TILE_URL_TEMPLATE:-}" ] && [ -f "$TILES_ENV" ] && . "$TILES_ENV"
TILE_DEFINES=()
[ -n "${TILE_URL_TEMPLATE:-}" ] && TILE_DEFINES+=("--dart-define=TILE_URL_TEMPLATE=${TILE_URL_TEMPLATE}")
[ -n "${TILE_API_KEY:-}" ] && TILE_DEFINES+=("--dart-define=TILE_API_KEY=${TILE_API_KEY}")
[ -n "${TILE_ATTRIBUTION:-}" ] && TILE_DEFINES+=("--dart-define=TILE_ATTRIBUTION=${TILE_ATTRIBUTION}")
if [ -z "${TILE_URL_TEMPLATE:-}" ]; then
  echo "NOTE: TILE_URL_TEMPLATE is not set — release builds will use the public OpenStreetMap tile server. Fine for testing, not for a launch (issues §78.16)."
fi

# 4. Android AAB (Play only, no APK) + release-notes draft beside it
if [ "$SKIP_ANDROID" = false ]; then
  echo ""
  echo "==> [3/5] Building Android App Bundle (AAB)..."
  # The AAB goes to Play Console: it must use Play Integrity, never the App Check debug provider.
  if [[ "${TILE_DEFINES[*]-}" == *APP_CHECK_DEBUG* ]]; then
    echo "❌ APP_CHECK_DEBUG must never reach the AAB (anyone with the binary could mint App Check tokens)."
    exit 1
  fi
  cd "${APP_DIR}"
  flutter build appbundle --release ${TILE_DEFINES[@]+"${TILE_DEFINES[@]}"}
  cd "${REPO_ROOT}"
  AAB_NAME="app-release-${VERSION_CODE}.aab"
  mv "${AAB_DIR}/app-release.aab" "${AAB_DIR}/${AAB_NAME}"

  if [ -n "$PREV_AAB_COMMIT" ] && git cat-file -e "${PREV_AAB_COMMIT}^{commit}" 2>/dev/null; then
    SINCE="+${PREV_AAB_CODE} (\`${PREV_AAB_COMMIT}\`)"
    AAB_LOG=$(git log --no-merges "${PREV_AAB_COMMIT}..HEAD" --pretty=format:"- %s")
  else
    # No marked AAB build to diff from: fall back to the last release tag.
    PREV_TAG=$(git describe --tags --abbrev=0 2>/dev/null || echo "")
    SINCE="${PREV_TAG:-the last 20 commits}"
    if [ -n "$PREV_TAG" ]; then
      AAB_LOG=$(git log --no-merges "${PREV_TAG}..HEAD" --pretty=format:"- %s")
    else
      AAB_LOG=$(git log --no-merges -n 20 --pretty=format:"- %s")
    fi
  fi

  NOTES_FILE="${AAB_DIR}/release-notes-${VERSION_CODE}.md"
  DETAILS_FILE="${AAB_DIR}/build-details-${VERSION_CODE}.md"
  # Nothing but the pasteable blocks: select all, copy, paste into Play.
  node "${REPO_ROOT}/scripts/release_notes.js" "${VERSION_CODE}" --paste > "${NOTES_FILE}"
  HELD="$(node "${REPO_ROOT}/scripts/release_notes.js" "${VERSION_CODE}" --held)"
  cat > "${DETAILS_FILE}" <<EOF
# ThrottleIQ ${PUBSPEC_VERSION%%+*} (versionCode ${VERSION_CODE})

AAB: \`${AAB_NAME}\` (this folder), signed with the upload key, built from \`$(git rev-parse --abbrev-ref HEAD)\` at \`$(git rev-parse --short=8 HEAD)\`.
Built $(date '+%Y-%m-%d %H:%M %Z').
Play Console → Release notes: paste all of \`release-notes-${VERSION_CODE}.md\`.

## Commits since ${SINCE}
${AAB_LOG}
EOF
  if [ -n "${HELD}" ]; then
    printf '\n## Not on Play yet (add once the listing is there)\n%s\n' "${HELD}" >> "${DETAILS_FILE}"
  fi
  # Older builds go once this one and its notes exist, so the folder holds one
  # file to upload. The notes' source stays in play_listing_v1/.
  find "${AAB_DIR}" -maxdepth 1 -type f \( -name 'app-release-[0-9]*.aab' -o -name 'release-notes-[0-9]*.md' -o -name 'build-details-[0-9]*.md' \) \
    ! -name "${AAB_NAME}" ! -name "release-notes-${VERSION_CODE}.md" ! -name "build-details-${VERSION_CODE}.md" -print -delete | sed 's|.*/|   Removed old |'
  echo "✅ AAB built: ${AAB_DIR}/${AAB_NAME}"
  echo "📝 Release notes (paste into Play): ${NOTES_FILE}"
  echo "🧾 Build details: ${DETAILS_FILE}"
  if grep -q "^TODO:" "${NOTES_FILE}"; then echo "   Replace its TODOs before the Play upload."; fi
else
  echo ""
  echo "==> [3/5] Android AAB build skipped (--skip-android)"
fi

# 5. iOS Release run
if [ "$SKIP_IOS" = false ]; then
  echo ""
  echo "==> [4/5] Deploying Release build to connected iPhone..."
  cd "${APP_DIR}"
  if [ -z "$IOS_DEVICE_ID" ]; then
    # Abraar's iPhone first; else the first connected iPhone; else Abraar's id anyway.
    FLUTTER_DEVICES=$(flutter devices 2>/dev/null || true)
    if grep -q "${ABRAAR_IPHONE_ID}" <<<"${FLUTTER_DEVICES}"; then
      IOS_DEVICE_ID="${ABRAAR_IPHONE_ID}"
    else
      DETECTED_DEVICE=$(grep -i "ios" <<<"${FLUTTER_DEVICES}" | grep -v "macOS" | head -n 1 | awk -F '•' '{print $2}' | tr -d ' ' || true)
      IOS_DEVICE_ID="${DETECTED_DEVICE:-${ABRAAR_IPHONE_ID}}"
    fi
  fi
  echo "Targeting iOS Device: ${IOS_DEVICE_ID}"
  # Firestore enforces App Check and team NJ4675FFUX can't use App Attest, so the
  # owner's iPhone runs the debug provider (its token is registered in the
  # console). Never pass this to the AAB above. Drop it after the paid-team switch.
  # --no-resident: return once the app is installed and open.
  flutter run --release --no-resident -d "${IOS_DEVICE_ID}" --dart-define=APP_CHECK_DEBUG=true ${TILE_DEFINES[@]+"${TILE_DEFINES[@]}"}
  cd "${REPO_ROOT}"
  echo "✅ iOS Release run complete!"
else
  echo ""
  echo "==> [4/5] iOS release run skipped (--skip-ios)"
fi

# 6. GitHub Release
if [ "$SKIP_GITHUB" = false ]; then
  echo ""
  echo "==> [5/5] Creating GitHub Release (${RELEASE_TAG})..."
  cd "${REPO_ROOT}"
  
  if [ -z "$RELEASE_NOTES" ]; then
    # Generate notes from recent commits
    PREV_TAG=$(git describe --tags --abbrev=0 2>/dev/null || echo "")
    if [ -n "$PREV_TAG" ]; then
      COMMITS_LOG=$(git log "${PREV_TAG}..HEAD" --pretty=format:"- %s" || echo "")
    else
      COMMITS_LOG=$(git log -n 10 --pretty=format:"- %s")
    fi

    RELEASE_NOTES=$(cat <<EOF
## 🏍️ ThrottleIQ Release ${RELEASE_TAG} (v${PUBSPEC_VERSION})

### Recent Updates
${COMMITS_LOG}

### Install
Android builds ship through Google Play only: https://throttleiqfb.web.app/install
EOF
)
  fi

  # Create tag and release via gh CLI
  # --target: without it gh tags the default branch's head, not this commit.
  gh release create "${RELEASE_TAG}" \
    --target "$(git rev-parse HEAD)" \
    --title "ThrottleIQ — ${RELEASE_TAG} (v${PUBSPEC_VERSION})" \
    --notes "${RELEASE_NOTES}"

  echo "✅ GitHub Release created: https://github.com/blankframe-tech/ThrottleIQ/releases/tag/${RELEASE_TAG}"
else
  echo ""
  echo "==> [5/5] GitHub release skipped (--skip-github)"
fi

echo ""
echo "🎉 Deployment Complete!"
