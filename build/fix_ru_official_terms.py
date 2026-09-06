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

Run it after the ticket-03 UI-localisation step, which writes the original
values-ru/strings.xml this corrects.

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


# Expansion, prelude and deity names shown in the Setup UI. None of these
# appear in card text except Nyarlathotep, whose 9 prose mentions are covered by
# PROSE_REMAP below.
#   «Забытые тайны»        hobbygames.ru/drevnij-uzhas-zabitie-tajni
#                          («Забытые знания» is the Ukrainian-market title)
#   «Знамения Каркозы»     rulebook title; quoted in «Мир грёз»
#   «Мир грёз»             rulebook title, used throughout that book
#   «Поле Мира грёз»       "Поле Мира грёз используется, только если..."
#   «Маски Ньярлатхотепа»  hobbygames.ru/drevnij-uzhas-maski-njarlathotepa
#   «Парад светил»         «Таинственные руины»: the prelude gating Mystic Ruins
#   карта прелюдии         every expansion book says "карта прелюдии", not пролога
STRINGS_RU = {
    "setup_forsaken_lore":        ("Забытые знания", "Забытые тайны"),
    "setup_signs_of_carcosa":     ("Знаки Каркозы", "Знамения Каркозы"),
    "setup_the_dreamlands":       ("Мир снов", "Мир грёз"),
    "setup_dreamlands_board":     ("Поле Мира снов", "Поле Мира грёз"),
    "setup_masks_of_nyarlathotep":("Маски Ньярлатотепа", "Маски Ньярлатхотепа"),
    "setup_cosmic_alignment":     ("Космическое выравнивание — карта пролога",
                                   "Парад светил — карта прелюдии"),
    # The Russian name of the Litany of Secrets prelude is not in any rulebook
    # Hobby World publishes as a PDF; only the "карта пролога" wording is fixed.
    "setup_litany_of_secrets":    ("Литания тайн — карта пролога",
                                   "Литания тайн — карта прелюдии"),
}

# Prose spelling inside card text.
PROSE_REMAP = {"Ньярлатотеп": "Ньярлатхотеп"}

# The five skill names. Справочник: "На листе каждого сыщика указаны пять
# навыков: знания ([), общение (]), внимание (|), сила (}) и воля ({)". These
# are the bracket tokens the glossary star toggles, so the glossary entry and
# the tokens baked into the terms-on batches have to move together; the
# terms-off batches are regenerated from them afterwards.
# Reckoning stays РАСПЛАТА ("Расплата", Справочник index). Strength and Will
# already matched.
SKILL_REMAP = {
    "НАБЛЮДАТЕЛЬНОСТЬ": "ВНИМАНИЕ",   # Observation
    "ВЛИЯНИЕ":          "ОБЩЕНИЕ",    # Influence
    "ЗНАНИЕ":           "ЗНАНИЯ",     # Lore - the edition uses the plural
}
GLOSSARY_FIX["skill_words"] = {
    "OBSERVATION": "ВНИМАНИЕ",
    "INFLUENCE":   "ОБЩЕНИЕ",
    "LORE":        "ЗНАНИЯ",
}


def fix_strings(work):
    p = os.path.join(work, "res/values-ru/strings.xml")
    t = open(p, encoding="utf-8").read()
    changed = 0
    for name, (old, new) in STRINGS_RU.items():
        old_line = f'<string name="{name}">{old}</string>'
        new_line = f'<string name="{name}">{new}</string>'
        if new_line in t:
            continue
        if old_line not in t:
            print(f"  !! {name}: neither old nor new value present, skipped")
            continue
        t = t.replace(old_line, new_line)
        changed += 1
    open(p, "w", encoding="utf-8", newline="").write(t)
    print(f"  OK res/values-ru/strings.xml: {changed} name(s)")


def main():
    check_only = "--check" in sys.argv
    rx = re.compile(r"\b(" + "|".join(sorted(REMAP, key=len, reverse=True)) + r")\b")
    prose_rx = re.compile("|".join(sorted(PROSE_REMAP, key=len, reverse=True)))
    skill_rx = re.compile(r"\b(" + "|".join(sorted(SKILL_REMAP, key=len, reverse=True)) + r")\b")

    total = changed = 0
    for path in sorted(glob.glob(os.path.join(HERE, "batches", "batch_*.ru.json"))):
        if ".off." in os.path.basename(path):
            continue
        data = json.load(open(path, encoding="utf-8"))
        hits = 0
        for k, v in data.items():
            v, n = rx.subn(lambda m: REMAP[m.group(1)], v)
            hits += n
            v, n = prose_rx.subn(lambda m: PROSE_REMAP[m.group(0)], v)
            hits += n
            v, n = skill_rx.subn(lambda m: SKILL_REMAP[m.group(1)], v)
            hits += n
            data[k] = v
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
        g["ancient_ones_prose"]["Nyarlathotep"] = "Ньярлатхотеп"
        # «Хребты безумия»: "если Древним выбрано возрождение Старцев"
        g["ancient_ones_prose"]["Rise of the Elder Things"] = "Возрождение Старцев"
        json.dump(g, open(gp, "w", encoding="utf-8", newline="\n"),
                  ensure_ascii=False, indent=2)
        open(gp, "a", encoding="utf-8", newline="\n").write("\n")
        print("  OK glossary_ru.json")
        fix_strings(os.path.join(HERE, "..", "work_merged"))

    verb = "would correct" if check_only else "corrected"
    print(f"{verb} {total} term(s) across {changed} batch file(s)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
