#!/usr/bin/env bash
# Record the raw app clips for the promo video on a running emulator/device (adb).
# usage: record.sh [OUT_DIR]   (default: tools/promo/raw)
# ADB defaults to the dockerised emulator; override with ADB="adb -s <serial>".
set -euo pipefail
cd "$(dirname "$0")"
OUT=${1:-raw}
ADB=${ADB:-adb -H 127.0.0.1 -P 15037}
PKG=com.smartphonehowto.app
mkdir -p "$OUT"

a() { $ADB shell "$@"; }
tap() { a input tap "$1" "$2"; sleep "${3:-0.6}"; }
hold() { a input swipe "$1" "$2" "$1" "$2" "${3:-1100}"; sleep 0.6; }

# rec <name> <seconds> <command...>: record while running the scripted interaction
rec() {
  local name=$1 secs=$2; shift 2
  a rm -f "/sdcard/$name.mp4"
  $ADB shell screenrecord --bit-rate 12000000 --time-limit "$secs" "/sdcard/$name.mp4" &
  local pid=$!
  sleep 1.2
  "$@"
  a pkill -INT screenrecord || true   # stop at the end of the interaction
  wait "$pid" || true
  sleep 1
  $ADB pull "/sdcard/$name.mp4" "$OUT/$name.mp4" >/dev/null
  echo "$OUT/$name.mp4"
}

# center <label>: print "x y" of the element whose text/content-desc starts with label (scrolls down to find it)
center() {
  local i b
  for i in $(seq 1 "${MAXSCROLL:-12}"); do
    a uiautomator dump /sdcard/u.xml >/dev/null 2>&1
    b=$(a cat /sdcard/u.xml | grep -oE "(text|content-desc)=\"$1[^\"]*\"[^>]*bounds=\"\[[0-9]+,[0-9]+\]\[[0-9]+,[0-9]+\]\"" \
        | head -1 | grep -oE '\[[0-9]+,[0-9]+\]\[[0-9]+,[0-9]+\]' \
        | sed -E 's/\[([0-9]+),([0-9]+)\]\[([0-9]+),([0-9]+)\]/\1 \2 \3 \4/')
    if [ -n "$b" ]; then
      echo "$b" | awk '{print int(($1+$3)/2), int(($2+$4)/2)}'
      return 0
    fi
    a input swipe 540 1900 540 1100 400; sleep 0.8
  done
  echo "not found: $1" >&2; return 1
}
tap_label() { local xy; xy=$(center "$1"); tap $xy "${2:-1.5}"; }

start_app() {
  a am force-stop $PKG
  a monkey -p $PKG -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1
  sleep 2.5
}

# keyboard key centres on the emulator's Gboard (1080x2400, portrait)
declare -A KEY=([h]="644 1900" [e]="270 1760" [l]="964 1900" [o]="912 1760")
typekeys() { local c; for c in $(echo "$1" | grep -o .); do tap ${KEY[$c]} 0.32; done; }

# clean status bar, visible touches
a settings put system show_touches 1
a settings put global sysui_demo_allowed 1
a am broadcast -a com.android.systemui.demo -e command enter >/dev/null
a am broadcast -a com.android.systemui.demo -e command clock -e hhmm 1200 >/dev/null
a am broadcast -a com.android.systemui.demo -e command notifications -e visible false >/dev/null
a am broadcast -a com.android.systemui.demo -e command battery -e level 100 -e plugged false >/dev/null
a am broadcast -a com.android.systemui.demo -e command network -e wifi show -e level 4 >/dev/null

open_exercise() { start_app; tap 540 1246 1.8; [ -z "${1:-}" ] || tap_label "$1" 2.0; }

# Each clip: prepare outside the recording, then record only the interaction.
# tap: a long-press is corrected, then five taps succeed (fresh progress)
prep_tap() { a pm clear $PKG >/dev/null; open_exercise "1.1. Tap"; }
clip_tap() { hold 440 1560 1300; sleep 1.8; for _ in 1 2 3 4 5; do tap 440 1560 0.7; done; sleep 2.2; }
# longpress: five holds, success counter
prep_longpress() { open_exercise "1.3. Long-press"; }
clip_longpress() { for _ in 1 2 3 4 5; do hold 440 1560 1050; done; sleep 2; }
# typing: open the keyboard and type "hello" on the real keys
prep_typing() { open_exercise "9.2. Basic typing"; }
clip_typing() { tap 540 1392 1.6; typekeys hello; sleep 2.2; }
# select: press and hold a word to select it
prep_select() { open_exercise "10.2. Selecting text"; }
clip_select() { sleep 0.5; hold 400 2080 900; sleep 3; }
# icons: browse the icon guide
prep_icons() { start_app; tap 540 1463 2.0; }
clip_icons() { sleep 0.8; for _ in 1 2 3; do a input swipe 540 1800 540 1100 900; sleep 1.2; done; }
# list: the exercise list with check marks
prep_list() { open_exercise; }
clip_list() { sleep 1.2; a input swipe 540 1900 540 1300 1200; sleep 1.5; }

for c in ${CLIPS:-tap longpress typing select icons list}; do
  declare -F "clip_$c" >/dev/null || { echo "unknown clip: $c" >&2; exit 1; }
  "prep_$c"
  rec "$c" "${SECS:-14}" "clip_$c"
done
