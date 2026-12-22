#!/usr/bin/env bash
# Builds assets/keyboard/open/kbdclose.gif from the emulator screenshots in frames/
# (1080x2400, Gboard, gesture navigation). Needs ImageMagick 6 (convert).
set -euo pipefail
cd "$(dirname "$0")"
out=../../../keyboard/open/kbdclose.gif
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

CROP=1080x1150+0+1250      # text field and keyboard area
SIZE=432x460

# The frames come from the 9.2 screen: blank its other content under the field so only the
# field remains when the keyboard is closed.
blank() { convert "$1" -fill white -stroke none -draw "rectangle 0,1500 1080,2350" "$2"; }
blank frames/1_closed.png "$tmp/1.png"
blank frames/3_closed_again.png "$tmp/3.png"

# Touch marker: orange ring with a faint fill, centred on the tap point.
touch() { # in out x y
  convert "$1" -fill 'rgba(255,152,0,0.22)' -stroke 'rgb(255,140,0)' -strokewidth 9 \
    -draw "circle $3,$4 $(($3 + 52)),$4" "$2"
}

touch "$tmp/1.png"        "$tmp/1t.png" 540 1392   # tap into the field
touch frames/2_open.png   "$tmp/2t.png" 114 2330   # tap the hide-keyboard arrow

convert \
  -delay 120 "$tmp/1.png" \
  -delay 60  "$tmp/1t.png" \
  -delay 160 frames/2_open.png \
  -delay 70  "$tmp/2t.png" \
  -delay 150 "$tmp/3.png" \
  -crop "$CROP" +repage -resize "$SIZE" -layers Optimize -loop 0 "$out"
echo "$out"
