#!/usr/bin/env python3
"""Stage the redesign art into build/redesign/res/drawable-nodpi/ (checked in).

    python build/redesign/art_stage.py

Sources, both outside the build:
  design/DDesign_handoff_eldritch_companion/prototype/assets/  - the approved prototype
  design/wiki-assets/images/                                   - eldritchhorror.fandom.com

The prototype ships seven of the sixteen Ancient Ones; the rest come from the wiki at the
same dimensions (260x163 hero, 115x115 portrait), so the picker is uniform. Both sets are
fan-wiki material - see the credits line in README.md.

Names are `rd_ao_<slug>` / `rd_ao_<slug>_sm` where slug is Fx.slug() of the English Ancient
One key, so the fx layer can resolve art from the spinner entry alone.
"""
import re
import shutil
import sys
from pathlib import Path

PROTO = Path("design/DDesign_handoff_eldritch_companion/prototype/assets")
WIKI = Path("design/wiki-assets/images")
OUT = Path("build/redesign/res/drawable-nodpi")

# Ancient One key -> wiki file stem (`<stem>.png` hero, `<stem>_small.png` portrait).
AO = {
    "Azathoth": "Azathoth",
    "Yog-Sothoth": "Yog-Sothoth",
    "Shub-Niggurath": "Shub-Niggurath",
    "Cthulhu": "Cthulhu",
    "Yig": "Yig",
    "Rise of the Elder Things": "Elder_Things",
    "Ithaqua": "Ithaqua",
    "Syzygy": "Syzygy",
    "Abhoth": "Abhoth",
    "Nephren-Ka": "Nephren-Ka",
    "Hastur": "Hastur",
    "Hypnos": "Hypnos",
    "Atlach-Nacha": "Atlach-Nacha",
    "Shudde M'ell": "Shudde_Mell",
    "Nyarlathotep": "Nyarlathotep",
    "Antediluvium": "Antediluvium",
}

# Expansion glyph -> the checkbox whose row shows it. Base uses the Elder Sign vector.
EXP = {
    "fl": "forsakenLoreBox",
    "mom": "mountainsOfMadnessBox",
    "sr": "strangeRemnantsBox",
    "utp": "underThePyramidsBox",
    "soc": "signsOfCarcosaBox",
    "td": "theDreamlandsBox",
    "cir": "citiesInRuinBox",
    "mon": "masksOfNyarlathotepBox",
}


def slug(name):
    return re.sub(r"_+", "_", re.sub(r"[^a-z0-9]", "_", name.lower())).strip("_")


def copy(src, name):
    if not src.exists():
        sys.exit(f"missing source: {src}")
    shutil.copyfile(src, OUT / f"{name}.png")


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    for key, stem in AO.items():
        copy(WIKI / f"{stem}.png", f"rd_ao_{slug(key)}")
        copy(WIKI / f"{stem}_small.png", f"rd_ao_{slug(key)}_sm")
    for name in EXP:
        copy(PROTO / "exp" / f"{name}.png", f"rd_exp_{name}")
    print(f"{OUT}: {len(AO) * 2 + len(EXP)} files")


if __name__ == "__main__":
    main()
