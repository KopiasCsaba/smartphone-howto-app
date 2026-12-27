#!/usr/bin/env python3
"""Google Play store graphics: the feature graphic (1024x500, RGB PNG) and the phone screenshots
(9:16, dark captions for contrast on the brand orange), from the fastlane screenshots and icon.

Usage: play_assets.py [OUT_DIR]   (default: metadata/play/en-US/images)
"""
import sys
from pathlib import Path

from PIL import Image, ImageDraw

import appshots as a

ROOT = a.ROOT
SHOTS = ROOT / "fastlane/metadata/android/en-US/images/phoneScreenshots"
PLAY_RAW = ROOT / "tools/appshots/play_raw"   # raw captures used only on Google Play
ICON = ROOT / "fastlane/metadata/android/en-US/images/icon.png"
OUT = Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / "metadata/play/en-US/images"

INK = (42, 16, 0)          # dark brown: readable on the whole orange gradient
SUB_INK = (42, 16, 0, 220)

# Play order: (source stem, headline, subline). The first shot is the app's main proof: it notices
# which gesture you really made. The course shot comes last, so it never looks like the point of the
# app. The featured apps screen is left out on purpose (third-party names and store badges).
SCREENSHOTS = [   # spelling-neutral, so the en-GB listing can reuse them
    ("0_tap_correction", "Held too long?\nThe app tells you", ""),
    ("3_long_press", "Try it until\nit feels easy", "See how many you got right"),
    ("7_common_icons", "What does this\nsymbol mean?", ""),
    ("5_typing", "Type on the\nkeyboard", "Type and delete text"),
    ("6_selecting_text", "Select, copy\nand paste", "Place the cursor and select words"),
    ("4_scrolling", "Scroll up, down\nand sideways", ""),
    ("2_exercises", "Short exercises,\nstep by step", "Works offline"),
    ("1_welcome", "Choose where\nto start", "Plus an optional video course"),
]

FG_W, FG_H = 1024, 500
TITLE = "Smartphone How-To"
TAGLINE = "Learn your phone by doing"


def raw(stem):
    """Raw capture: Play-only ones first, then the shared fastlane screenshots."""
    p = PLAY_RAW / f"{stem}.png"
    return p if p.exists() else SHOTS / f"{stem}.png"


def feature_graphic():
    S = a.S
    w, h = FG_W * S, FG_H * S
    canvas = a.gradient(w, h).convert("RGBA")
    deco = Image.new("RGBA", (w, h))
    d = ImageDraw.Draw(deco)
    d.ellipse((-0.25 * w, 0.45 * h, 0.35 * w, 1.6 * h), fill=(255, 255, 255, 26))
    d.ellipse((0.72 * w, -0.5 * h, 1.2 * w, 0.45 * h), fill=(255, 255, 255, 20))
    canvas.alpha_composite(deco)

    # left: icon, title, tagline; everything stays clear of the edges
    x0 = 80 * S
    icon = Image.open(ICON).convert("RGBA").resize((112 * S, 112 * S), Image.Resampling.LANCZOS)
    canvas.paste(icon, (x0, 100 * S), a.rounded_mask(icon.size, 26 * S))
    d = ImageDraw.Draw(canvas)
    d.text((x0, 240 * S), TITLE, font=a.BOLD(54), fill=INK, anchor="la")
    d.text((x0, 316 * S), TAGLINE, font=a.REG(36), fill=SUB_INK, anchor="la")

    # right: one phone with the tap exercise catching a long-press, running off the top edge
    scale = 0.42
    sw = round(a.SCREEN_W * S * scale)
    a.draw_phone(canvas, raw("0_tap_correction"), sw, (650 * S, -300 * S), scale)
    return canvas.convert("RGB").resize((FG_W, FG_H), Image.Resampling.LANCZOS)


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    feature_graphic().save(OUT / "featureGraphic.png", optimize=True)
    shots = OUT / "phoneScreenshots"
    shots.mkdir(exist_ok=True)
    for old in shots.glob("*.png"):
        old.unlink()
    for i, (stem, headline, subline) in enumerate(SCREENSHOTS, 1):
        img = a.compose(raw(stem), headline, subline, ink=INK, sub_ink=SUB_INK, sub_size=54)
        img.save(shots / f"{i}_{stem.split('_', 1)[1]}.png", optimize=True)
    for f in [OUT / "featureGraphic.png", *sorted(shots.glob("*.png"))]:
        print(f.relative_to(ROOT) if f.is_relative_to(ROOT) else f)


if __name__ == "__main__":
    main()
