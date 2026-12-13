#!/usr/bin/env python3
"""Deterministic UI + smali translation edits on a pristine work/ tree.
Every replacement asserts an expected occurrence count so a miss is caught.
Cyrillic in smali is written as \\uXXXX escapes (safest for baksmali assembly)."""
import sys, glob, os

WORK = sys.argv[1] if len(sys.argv) > 1 else "../work"

def uesc(s):
    out = []
    for ch in s:
        out.append(ch if ord(ch) < 128 else f"\\u{ord(ch):04x}")
    return "".join(out)

def edit(path, pairs, required=True):
    if not os.path.exists(path):
        print(f"  SKIP (absent): {path}"); return
    t = open(path, encoding="utf-8").read()
    for old, new, n in pairs:
        c = t.count(old)
        if c != n:
            raise SystemExit(f"!! {os.path.basename(path)}: expected {n}x  {old!r}  found {c}")
        t = t.replace(old, new)
    open(path, "w", encoding="utf-8", newline="").write(t)
    print(f"  OK {os.path.relpath(path, WORK)}  ({len(pairs)} edits)")

# ---- A. strings.xml ----
edit(f"{WORK}/res/values/strings.xml", [
    (">Discard Card<", ">Сбросить карту<", 1),
    (">Shuffle Deck<", ">Перемешать колоду<", 1),
    (">Remove Card<", ">Убрать карту<", 1),
    (">End Game<", ">Завершить игру<", 1),
    (">Remove Expedition<", ">Убрать экспедицию<", 1),
    (">Region<", ">Регион<", 1),
])

# ---- B/C/D. layouts (both default + -large variants) ----
LAYOUT_SETUP = [
    ('"Select Expansions"', '"Выберите дополнения"', 1),
    ('"Base"', '"Базовая игра"', 1),
    ('"Forsaken Lore"', '"Забытые знания"', 1),
    ('"Mountains of Madness"', '"Хребты безумия"', 1),
    ('"Antarctica"', '"Антарктида"', 1),
    ('"Strange Remnants"', '"Загадочные руины"', 1),
    ('"Cosmic Alignment - Prelude Card"', '"Космическое выравнивание — карта пролога"', 1),
    ('"Under the Pyramids"', '"Под пирамидами"', 1),
    ('"Egypt"', '"Египет"', 1),
    ('"Litany of Secrets - Prelude Card"', '"Литания тайн — карта пролога"', 1),
    ('"Signs of Carcosa"', '"Знаки Каркозы"', 1),
    ('"The Dreamlands"', '"Мир снов"', 1),
    ('"Dreamlands Board"', '"Поле Мира снов"', 1),
    ('"Cities in Ruin"', '"Города в руинах"', 1),
    ('"Masks of Nyarlathotep"', '"Маски Ньярлатотепа"', 1),
    ('"Select Ancient One"', '"Выберите Древнего"', 1),
    ('"Start"', '"Начать"', 1),
    ('"Continue"', '"Продолжить"', 1),
]
LAYOUT_MAIN = [
    ('"Arkham - San Francisco - Buenos Aires"', '"Аркхэм — Сан-Франциско — Буэнос-Айрес"', 1),
    ('"London - Rome - Istanbul"', '"Лондон — Рим — Стамбул"', 1),
    ('"Shanghai - Tokyo - Sydney"', '"Шанхай — Токио — Сидней"', 1),
    ('"City of the Elder Things - Plateau of Leng - Snowy Mountains"',
     '"Город Старцев — Плато Ленг — Снежные горы"', 1),
    ('"Frozen Waste - Lake Camp - Miskatonic Outpost"',
     '"Мёрзлая пустошь — Озёрный лагерь — Аванпост Мискатоника"', 1),
    ('"The Sahara Desert - Tel el-Amarna - The Nile River"',
     '"Пустыня Сахара — Тель-эль-Амарна — река Нил"', 1),
    ('"Alexandria - The Bent Pyramid - Cairo"', '"Александрия — Ломаная пирамида — Каир"', 1),
    ('"Celephaïs - Ulthar - Dylath-Leen"', '"Селефаис — Ультар — Дилат-Лин"', 1),
    ('"City - Wilderness - Sea"', '"Город — Дикая местность — Море"', 1),
    ('"Gate"', '"Врата"', 1),
    ('"Expedition [LOCATION]"', '"Экспедиция [LOCATION]"', 1),
    ('"Remove"', '"Убрать"', 1),
    ('"Mystic Ruins [LOCATION]"', '"Мистические руины [LOCATION]"', 1),
    ('"Dream-Quest [LOCATION]"', '"Сон-Странствие [LOCATION]"', 1),
    ('"Research"', '"Исследование"', 1),
    ('"Antarctica Research"', '"Исследование Антарктиды"', 1),
    ('"Special-1"', '"Особая-1"', 1),
    ('"Special-2"', '"Особая-2"', 1),
    ('"Special-3"', '"Особая-3"', 1),
    ('"Disaster"', '"Бедствие"', 1),
    ('"Devastation"', '"Опустошение"', 1),
    ('"Discard"', '"Сброс"', 1),
]
for f in glob.glob(f"{WORK}/res/layout*/activity_setup.xml"):
    edit(f, LAYOUT_SETUP)
for f in glob.glob(f"{WORK}/res/layout*/activity_eldritch_companion.xml"):
    edit(f, LAYOUT_MAIN)
for f in glob.glob(f"{WORK}/res/layout*/activity_remove_expedition.xml"):
    edit(f, [('"Remove"', '"Убрать"', 1)])

# ---- F. Setup.smali : Ancient One display names + Random + validation ----
AO_DISPLAY = {
    "Azathoth": "Азатот", "Yog-Sothoth": "Йог-Сотот", "Shub-Niggurath": "Шуб-Ниггурат",
    "Cthulhu": "Ктулху", "Yig": "Йиг", "Rise of the Elder Things": "Восстание Древних",
    "Ithaqua": "Итаква", "Syzygy": "Сизигия", "Abhoth": "Абхот", "Nephren-Ka": "Нефрен-Ка",
    "Hastur": "Хастур", "Hypnos": "Гипнос", "Atlach-Nacha": "Атлах-Нача",
    "Nyarlathotep": "Ньярлатотеп", "Antediluvium": "Антедилувиум",
}
setup = [(f'const-string v1, "{en}"', f'const-string v1, "{uesc(ru)}"', 1)
         for en, ru in AO_DISPLAY.items()]
# Shudde M'ell has an escaped apostrophe in smali source
setup.append(("const-string v1, \"Shudde M\\'ell\"",
              f'const-string v1, "{uesc("Шудде-Мелл")}"', 1))
# Random (added to list @662, equals-check @1723) and validation message
setup += [
    ('const-string v5, "Random"', f'const-string v5, "{uesc("Случайно")}"', 1),
    ('const-string v21, "Random"', f'const-string v21, "{uesc("Случайно")}"', 1),
    ('const-string v22, "Choose At Least One Expansion"',
     f'const-string v22, "{uesc("Выберите хотя бы одно дополнение")}"', 1),
]
edit(f"{WORK}/smali/io/github/javormin/eldritchcompanion/GUI/Setup.smali", setup)

# ---- G. EldritchCompanion.smali : compare literals (transformed) + runtime labels + toasts ----
ec = [
    ('const-string v1, "Rise_of_the_Elder_Things"',
     f'const-string v1, "{uesc("Восстание_Древних")}"', 1),
    ('const-string v1, "Nephren-Ka"', f'const-string v1, "{uesc("Нефрен-Ка")}"', 1),
    ('const-string v1, "Hypnos"', f'const-string v1, "{uesc("Гипнос")}"', 2),
    ('const-string v1, "Syzygy"', f'const-string v1, "{uesc("Сизигия")}"', 2),
    ('const-string v1, "Antediluvium"', f'const-string v1, "{uesc("Антедилувиум")}"', 2),
    ('const-string v2, "EXPEDITION ["', f'const-string v2, "{uesc("ЭКСПЕДИЦИЯ [")}"', 1),
    ('const-string v2, "Mystic Ruins ["', f'const-string v2, "{uesc("Мистические руины [")}"', 1),
    ('const-string v2, "Dream-Quest ["', f'const-string v2, "{uesc("Сон-Странствие [")}"', 1),
    ('const-string v2, "Discard Pile is Empty."',
     f'const-string v2, "{uesc("Стопка сброса пуста.")}"', 1),
    ('const-string v1, "Expedition Deck is Empty."',
     f'const-string v1, "{uesc("Колода экспедиций пуста.")}"', 1),
]
edit(f"{WORK}/smali/io/github/javormin/eldritchcompanion/GUI/EldritchCompanion.smali", ec)
print("UI + smali edits complete.")
