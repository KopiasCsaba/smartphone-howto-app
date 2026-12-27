#!/usr/bin/env python3
"""Render the Google Play promo video frames (1920x1080, 30 fps) from the recorded app clips.

Usage: render.py FRAMES_DIR OUT_DIR
  FRAMES_DIR: one sub-folder per clip (tap, longpress, typing, select, icons, list) with 0001.png...,
              extracted at 30 fps from tools/promo/raw/*.mp4 (see make promo).
  OUT_DIR:    receives 00000.png ... for ffmpeg.
"""
import math
import subprocess
import sys
from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter, ImageFont

ROOT = Path(__file__).resolve().parents[2]
ICON = ROOT / "fastlane/metadata/android/en-US/images/icon.png"
FRAMES = Path(sys.argv[1])
OUT = Path(sys.argv[2])
FPS = 30
W, H = 1920, 1080
TOP_C, BOT_C = (255, 167, 38), (230, 81, 0)      # brand orange gradient (as the store graphics)
INK = (42, 16, 0)
SUB = (42, 16, 0, 215)

# phone on the right
SCR_W = 430
SCR_H = round(SCR_W * 1920 / 864)
BEZEL, RADIUS = 16, 58
PH_W, PH_H = SCR_W + 2 * BEZEL, SCR_H + 2 * BEZEL
PH_X, PH_Y = (W - PH_W) // 2, (H - PH_H) // 2


def font(style):
    path = subprocess.run(["fc-match", "-f", "%{file}", f"Nimbus Sans:{style}"],
                          capture_output=True, text=True).stdout.strip()
    return lambda size: ImageFont.truetype(path, size)


BOLD, REG = font("bold"), font("regular")


# ---------- easing ----------
def clamp(x, a=0.0, b=1.0):
    return max(a, min(b, x))


def ease_out(t):
    t = clamp(t)
    return 1 - (1 - t) ** 3


def ease_in_out(t):
    t = clamp(t)
    return 4 * t ** 3 if t < 0.5 else 1 - (-2 * t + 2) ** 3 / 2


# ---------- static layers ----------
def gradient():
    g = Image.new("RGB", (1, H))
    for y in range(H):
        t = y / (H - 1)
        g.putpixel((0, y), tuple(round(a + (b - a) * t) for a, b in zip(TOP_C, BOT_C)))
    return g.resize((W, H)).convert("RGBA")


BG = gradient()


def rounded_mask(size, r):
    m = Image.new("L", size, 0)
    ImageDraw.Draw(m).rounded_rectangle((0, 0, size[0] - 1, size[1] - 1), r, fill=255)
    return m


SCREEN_MASK = rounded_mask((SCR_W, SCR_H), RADIUS - BEZEL)
PHONE_MASK = rounded_mask((PH_W, PH_H), RADIUS)


def phone_body():
    body = Image.new("RGBA", (PH_W, PH_H), "#18181b")
    ImageDraw.Draw(body).rounded_rectangle((2, 2, PH_W - 3, PH_H - 3), RADIUS - 2,
                                           outline=(72, 72, 78, 255), width=3)
    return body


BODY = phone_body()
SHADOW = Image.new("RGBA", (PH_W + 160, PH_H + 160), (0, 0, 0, 0))
ImageDraw.Draw(SHADOW).rounded_rectangle((80, 110, 80 + PH_W, 110 + PH_H), RADIUS, fill=(90, 30, 0, 120))
SHADOW = SHADOW.filter(ImageFilter.GaussianBlur(36))
ICON_IMG = Image.open(ICON).convert("RGBA")


def icon(size):
    im = ICON_IMG.resize((size, size), Image.Resampling.LANCZOS)
    out = Image.new("RGBA", (size, size))
    out.paste(im, (0, 0), rounded_mask((size, size), round(size * 0.22)))
    return out


def background(t):
    """Gradient with two slowly drifting soft circles."""
    c = BG.copy()
    deco = Image.new("RGBA", (W, H))
    d = ImageDraw.Draw(deco)
    dx = 40 * math.sin(t * 0.35)
    dy = 30 * math.cos(t * 0.3)
    d.ellipse((-420 + dx, 560 + dy, 640 + dx, 1500 + dy), fill=(255, 255, 255, 26))
    d.ellipse((1380 - dx, -520 - dy, 2240 - dx, 330 - dy), fill=(255, 255, 255, 20))
    c.alpha_composite(deco)
    return c


# ---------- clips ----------
_cache = {}


def clip_frame(name, idx):
    files = _cache.get(name)
    if files is None:
        files = _cache[name] = sorted((FRAMES / name).glob("*.png"))
    idx = int(clamp(idx, 0, len(files) - 1))
    return Image.open(files[idx]).convert("RGB")


def draw_phone(canvas, screen, dx=0, alpha=1.0, dy=0):
    x, y = PH_X + round(dx), PH_Y + round(dy)
    layer = Image.new("RGBA", (W, H))
    layer.alpha_composite(SHADOW, (max(0, x - 80), y - 80)) if x - 80 >= 0 else None
    body = BODY.copy()
    body.paste(screen, (BEZEL, BEZEL), SCREEN_MASK)
    cx, cy, cr = PH_W // 2, BEZEL + 20, 8
    ImageDraw.Draw(body).ellipse((cx - cr, cy - cr, cx + cr, cy + cr), fill=(12, 12, 14, 255))
    layer.paste(body, (x, y), PHONE_MASK)
    if alpha < 1:
        layer.putalpha(layer.getchannel("A").point(lambda v: round(v * alpha)))
    canvas.alpha_composite(layer)


# ---------- text ----------
def text_block(canvas, lines, x, y, t_in, t, t_out=None, anchor="la"):
    """lines: [(text, font, fill)], appears at t_in (slide up + fade), fades at t_out."""
    a = ease_out((t - t_in) / 0.45)
    if t_out is not None:
        a *= 1 - ease_out((t - t_out) / 0.3)
    if a <= 0:
        return
    layer = Image.new("RGBA", (W, H))
    d = ImageDraw.Draw(layer)
    yy = y + (1 - a) * 46
    for txt, f, fill in lines:
        d.multiline_text((x, yy), txt, font=f, fill=fill, anchor=anchor, spacing=round(f.size * 0.18),
                         align="center" if anchor[0] == "m" else "left")
        bbox = d.multiline_textbbox((x, yy), txt, font=f, anchor=anchor, spacing=round(f.size * 0.18))
        yy = bbox[3] + f.size * 0.45
    layer.putalpha(layer.getchannel("A").point(lambda v: round(v * a)))
    canvas.alpha_composite(layer)


# ---------- timeline ----------
# Alternates full-screen hero titles with the phone on its own, so there is one thing to look at at a time:
#   hero title (read)  ->  phone demo (watch, no text)  ->  next hero title ...
# Phone scene segs: (clip, first_frame, last_frame, speed[, extra_hold_frames_on_last]); speed < 1 is slow motion.
# call: magnified card of the result (time_in_scene, region box in 0..1 screen coordinates).
HERO = 2.6
INTRO = 3.0
OUTRO = 5.5
LEAD = 18          # frames the phone rests on its first frame before the action starts
SCENES = [
    dict(title="Held too long?", sub="The app tells you what happened.",
         segs=[("tap", 4, 4, 1.0, LEAD), ("tap", 4, 80, 1.0, 55)],
         call=(2.25, (0.02, 0.77, 0.80, 0.815))),
    dict(title="Try again.", sub="It counts each good tap.",
         segs=[("tap", 138, 138, 1.0, LEAD), ("tap", 138, 228, 1.0), ("tap", 228, 240, 0.35),
               ("tap", 240, 240, 1.0, 60)],                       # slow, then still: no frantic wiggle
         call=(1.0, (0.04, 0.775, 0.96, 0.872))),
    dict(title="Practice typing.", sub="On your phone's own keyboard.",
         segs=[("typing", 18, 18, 1.0, LEAD), ("typing", 18, 150, 1.0, 45)],
         call=(1.75, (0.02, 0.535, 0.98, 0.625))),
    dict(title="Select a word.", sub="Then copy and paste it.",
         segs=[("select", 8, 8, 1.0, LEAD), ("select", 8, 76, 1.0, 60)],
         call=(2.95, (0.02, 0.79, 0.98, 0.94))),
    dict(title="What does this\nsymbol mean?", sub="Look it up in the icon guide.",
         segs=[("icons", 16, 16, 1.0, LEAD), ("icons", 16, 190, 1.0, 25)]),
]


def seg_frames(seg):
    clip, a, b, speed = seg[:4]
    hold = seg[4] if len(seg) > 4 else 0
    n = round((b - a) / speed) + 1
    return [(clip, a + i * speed) for i in range(n)] + [(clip, b)] * hold


for sc in SCENES:
    sc["frames"] = [f for seg in sc["segs"] for f in seg_frames(seg)]
    sc["dur"] = len(sc["frames"]) / FPS

PARTS = [("intro", INTRO, None)]
for sc in SCENES:
    PARTS += [("hero", HERO, sc), ("phone", sc["dur"], sc)]
PARTS.append(("outro", OUTRO, None))


def scene_raw(sc, t):
    i = int(clamp(t * FPS, 0, len(sc["frames"]) - 1))
    clip, idx = sc["frames"][i]
    return clip_frame(clip, round(idx))


CARD_W = 660


def callout(canvas, frame, box, t_in, t, alpha):
    """Magnified card of a screen region over the lower part of the phone; eases in gently."""
    a = ease_out((t - t_in) / 0.6) * alpha
    if a <= 0:
        return
    fw, fh = frame.size
    x0, y0, x1, y1 = box
    region = frame.crop((round(x0 * fw), round(y0 * fh), round(x1 * fw), round(y1 * fh)))
    k = 0.94 + 0.06 * ease_out((t - t_in) / 0.6)
    cw = max(2, round(CARD_W * k))
    ch = max(2, round(region.height * cw / region.width))
    img = region.resize((cw, ch), Image.Resampling.LANCZOS).convert("RGBA")
    pad = 8
    card = Image.new("RGBA", (cw + 2 * pad, ch + 2 * pad), (255, 255, 255, 255))
    card.paste(img, (pad, pad), rounded_mask((cw, ch), 18))
    cy = PH_Y + BEZEL + (y0 + y1) / 2 * SCR_H
    cx = PH_X + PH_W / 2
    px, py = round(cx - card.width / 2), round(cy - card.height / 2)
    layer = Image.new("RGBA", (W, H))
    sh = Image.new("RGBA", (card.width + 120, card.height + 120))
    ImageDraw.Draw(sh).rounded_rectangle((60, 75, 60 + card.width, 75 + card.height), 26, fill=(70, 20, 0, 140))
    layer.alpha_composite(sh.filter(ImageFilter.GaussianBlur(22)), (px - 60, py - 60))
    layer.paste(card, (px, py), rounded_mask(card.size, 26))
    if a < 1:
        layer.putalpha(layer.getchannel("A").point(lambda v: round(v * a)))
    canvas.alpha_composite(layer)


def render_intro(t, tg):
    c = background(tg)
    out = 1 - ease_out((t - (INTRO - 0.45)) / 0.45)
    k = ease_out(t / 0.7)
    size = max(1, round(260 * (0.8 + 0.2 * k)))
    ic = icon(size)
    ic.putalpha(ic.getchannel("A").point(lambda v: round(v * k * out)))
    c.alpha_composite(ic, (W // 2 - size // 2, 250 + (260 - size) // 2))
    text_block(c, [("Smartphone How-To", BOLD(104), INK)], W // 2, 560, 0.3, t, INTRO - 0.45, anchor="ma")
    text_block(c, [("Learn your phone by doing", REG(54), SUB)], W // 2, 700, 0.8, t, INTRO - 0.45, anchor="ma")
    return c


def render_hero(sc, t, tg):
    c = background(tg)
    lines = [(sc["title"], BOLD(128), INK), (sc["sub"], REG(60), SUB)]
    y = 330 if "\n" in sc["title"] else 400
    text_block(c, lines, W // 2, y, 0.1, t, HERO - 0.4, anchor="ma")
    return c


def render_phone(sc, t, tg):
    c = background(tg)
    a_in = ease_out(t / 0.5)
    a_out = 1 - ease_in_out((t - (sc["dur"] - 0.4)) / 0.4)
    alpha = a_in * a_out
    raw = scene_raw(sc, t)
    screen = raw.resize((SCR_W, SCR_H), Image.Resampling.LANCZOS)
    draw_phone(c, screen, dy=(1 - a_in) * 120, alpha=alpha)
    if sc.get("call"):
        tin, box = sc["call"]
        callout(c, raw, box, tin, t, a_out)
    return c


def render_outro(t, tg):
    c = background(tg)
    k = ease_out(t / 0.7)
    size = max(1, round(200 * (0.8 + 0.2 * k)))
    ic = icon(size)
    ic.putalpha(ic.getchannel("A").point(lambda v: round(v * k)))
    c.alpha_composite(ic, (W // 2 - size // 2, 170 + (200 - size) // 2))
    text_block(c, [("Smartphone How-To", BOLD(96), INK)], W // 2, 410, 0.2, t, anchor="ma")
    text_block(c, [("Practice the basics of your Android phone", REG(50), SUB)], W // 2, 535, 0.7, t, anchor="ma")
    text_block(c, [("No ads  ·  No account  ·  Works offline", BOLD(44), INK)], W // 2, 650, 1.4, t,
               anchor="ma")
    text_block(c, [("Optional video course at smartphonehowto.com", REG(38), SUB)], W // 2, 830, 2.3, t,
               anchor="ma")
    return c


RENDER = {"intro": lambda sc, t, tg: render_intro(t, tg), "hero": render_hero, "phone": render_phone,
          "outro": lambda sc, t, tg: render_outro(t, tg)}


def frame_at(tg):
    t = tg
    for kind, dur, sc in PARTS:
        if t < dur or kind == "outro":
            return RENDER[kind](sc, t, tg)
        t -= dur


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    n, tg = 0, 0.0
    for kind, dur, sc in PARTS:
        frames = len(sc["frames"]) if kind == "phone" else round(dur * FPS)
        for i in range(frames):
            RENDER[kind](sc, i / FPS, tg + i / FPS).convert("RGB").save(OUT / f"{n:05d}.png", compress_level=1)
            n += 1
        tg += frames / FPS
    print(f"{n} frames, {n / FPS:.1f} s")


if __name__ == "__main__":
    if len(sys.argv) > 3:                       # preview: render.py FRAMES OUT t1 t2 ... (global seconds)
        OUT.mkdir(parents=True, exist_ok=True)
        for ts in map(float, sys.argv[3:]):
            frame_at(ts).convert("RGB").save(OUT / f"preview_{ts:05.2f}.png")
        sys.exit()
    main()
