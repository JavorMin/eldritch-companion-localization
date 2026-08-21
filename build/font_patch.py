#!/usr/bin/env python3
"""Add Ё (U+0401) and ё (U+0451) to se-caslon-ant.ttf.

Cyrillic Ё/ё are letterform-identical to Latin Ë/ë (E/e + diaeresis), and the font
already contains Ë (U+00CB) and ë (U+00EB). So we map the two Cyrillic codepoints to
the existing dieresis glyphs — correct dots, no new outlines.
"""
import sys
from fontTools.ttLib import TTFont

def patch(src, dst):
    f = TTFont(src)
    cmap = f["cmap"]
    # Find the glyph names currently used for Ë and ë in a Unicode subtable.
    best = cmap.getBestCmap()
    gE = best[0x00CB]   # Edieresis
    ge = best[0x00EB]   # edieresis
    added = 0
    for t in cmap.tables:
        if t.isUnicode():
            t.cmap[0x0401] = gE
            t.cmap[0x0451] = ge
            added += 1
    f.save(dst)
    print(f"mapped U+0401 -> {gE}, U+0451 -> {ge} in {added} cmap subtable(s); saved {dst}")

if __name__ == "__main__":
    patch(sys.argv[1], sys.argv[2])
