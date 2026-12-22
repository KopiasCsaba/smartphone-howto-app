#!/usr/bin/env python3
"""Compose store-style "app shots" (gradient, headline, device frame) from raw screenshots.

Usage: appshots.py [SRC_DIR] [OUT_DIR]
"""
import subprocess
import sys
from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter, ImageFont

ROOT = Path(__file__).resolve().parents[2]
SRC = Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / "fastlane/metadata/android/en-US/images/phoneScreenshots"
OUT = Path(sys.argv[2]) if len(sys.argv) > 2 else ROOT / "docs/assets/appshots"

# file stem -> (headline, subline)
CAPTIONS = {
    "1_welcome": ("The companion app\nto the video course", "Practise what Smartphone How-To teaches"),
    "2_exercises": ("Practice every\nbasic gesture", "Tap, double-tap, long-press, drag, zoom"),
    "3_long_press": ("Learn by\ndoing", "Every exercise checks you got it right"),
    "4_scrolling": ("Master\nscrolling", "Horizontal and vertical, at your own pace"),
    "5_typing": ("Type with\nconfidence", "Keyboard basics, deleting and more"),
    "6_selecting_text": ("Select, copy\nand paste", "Text editing without the frustration"),
    "7_common_icons": ("Know the\ncommon icons", "A reference for the symbols you see"),
    "8_featured_apps": ("Discover\nuseful apps", "A hand-picked list of free apps"),
}

S = 2                      # supersampling factor
W, H = 1242, 2208          # output size (9:16)
TOP_C, BOT_C = (255, 167, 38), (230, 81, 0)   # brand orange gradient
SCREEN_W = 760             # screen width on canvas
BEZEL = 26
RADIUS = 96
PHONE_Y = 540


def font(style):
    path = subprocess.run(["fc-match", "-f", "%{file}", f"Nimbus Sans:{style}"],
                          capture_output=True, text=True).stdout.strip()
    return lambda size: ImageFont.truetype(path, size * S)


BOLD, REG = font("bold"), font("regular")


def gradient(w, h):
    g = Image.new("RGB", (1, h))
    for y in range(h):
        t = y / (h - 1)
        g.putpixel((0, y), tuple(round(a + (b - a) * t) for a, b in zip(TOP_C, BOT_C)))
    return g.resize((w, h))


def rounded_mask(size, r):
    m = Image.new("L", size, 0)
    ImageDraw.Draw(m).rounded_rectangle((0, 0, size[0] - 1, size[1] - 1), r, fill=255)
    return m


def compose(src, headline, subline):
    w, h = W * S, H * S
    canvas = gradient(w, h).convert("RGBA")

    # soft decorative circles
    deco = Image.new("RGBA", (w, h))
    d = ImageDraw.Draw(deco)
    d.ellipse((-0.35 * w, 0.55 * h, 0.55 * w, 1.05 * h), fill=(255, 255, 255, 28))
    d.ellipse((0.6 * w, -0.12 * h, 1.3 * w, 0.28 * h), fill=(255, 255, 255, 22))
    canvas.alpha_composite(deco)

    # text
    d = ImageDraw.Draw(canvas)
    d.multiline_text((w / 2, 150 * S), headline, font=BOLD(96), fill="white",
                     anchor="ma", align="center", spacing=22 * S)
    d.text((w / 2, 430 * S), subline, font=REG(46), fill=(255, 255, 255, 235), anchor="ma")

    # phone
    shot = Image.open(src).convert("RGBA")
    sw = SCREEN_W * S
    sh = round(shot.height * sw / shot.width)
    shot = shot.resize((sw, sh), Image.Resampling.LANCZOS)
    b, r = BEZEL * S, RADIUS * S
    pw, ph = sw + 2 * b, sh + 2 * b
    px, py = (w - pw) // 2, PHONE_Y * S

    shadow = Image.new("RGBA", (w, h))
    ImageDraw.Draw(shadow).rounded_rectangle((px, py + 30 * S, px + pw, py + ph + 30 * S), r,
                                             fill=(90, 30, 0, 120))
    canvas.alpha_composite(shadow.filter(ImageFilter.GaussianBlur(40 * S)))

    body = Image.new("RGBA", (pw, ph), "#18181b")
    ImageDraw.Draw(body).rounded_rectangle((3 * S, 3 * S, pw - 3 * S, ph - 3 * S), r - 3 * S,
                                           outline=(70, 70, 76, 255), width=3 * S)
    body.paste(shot, (b, b), rounded_mask((sw, sh), r - b))
    # punch-hole camera
    cx, cy, cr = pw // 2, b + 28 * S, 11 * S
    ImageDraw.Draw(body).ellipse((cx - cr, cy - cr, cx + cr, cy + cr), fill=(12, 12, 14, 255))
    canvas.paste(body, (px, py), rounded_mask((pw, ph), r))

    return canvas.convert("RGB").resize((W, H), Image.Resampling.LANCZOS)


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    for stem, (headline, subline) in CAPTIONS.items():
        src = SRC / f"{stem}.png"
        if not src.exists():
            print(f"skip (missing): {src}")
            continue
        dst = OUT / f"{stem}.png"
        compose(src, headline, subline).save(dst, optimize=True)
        print(dst.relative_to(ROOT) if dst.is_relative_to(ROOT) else dst)


if __name__ == "__main__":
    main()
