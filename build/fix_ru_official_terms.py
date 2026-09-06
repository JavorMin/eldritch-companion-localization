#!/usr/bin/env python3
"""Correct the Russian game terms against the published Hobby World edition.

Round 4 applied `glossary_ru.json` wholesale to the RU card batches, which
propagated five terms that do not match «Древний ужас», the official Russian
edition. Sources, all Hobby World PDFs:

  Справочник (rules reference), alphabetical index, "см. Подтипы" entries:
      Безделушка · Вещь · Волшебная · Оружие · Ритуал · Союзник · Услуга · Чары
    -> Item = вещь (not «предмет»), Glamour = чары (not «гламур»),
       Magical = волшебная (not «магический»).
  «Под пирамидами» / «Хребты безумия»: "активы-задачи", "активами-задачами"
    -> Task = задача (not «задание»).
  «Под пирамидами»: "на карте состояния с подтипом напасть или дар"
    -> Bane = напасть (confirms round 4), Boon = дар (not «благо»).

Confirmed correct and left alone: союзник, оружие, безделушка, услуга, ритуал,
персонаж, безумие ("возьмите состояние-безумие", Справочник), напасть, талант
("состояния-таланты", «Мир грёз»).

The batches carry these terms in ALL CAPS as standalone tokens, so the remap is
a whole-word uppercase substitution. It covers both the tokens round 4 wrote and
the ones that were already Cyrillic before it.

Idempotent: a batch already carrying the official terms is left alone.

Usage (from build/):
  python fix_ru_official_terms.py           # rewrite batches/batch_*.ru.json
  python fix_ru_official_terms.py --check   # report only
Then: python gen_terms_off.py --all-ru && python validate_variants.py <cards.xml>
"""
import json, glob, re, sys, os

HERE = os.path.dirname(os.path.abspath(__file__))

# old (round-4 / pre-existing) -> official Hobby World term
REMAP = {
    "ПРЕДМЕТ":    "ВЕЩЬ",
    "ГЛАМУР":     "ЧАРЫ",
    "МАГИЧЕСКИЙ": "ВОЛШЕБНАЯ",
    "ЗАДАНИЕ":    "ЗАДАЧА",
    "БЛАГО":      "ДАР",
}
# and the glossary entries they came from
GLOSSARY_FIX = {
    "card_types": {"ITEM": "ВЕЩЬ", "GLAMOUR": "ЧАРЫ",
                   "MAGICAL": "ВОЛШЕБНАЯ", "TASK": "ЗАДАЧА"},
    "conditions": {"BOON": "ДАР"},
}


def main():
    check_only = "--check" in sys.argv
    rx = re.compile(r"\b(" + "|".join(sorted(REMAP, key=len, reverse=True)) + r")\b")

    total = changed = 0
    for path in sorted(glob.glob(os.path.join(HERE, "batches", "batch_*.ru.json"))):
        if ".off." in os.path.basename(path):
            continue
        data = json.load(open(path, encoding="utf-8"))
        hits = 0
        for k, v in data.items():
            new, n = rx.subn(lambda m: REMAP[m.group(1)], v)
            hits += n
            data[k] = new
        if not hits:
            continue
        total += hits
        changed += 1
        if check_only:
            print(f"  {os.path.basename(path)}: {hits} term(s) to correct")
            continue
        with open(path, "w", encoding="utf-8", newline="\n") as f:
            items = list(data.items())
            f.write("{\n")
            for i, (k, v) in enumerate(items):
                comma = "," if i < len(items) - 1 else ""
                f.write(f'"{k}": {json.dumps(v, ensure_ascii=False)}{comma}\n')
            f.write("}\n")
        print(f"  OK {os.path.basename(path)}: {hits} term(s)")

    if not check_only:
        gp = os.path.join(HERE, "glossary_ru.json")
        g = json.load(open(gp, encoding="utf-8"))
        for section, fixes in GLOSSARY_FIX.items():
            g[section].update(fixes)
        json.dump(g, open(gp, "w", encoding="utf-8", newline="\n"),
                  ensure_ascii=False, indent=2)
        open(gp, "a", encoding="utf-8", newline="\n").write("\n")
        print("  OK glossary_ru.json")

    verb = "would correct" if check_only else "corrected"
    print(f"{verb} {total} term(s) across {changed} batch file(s)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
