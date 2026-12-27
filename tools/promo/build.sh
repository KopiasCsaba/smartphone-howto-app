#!/usr/bin/env bash
# Build the Google Play promo video from the recorded clips (tools/promo/raw/*.mp4, see record.sh).
# usage: build.sh [OUT_MP4]   (default: dist/promo-video.mp4)
# Needs Docker (ffmpeg runs in a small image built from tools/promo/Dockerfile) and Python 3 with Pillow
# (the tools/appshots venv is reused).
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
root="$(cd "$here/../.." && pwd)"
out=${1:-$root/dist/promo-video.mp4}
work="$root/tmp/promo"
img=shth-ffmpeg

docker build -q -t "$img" "$here" >/dev/null
[ -x "$root/tools/appshots/.venv/bin/python" ] || "$root/tools/appshots/setup.sh"
py="$root/tools/appshots/.venv/bin/python"

rm -rf "${work:?}/frames" "${work:?}/out"
mkdir -p "$work/frames" "$work/out" "$(dirname "$out")"
for clip in "$here"/raw/*.mp4; do
  name=$(basename "$clip" .mp4)
  mkdir -p "$work/frames/$name"
  docker run --rm -v "$here/raw":/in -v "$work/frames":/o "$img" -hide_banner -loglevel error \
    -i "/in/$name.mp4" -vf "fps=30,scale=864:-1:flags=lanczos" -y "/o/$name/%04d.png"
done
"$py" "$here/render.py" "$work/frames" "$work/out"
docker run --rm -v "$work/out":/in -v "$(dirname "$out")":/o "$img" -hide_banner -loglevel error \
  -framerate 30 -i /in/%05d.png -c:v libx264 -preset slow -crf 16 -pix_fmt yuv420p -movflags +faststart \
  -y "/o/$(basename "$out")"
echo "$out"
