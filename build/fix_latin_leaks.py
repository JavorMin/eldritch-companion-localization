#!/usr/bin/env python3
"""One-shot fix for the 112 leftover-Latin leaks in the BG cards.

Every leak is a card/location/status/artifact name BG left in English while the
Russian build (the oracle) renders it in Cyrillic. Fix = deterministic ordered
phrase replacement, applied ONLY to the flagged keys, then re-validate.
Ordered longest-first so multi-word names win over their fragments."""
import json, os, re, sys
from collections import defaultdict
import cards_pipeline as P

# (English-as-it-appears-in-BG, Bulgarian). Longest first.
REPLACEMENTS = [
    ("Flute of the Outer Gods", "Флейта на Външните Богове"),
    ("Great Wall of China", "Великата Китайска стена"),
    ("Milk of Shub-Niggurath", "Мляко на Шуб-Нигурат"),
    ("Lost in Time and Space", "Изгубен във времето и пространството"),
    ("Sword of Y'ha-talla", "Меч на Й'ха-тала"),
    ("De Vermis Mysteriis", "Де Вермис Мистериис"),
    ("Crux of Cykranosh", "Кръст на Цикранош"),
    ("The King in Yellow", "Кралят в жълто"),
    ("Cultes des Goules", "Култове на гулите"),
    ("Cultes de Goules", "Култове на гулите"),
    ("Mi-go Braincase", "Мозъчна кутия на Ми-го"),
    ("The Hidden Pearl", "Скритата перла"),
    ("Plateau of Leng", "Платото на Ленг"),
    ("Unknown Kadath", "Незнайният Кадат"),
    ("The Underworld", "Подземният свят"),
    ("Lost Carcosa", "Изгубената Каркоза"),
    ("Dragon Idol", "Идол на Дракона"),
    ("Mystic Ruins", "Мистични руини"),
    ("Moai Statues", "Статуи Моаи"),
    ("Chichen Itza", "Чичен Ица"),
    ("Dylath-Leen", "Дилат-Лийн"),
    ("Leng Spider", "Ленгски паяк"),
    ("T'tka Halot", "Т'тка Халот"),
    ("Pallid Mask", "Бледата маска"),
    ("El Caracol", "Ел Caracol"),          # Caracol stays Latin (whitelisted, as in RU)
    ("Necronomicon", "Некрономикон"),
    ("Eldritch", "Елдрич"),
    ("Stonehenge", "Стоунхендж"),
    ("Celephaïs", "Селефаис"),
    ("Shanghai", "Шанхай"),
    ("Wilderness", "Пустош"),
    ("The Future", "Бъдещето"),
    ("The Abyss", "Бездната"),
    ("Dark Pact", "Тъмен Пакт"),
    ("Hallucinations", "Халюцинации"),
    ("Paranoia", "Параноя"),
    ("Detained", "Задържан"),
    ("Delayed", "Забавен"),
    ("Blessed", "Благословен"),
    ("Cursed", "Прокълнат"),
    ("Amnesia", "Амнезия"),
    ("R'lyeh", "Р'лайх"),
    ("Ulthar", "Ултар"),
    ("London", "Лондон"),
    ("Injury", "INJURY"),                  # all-caps keyword convention, as elsewhere in build
    ("Debt", "Дълг"),
    ("Deal", "Сделка"),
    ("City", "Град"),
    ("Sea", "Море"),
]

# Hidden Latin letter inside an otherwise-Cyrillic word (Latin 'a' in "прониквaнето").
SPECIAL = {"1987": [("прониквaнето", "проникването")]}

def apply(val, key):
    for en, bg in REPLACEMENTS:
        val = val.replace(en, bg)
    for en, bg in SPECIAL.get(key, []):
        val = val.replace(en, bg)
    return val

def main():
    leaks = json.load(open(".scratch_leaks.json", encoding="utf-8"))
    by_batch = defaultdict(list)
    for lk in leaks:
        by_batch[lk["b"]].append(str(lk["i"]))

    still = []
    for batch, keys in sorted(by_batch.items()):
        path = f"batches/{batch}.bg.json"
        d = json.load(open(path, encoding="utf-8"))
        for k in keys:
            d[k] = apply(d[k], k)
            if P.prose_latin_hits(d[k]):
                still.append((batch, k, P.prose_latin_hits(d[k])))
        json.dump(d, open(path, "w", encoding="utf-8"), ensure_ascii=False, indent=0)
        print(f"{batch}: rewrote {len(keys)} keys")

    if still:
        print(f"\nSTILL LEAKING ({len(still)}):")
        for b, k, h in still:
            print(f"  {b} {k}: {h}")
        return 1
    print("\nAll flagged keys clean.")
    return 0

if __name__ == "__main__":
    sys.exit(main())
