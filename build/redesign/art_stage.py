#!/usr/bin/env python3
"""Stage the redesign art into build/redesign/res/drawable-nodpi/ (checked in).

    python build/redesign/art_stage.py

Sources, kept out of git (154 MB) - only the staged output in res/ is committed:
  build/redesign/source/DDesign_handoff_eldritch_companion/prototype/assets/  - the approved prototype
  build/redesign/source/wiki-assets/images/                                   - eldritchhorror.fandom.com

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

PROTO = Path("build/redesign/source/DDesign_handoff_eldritch_companion/prototype/assets")
WIKI = Path("build/redesign/source/wiki-assets/images")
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

# Deck tile art: `rd_deck_<key>` from the prototype's encounter-back scans. Antarctica West
# uses the mountain back and East the outpost back; the Special decks reuse the general back.
DECK = ("americas", "europe", "asia", "general", "gate", "research", "expedition",
        "mystic-ruins", "dream-quest", "disaster", "devastation",
        "mountain", "outpost", "africa", "egypt", "dreamlands", "ant-research")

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

# Round location tokens, `rd_map_<slug>`. The prototype ships the Base-game spaces and the six
# expedition locations; the expansion stations are the same tokens off the wiki at 115px.
MAP_PROTO = ("amazon", "antarctica", "arkham", "buenos-aires", "city", "heart-of-africa",
             "himalayas", "istanbul", "london", "pyramids", "rome", "san-francisco", "sea",
             "shanghai", "sydney", "tokyo", "tunguska", "wilderness")

# map slug -> wiki file stem (`<stem>_small.png`). Slugged by hand: Celephaïs is not ASCII.
MAP_WIKI = {
    "snowy_mountains": "Snowy_Mountains",
    "city_of_the_elder_things": "City_of_the_Elder_Things",
    "plateau_of_leng": "Plateau_of_Leng",
    "miskatonic_outpost": "Miskatonic_Outpost",
    "lake_camp": "Lake_Camp",
    "frozen_waste": "Frozen_Waste",
    "the_sahara_desert": "The_Sahara_Desert",
    "tel_el_amarna": "Tel_el-Amarna",
    "the_nile_river": "The_Nile_River",
    "alexandria": "Alexandria",
    "the_bent_pyramid": "The_Bent_Pyramid",
    "cairo": "Cairo",
    "celephais": "Celephaïs",
    "ulthar": "Ulthar",
    "dylath_leen": "Dylath-Leen",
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
    for name in DECK:
        copy(PROTO / "deck" / f"{name}.png", f"rd_deck_{slug(name)}")
    copy(PROTO / "gate-token.png", "rd_token_gate")
    copy(PROTO / "expedition-token.png", "rd_token_expedition")
    for name in MAP_PROTO:
        copy(PROTO / "map" / f"{name}.png", f"rd_map_{slug(name)}")
    for name, stem in MAP_WIKI.items():
        copy(WIKI / f"{stem}_small.png", f"rd_map_{name}")
    # The card page's parchment and the Expedition screen's world map, jpgs like the
    # prototype's - both are photographic textures.
    shutil.copyfile(PROTO / "location-bg.jpg", OUT / "rd_paper.jpg")
    shutil.copyfile(PROTO / "world-map.jpg", OUT / "rd_world_map.jpg")
    print(f"{OUT}: {len(AO) * 2 + len(EXP) + len(DECK) + len(MAP_PROTO) + len(MAP_WIKI) + 4}"
          " files")


if __name__ == "__main__":
    main()
