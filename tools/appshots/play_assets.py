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
ICON = ROOT / "fastlane/metadata/android/en-US/images/icon.png"
OUT = Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / "metadata/play/en-US/images"

INK = (42, 16, 0)          # dark brown: readable on the whole orange gradient
SUB_INK = (42, 16, 0, 220)

# Play order: (source stem, headline, subline). The featured apps screen is left out on purpose
# (third-party names and store badges).
SCREENSHOTS = [
    ("3_long_press", "Learn by\ndoing", "Get feedback as you practice"),
    ("5_typing", "Learn to type\non your phone", "Open the keyboard, type and delete"),
    ("2_exercises", "Start with\na simple tap", "Tap, double-tap, long-press, drag, zoom"),
    ("4_scrolling", "Scroll up, down\nand sideways", ""),
    ("6_selecting_text", "Select, copy\nand paste", "Place the cursor and select text"),
    ("7_common_icons", "What does this\nsymbol mean?", "A reference of common icons"),
    ("1_welcome", "Choose what\nto practice", "Exercises, icons and featured apps"),
]

FG_W, FG_H = 1024, 500
TITLE = "Smartphone How-To"
TAGLINE = "Learn Android by doing"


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

    # right: one phone with the long-press exercise, running off the bottom edge
    scale = 0.30
    sw = round(a.SCREEN_W * S * scale)
    a.draw_phone(canvas, SHOTS / "3_long_press.png", sw, (720 * S, 48 * S), scale)
    return canvas.convert("RGB").resize((FG_W, FG_H), Image.Resampling.LANCZOS)


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    feature_graphic().save(OUT / "featureGraphic.png", optimize=True)
    shots = OUT / "phoneScreenshots"
    shots.mkdir(exist_ok=True)
    for old in shots.glob("*.png"):
        old.unlink()
    for i, (stem, headline, subline) in enumerate(SCREENSHOTS, 1):
        img = a.compose(SHOTS / f"{stem}.png", headline, subline, ink=INK, sub_ink=SUB_INK)
        img.save(shots / f"{i}_{stem.split('_', 1)[1]}.png", optimize=True)
    for f in [OUT / "featureGraphic.png", *sorted(shots.glob("*.png"))]:
        print(f.relative_to(ROOT) if f.is_relative_to(ROOT) else f)


if __name__ == "__main__":
    main()
