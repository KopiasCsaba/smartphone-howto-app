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
PH_X, PH_Y = 1290, (H - PH_H) // 2
TEXT_X = 150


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


def ease_back(t, s=1.7):
    t = clamp(t) - 1
    return t * t * ((s + 1) * t + s) + 1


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


def screen_image(frame, zoom, fy):
    """Crop the frame around vertical focus fy (0..1) at the given zoom, sized to the phone screen."""
    fw, fh = frame.size
    cw, ch = fw / zoom, fh / zoom
    cy = clamp(fy * fh - ch / 2, 0, fh - ch)
    cx = (fw - cw) / 2
    return frame.resize((SCR_W, SCR_H), Image.Resampling.LANCZOS, box=(cx, cy, cx + cw, cy + ch))


def draw_phone(canvas, screen, dx=0, alpha=1.0):
    x, y = PH_X + round(dx), PH_Y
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


def accent(canvas, x, y, t_in, t, t_out=None):
    a = ease_out((t - t_in) / 0.4)
    if t_out is not None:
        a *= 1 - ease_out((t - t_out) / 0.3)
    if a <= 0:
        return
    d = ImageDraw.Draw(canvas)
    d.rounded_rectangle((x, y, x + round(120 * a), y + 10), 5, fill=INK)


# ---------- timeline ----------
# Each scene reads first, then plays: the caption appears while the phone shows a frozen, dimmed
# first frame (LEAD seconds); then the phone brightens and the clip plays at normal speed; the result
# stays on screen at the end. One caption per scene, so there is only one thing to look at at a time.
# segs: (clip, first_frame, last_frame, speed[, extra_hold_frames_on_last])
# call: magnified card (time_in_scene, time_out, region box in 0..1 screen coordinates)
LEAD = 1.5
HOLD = 1.6
L, HF = round(LEAD * 30), round(HOLD * 30)
SCENES = [
    dict(name="tap-wrong", segs=[("tap", 4, 4, 1.0, L - 1), ("tap", 4, 80, 1.0, HF)],
         call=[(LEAD + 1.6, 99, (0.02, 0.77, 0.80, 0.815))],
         caps=[(0.15, "Held too long?", "The app tells you what happened.")]),
    dict(name="tap-right", segs=[("tap", 138, 138, 1.0, L - 1), ("tap", 138, 276, 1.0, HF)],
         call=[(LEAD + 0.35, 99, (0.04, 0.775, 0.96, 0.872))],
         caps=[(0.15, "Try again.", "It counts each good tap.")]),
    dict(name="typing", segs=[("typing", 18, 18, 1.0, L - 1), ("typing", 18, 150, 1.0, HF)],
         call=[(LEAD + 1.1, 99, (0.02, 0.535, 0.98, 0.625))],
         caps=[(0.15, "Practice typing.", "On your phone's own keyboard.")]),
    dict(name="select", segs=[("select", 8, 8, 1.0, L - 1), ("select", 8, 76, 1.0, HF + 15)],
         call=[(LEAD + 2.3, 99, (0.02, 0.79, 0.98, 0.94))],
         caps=[(0.15, "Select a word.", "Then copy and paste it.")]),
    dict(name="icons", segs=[("icons", 16, 16, 1.0, L - 1), ("icons", 16, 190, 1.0, 20)],
         caps=[(0.15, "What does this\nsymbol mean?", "Look it up in the icon guide.")]),
]
INTRO = 3.0
OUTRO = 5.5
XFADE = 0.3


def seg_frames(seg):
    clip, a, b, speed = seg[:4]
    hold = seg[4] if len(seg) > 4 else 0
    n = round((b - a) / speed) + 1
    return [(clip, a + i * speed) for i in range(n)] + [(clip, b)] * hold


for s in SCENES:
    s["frames"] = [f for seg in s["segs"] for f in seg_frames(seg)]
    s["dur"] = len(s["frames"]) / FPS


def zoom_at(keys, t):
    if t <= keys[0][0]:
        return keys[0][1:]
    for (t0, z0, f0), (t1, z1, f1) in zip(keys, keys[1:]):
        if t < t1:
            k = ease_in_out((t - t0) / (t1 - t0))
            return z0 + (z1 - z0) * k, f0 + (f1 - f0) * k
    return keys[-1][1:]


def scene_raw(s, t):
    i = int(clamp(t * FPS, 0, len(s["frames"]) - 1))
    clip, idx = s["frames"][i]
    return clip_frame(clip, round(idx))


def scene_screen(s, t):
    i = int(clamp(t * FPS, 0, len(s["frames"]) - 1))
    clip, idx = s["frames"][i]
    z, fy = zoom_at(s.get("zoom", [(0, 1.0, 0.5)]), t)
    return screen_image(clip_frame(clip, round(idx)), z, fy)


CARD_W = 640


def callout(canvas, frame, box, t_in, t, t_out):
    """Magnified card of a screen region, popping out of the phone."""
    a = ease_out((t - t_in) / 0.35) * (1 - ease_out((t - t_out) / 0.25))
    if a <= 0:
        return
    fw, fh = frame.size
    x0, y0, x1, y1 = box
    region = frame.crop((round(x0 * fw), round(y0 * fh), round(x1 * fw), round(y1 * fh)))
    cw = CARD_W
    ch = round(region.height * cw / region.width)
    k = 0.86 + 0.14 * ease_back((t - t_in) / 0.4)
    cw, ch = max(2, round(cw * k)), max(2, round(ch * k))
    img = region.resize((cw, ch), Image.Resampling.LANCZOS).convert("RGBA")
    pad = 8
    card = Image.new("RGBA", (cw + 2 * pad, ch + 2 * pad), (255, 255, 255, 255))
    card.paste(img, (pad, pad), rounded_mask((cw, ch), 18))
    # position: centred on the region's place on the phone screen, shifted left over the phone edge
    cy = PH_Y + BEZEL + (y0 + y1) / 2 * SCR_H
    cx = PH_X + PH_W / 2 - 150
    px, py = round(cx - card.width / 2), round(cy - card.height / 2)
    layer = Image.new("RGBA", (W, H))
    sh = Image.new("RGBA", (card.width + 120, card.height + 120))
    ImageDraw.Draw(sh).rounded_rectangle((60, 75, 60 + card.width, 75 + card.height), 26, fill=(70, 20, 0, 140))
    layer.alpha_composite(sh.filter(ImageFilter.GaussianBlur(22)), (px - 60, py - 60))
    layer.paste(card, (px, py), rounded_mask(card.size, 26))
    if a < 1:
        layer.putalpha(layer.getchannel("A").point(lambda v: round(v * a)))
    canvas.alpha_composite(layer)


def brand(canvas, a):
    if a <= 0:
        return
    layer = Image.new("RGBA", (W, H))
    layer.alpha_composite(icon(64), (TEXT_X, 70))
    ImageDraw.Draw(layer).text((TEXT_X + 84, 102), "Smartphone How-To", font=BOLD(34), fill=INK, anchor="lm")
    layer.putalpha(layer.getchannel("A").point(lambda v: round(v * a)))
    canvas.alpha_composite(layer)


def render_intro(t):
    c = background(t)
    out = 1 - ease_out((t - (INTRO - 0.4)) / 0.4)
    k = ease_back(t / 0.6)
    size = max(1, round(260 * (0.6 + 0.4 * k)))
    ic = icon(size)
    if out < 1:
        ic.putalpha(ic.getchannel("A").point(lambda v: round(v * out)))
    c.alpha_composite(ic, (W // 2 - size // 2, 250 + (260 - size) // 2))
    text_block(c, [("Smartphone How-To", BOLD(104), INK)], W // 2, 560, 0.3, t, INTRO - 0.4, anchor="ma")
    text_block(c, [("Learn your phone by doing", REG(54), SUB)], W // 2, 700, 0.8, t, INTRO - 0.4, anchor="ma")
    return c


def render_scene(si, t, t_global):
    s = SCENES[si]
    c = background(t_global)
    brand(c, ease_out((t_global - INTRO + 0.2) / 0.5))
    screen = scene_screen(s, t)
    if t < XFADE and si > 0:                       # crossfade from the previous scene's last frame
        prev = SCENES[si - 1]
        screen = Image.blend(scene_screen(prev, prev["dur"] - 1 / FPS), screen, ease_in_out(t / XFADE))
    dim = 1 - ease_in_out((t - LEAD + 0.15) / 0.35)
    if dim > 0:
        screen = Image.blend(screen, Image.new("RGB", screen.size, (24, 12, 4)), 0.42 * dim)
    dx = 0
    if si == 0:
        dx = (1 - ease_out(t / 0.7)) * 700
    if si == len(SCENES) - 1:
        dx = ease_in_out((t - (s["dur"] - 0.5)) / 0.5) * 800
    draw_phone(c, screen, dx)
    if s.get("call"):
        raw = scene_raw(s, t)
        for tin, tout, box in s["call"]:
            callout(c, raw, box, tin, t, min(tout, s["dur"] - 0.15))
    caps = s["caps"]
    for j, (tin, head, sub) in enumerate(caps):
        tout = caps[j + 1][0] - 0.25 if j + 1 < len(caps) else s["dur"] - 0.12
        lines = [(head, BOLD(92), INK)] + ([(sub, REG(46), SUB)] if sub else [])
        accent(c, TEXT_X, 330, tin, t, tout)
        text_block(c, lines, TEXT_X, 375, tin, t, tout)
    return c


def render_outro(t):
    c = background(t + 100)
    k = ease_back(t / 0.6)
    size = max(1, round(200 * (0.6 + 0.4 * k)))
    c.alpha_composite(icon(size), (W // 2 - size // 2, 170 + (200 - size) // 2))
    text_block(c, [("Smartphone How-To", BOLD(96), INK)], W // 2, 410, 0.2, t, anchor="ma")
    text_block(c, [("Practice the basics of your Android phone", REG(50), SUB)], W // 2, 535, 0.7, t, anchor="ma")
    text_block(c, [("No ads  ·  No account  ·  Works offline", BOLD(44), INK)], W // 2, 650, 1.4, t,
               anchor="ma")
    text_block(c, [("Optional video course at smartphonehowto.com", REG(38), SUB)], W // 2, 830, 2.3, t,
               anchor="ma")
    return c


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    n = 0
    total = INTRO + sum(s["dur"] for s in SCENES) + OUTRO
    for i in range(round(INTRO * FPS)):
        render_intro(i / FPS).convert("RGB").save(OUT / f"{n:05d}.png", compress_level=1)
        n += 1
    t0 = INTRO
    for si, s in enumerate(SCENES):
        for i in range(len(s["frames"])):
            render_scene(si, i / FPS, t0 + i / FPS).convert("RGB").save(OUT / f"{n:05d}.png", compress_level=1)
            n += 1
        t0 += s["dur"]
    for i in range(round(OUTRO * FPS)):
        render_outro(i / FPS).convert("RGB").save(OUT / f"{n:05d}.png", compress_level=1)
        n += 1
    print(f"{n} frames, {n / FPS:.1f} s (planned {total:.1f} s)")


if __name__ == "__main__":
    if len(sys.argv) > 3:                       # preview: render.py FRAMES OUT t1 t2 ... (global seconds)
        OUT.mkdir(parents=True, exist_ok=True)
        for ts in map(float, sys.argv[3:]):
            if ts < INTRO:
                im = render_intro(ts)
            else:
                t, im = ts - INTRO, None
                for si, s in enumerate(SCENES):
                    if t < s["dur"]:
                        im = render_scene(si, t, ts)
                        break
                    t -= s["dur"]
                if im is None:
                    im = render_outro(t)
            im.convert("RGB").save(OUT / f"preview_{ts:05.2f}.png")
        sys.exit()
    main()
