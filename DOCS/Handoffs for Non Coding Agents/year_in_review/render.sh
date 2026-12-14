#!/usr/bin/env bash
# Renders the sample Year in Review video (#262) from the app's real story
# pages: the widget test films them through YearStoryVideoPage (fixture:
# app/test/features/stats/year_in_review_sample_video_test.dart), then ffmpeg
# does what the native YearVideoEncoder does on a phone: H.264 1080x1920,
# each frame held for its planned time, the music segments laid underneath.
# Usage: render.sh [out.mp4]   (needs flutter, ffmpeg, python3)
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "$HERE/../../.." && pwd)"
OUT_MP4="${1:-$HERE/throttleiq_2026_year_in_review_sample.mp4}"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

(cd "$ROOT/app" && YIR_OUT="$WORK" flutter test --plain-name 'films the sample year' \
  test/features/stats/year_in_review_sample_video_test.dart)

python3 - "$WORK" <<'PY'
import json, subprocess, sys, os
w = sys.argv[1]
m = json.load(open(f"{w}/manifest.json"))
size = f"{m['width']}x{m['height']}"
with open(f"{w}/video.txt", "w") as v:
    v.write("ffconcat version 1.0\n")
    for f in m["frames"]:
        raw = f"{w}/{f['file']}"
        png = raw[:-5] + ".png"
        subprocess.run(["ffmpeg", "-v", "error", "-y", "-f", "rawvideo", "-pix_fmt", "rgba",
                        "-s", size, "-i", raw, png], check=True)
        os.remove(raw)
        v.write(f"file '{png}'\nduration {f['ms'] / 1000:.3f}\n")
    v.write(f"file '{png}'\n")  # the concat demuxer drops the last duration otherwise
with open(f"{w}/audio.txt", "w") as a:
    a.write("ffconcat version 1.0\n")
    for s in m["audio"]:
        a.write(f"file '{s['path']}'\ninpoint {s['startMs'] / 1000:.3f}\n"
                f"outpoint {(s['startMs'] + s['durationMs']) / 1000:.3f}\n")
PY

ffmpeg -v error -y -safe 0 -f concat -i "$WORK/video.txt" -safe 0 -f concat -i "$WORK/audio.txt" \
  -map 0:v -map 1:a -fps_mode cfr -r 30 -c:v libx264 -profile:v high -pix_fmt yuv420p \
  -b:v 6M -g 30 -c:a aac -b:a 192k -shortest -movflags +faststart "$OUT_MP4"
echo "wrote $OUT_MP4"
