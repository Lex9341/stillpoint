"""Captioned Play screenshots and feature graphics from store/raw.

1. flutter test test/store --tags store --run-skipped --update-goldens
2. python3 store/make_store_assets.py
   -> store/screenshots/<play-lang>/<n>.png (1080x1920)
      store/feature/<play-lang>.png (1024x500)
      store/contact_sheet.png
"""
import os
import sys

from PIL import Image, ImageDraw, ImageFilter, ImageFont

sys.path.insert(0, os.path.dirname(__file__))
from listing import L, PLAY  # noqa: E402

HERE = os.path.dirname(os.path.abspath(__file__))
RAW = os.path.join(HERE, "raw")
FLUTTER = os.environ.get("FLUTTER_ROOT", os.path.expanduser("~/flutter"))
ROBOTO = f"{FLUTTER}/bin/cache/artifacts/material_fonts/Roboto-Bold.ttf"
ROBOTO_MED = f"{FLUTTER}/bin/cache/artifacts/material_fonts/Roboto-Medium.ttf"
DEVA = "/usr/share/fonts/noto/NotoSansDevanagari-Bold.ttf"
CJK = os.path.expanduser("~/.local/share/fonts/NotoSansCJK/NotoSansCJK-Regular.ttc")

BG_TOP, BG_BOTTOM = (12, 13, 10), (26, 30, 16)
LIME = (204, 255, 51)
WHITE = (244, 246, 236)
# Store order (design report 2026-12-10): flip, strict, all timer modes,
# stats, VIP without a subscription (year heatmap), daily goal, sounds.
ORDER = [1, 2, 6, 4, 5, 3, 7]


def font(loc, size, medium=False):
    if loc == "hi":
        return ImageFont.truetype(DEVA, size)
    if loc == "zh":
        return ImageFont.truetype(CJK, size, index=2)  # Simplified Chinese
    return ImageFont.truetype(ROBOTO_MED if medium else ROBOTO, size)


def background(w, h):
    img = Image.new("RGB", (w, h))
    px = ImageDraw.Draw(img)
    for y in range(h):
        t = y / (h - 1)
        px.line([(0, y), (w, y)], fill=tuple(
            int(a + (b - a) * t) for a, b in zip(BG_TOP, BG_BOTTOM)))
    glow = Image.new("L", (w, h), 0)
    ImageDraw.Draw(glow).ellipse((w * 0.15, -h * 0.25, w * 0.85, h * 0.3), fill=70)
    glow = glow.filter(ImageFilter.GaussianBlur(w // 6))
    img.paste(Image.new("RGB", (w, h), (90, 110, 20)), mask=glow)
    return img


def wrap(draw, text, fnt, width, cjk):
    units = list(text) if cjk else text.split(" ")
    lines, cur = [], ""
    for u in units:
        trial = cur + u if cjk else (cur + " " + u).strip()
        if draw.textlength(trial, font=fnt) <= width or not cur:
            cur = trial
        else:
            lines.append(cur)
            cur = u
    lines.append(cur)
    return lines


def rounded(img, radius):
    mask = Image.new("L", img.size, 0)
    ImageDraw.Draw(mask).rounded_rectangle((0, 0, *img.size), radius, fill=255)
    out = Image.new("RGBA", img.size)
    out.paste(img, mask=mask)
    return out


def phone(shot, width):
    s = shot.convert("RGB").resize((width, int(shot.height * width / shot.width)), Image.LANCZOS)
    framed = Image.new("RGBA", (s.width + 16, s.height + 16), (0, 0, 0, 0))
    ImageDraw.Draw(framed).rounded_rectangle(
        (0, 0, framed.width - 1, framed.height - 1), 52, fill=(46, 51, 32))
    framed.alpha_composite(rounded(s, 44), (8, 8))
    return framed


def shadowed(canvas, layer, xy):
    shadow = Image.new("RGBA", canvas.size, (0, 0, 0, 0))
    a = layer.split()[3].point(lambda v: 150 if v else 0)
    shadow.paste((0, 0, 0, 255), (xy[0], xy[1] + 24), a)
    canvas.alpha_composite(shadow.filter(ImageFilter.GaussianBlur(30)))
    canvas.alpha_composite(layer, xy)


def screenshot(loc, n, caption):
    W, H = 1080, 1920
    canvas = background(W, H).convert("RGBA")
    d = ImageDraw.Draw(canvas)
    cjk = loc == "zh"
    size = 74
    while True:
        fnt = font(loc, size)
        lines = wrap(d, caption, fnt, W - 150, cjk)
        if len(lines) <= 2 or size <= 52:
            break
        size -= 4
    line_h = int(size * 1.25)
    top = 150 + (2 - len(lines)) * line_h // 2
    d.rounded_rectangle((W // 2 - 40, top - 56, W // 2 + 40, top - 46), 5, fill=LIME)
    for i, line in enumerate(lines):
        d.text((W // 2, top + i * line_h), line, font=fnt, fill=WHITE, anchor="ma")
    shot = Image.open(os.path.join(RAW, loc, f"{n}.png"))
    framed = phone(shot, 790)
    shadowed(canvas, framed, ((W - framed.width) // 2, 440))
    return canvas.convert("RGB")


def feature(loc):
    W, H = 1024, 500
    canvas = background(W, H).convert("RGBA")
    d = ImageDraw.Draw(canvas)
    icon = Image.open(os.path.join(HERE, "brand", "icon_1024.png")).convert("RGBA")
    icon = rounded(icon.resize((96, 96), Image.LANCZOS), 22)
    canvas.alpha_composite(icon, (76, 150))
    d.text((192, 230), "Stillpoint", font=font("en", 80), fill=WHITE, anchor="ls")
    tag_font = font(loc, 34, medium=True)
    for i, line in enumerate(wrap(d, L[loc]["tagline"], tag_font, 440, loc == "zh")[:2]):
        d.text((80, 290 + i * 46), line, font=tag_font, fill=LIME)
    shot = Image.open(os.path.join(RAW, loc, "1.png"))
    framed = phone(shot, 300).rotate(-8, resample=Image.BICUBIC, expand=True)
    shadowed(canvas, framed, (W - framed.width - 70, 40))
    return canvas.convert("RGB")


def main():
    sheet_rows = []
    for loc, play in PLAY.items():
        folder = os.path.join(HERE, "screenshots", play)
        os.makedirs(folder, exist_ok=True)
        row = []
        for i, n in enumerate(ORDER):
            img = screenshot(loc, n, L[loc]["captions"][n - 1])
            img.save(os.path.join(folder, f"{i + 1}.png"), optimize=True)
            row.append(img.resize((216, 384), Image.LANCZOS))
        os.makedirs(os.path.join(HERE, "feature"), exist_ok=True)
        fg = feature(loc)
        fg.save(os.path.join(HERE, "feature", f"{play}.png"), optimize=True)
        row.append(fg.resize((360, 176), Image.LANCZOS))
        sheet_rows.append(row)
        print(play, "ok")
    sheet = Image.new("RGB", (7 * 222 + 370, len(sheet_rows) * 392), (60, 60, 60))
    for r, row in enumerate(sheet_rows):
        for c, img in enumerate(row):
            sheet.paste(img, (c * 222 + 3, r * 392 + 4))
    sheet.save(os.path.join(HERE, "contact_sheet.png"))


if __name__ == "__main__":
    main()
