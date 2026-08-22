"""Recolor the Bulgarian launcher icon's star to light green via HSV hue-shift.

Ticket 02: make the BG build's icon visually distinct from the red RU build and
the blue EN build. We rotate the hue of the SATURATED star pixels to the target
green's hue while preserving each pixel's value (shading), saturation, and alpha
(anti-aliasing). No flat-fill.

NOTE: the ticket calls the star "red", but the work_bg icon actually ships the
original BLUE star (hue ~235); RU is the red one. Either way we detect the star
by saturation+opacity (the colored pixels, not white/gray/transparent), so this
works regardless of the source hue.

TARGET_HEX is the knob: on-device the shade may look off vs. this flat swatch
(Android may apply its own icon shading) -- eyeball it and re-run if needed.
"""

import colorsys
import numpy as np
from PIL import Image

TARGET_HEX = "#8BC34A"  # light green for BG; tune here or pass --color
WORK_DIR = "work_bg"    # pass --work-dir to target a different tree

DENSITIES = ["mdpi", "hdpi", "xhdpi", "xxhdpi"]

# A pixel is "star" (colored) if it's opaque enough and saturated enough to have
# a real hue. White/gray fill (sat~0) and transparent px are left untouched.
ALPHA_MIN = 10
SAT_MIN = 0.20


def target_hue(hex_color=TARGET_HEX):
    h = hex_color.lstrip("#")
    r, g, b = (int(h[i:i + 2], 16) / 255 for i in (0, 2, 4))
    return colorsys.rgb_to_hsv(r, g, b)[0]  # 0..1


def recolor(path, tgt_h):
    im = Image.open(path).convert("RGBA")
    arr = np.asarray(im).astype(np.float64) / 255.0
    rgb, alpha = arr[..., :3], arr[..., 3]

    mx = rgb.max(axis=-1)
    mn = rgb.min(axis=-1)
    diff = mx - mn
    val = mx
    sat = np.where(mx > 0, diff / np.where(mx > 0, mx, 1), 0.0)

    star = (alpha > ALPHA_MIN / 255.0) & (sat > SAT_MIN)

    # Rebuild the star pixels at the target hue, keeping their S and V (shading).
    hsv_to_rgb = np.vectorize(colorsys.hsv_to_rgb)
    r, g, b = hsv_to_rgb(np.full(sat.shape, tgt_h), sat, val)
    new_rgb = np.stack([r, g, b], axis=-1)

    out = arr.copy()
    out[..., :3] = np.where(star[..., None], new_rgb, rgb)  # alpha untouched

    before_mean = (rgb[star].mean(axis=0) * 255) if star.any() else None
    after_mean = (out[..., :3][star].mean(axis=0) * 255) if star.any() else None

    Image.fromarray((out * 255).round().astype(np.uint8), "RGBA").save(path)
    return int(star.sum()), before_mean, after_mean


def main():
    import argparse
    ap = argparse.ArgumentParser()
    ap.add_argument("--color", default=TARGET_HEX, help="target hex color e.g. #BF00FF")
    ap.add_argument("--work-dir", default=WORK_DIR, help="decompile tree root e.g. work_merged")
    args = ap.parse_args()
    color = args.color
    path_tmpl = f"{args.work_dir}/res/drawable-{{d}}/ic_launcher.png"
    tgt_h = target_hue(color)
    print(f"target {color} hue={tgt_h*360:.0f} deg  work-dir={args.work_dir}\n")
    for d in DENSITIES:
        p = path_tmpl.format(d=d)
        n, before, after = recolor(p, tgt_h)
        b = "-" if before is None else f"[{before[0]:.0f} {before[1]:.0f} {before[2]:.0f}]"
        a = "-" if after is None else f"[{after[0]:.0f} {after[1]:.0f} {after[2]:.0f}]"
        print(f"{d:7s} recolored {n:5d} px  star mean RGB before {b} -> after {a}")


if __name__ == "__main__":
    main()
