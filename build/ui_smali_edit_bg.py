#!/usr/bin/env python3
"""Deterministic UI + smali translation edits on a pristine work_bg/ tree (Bulgarian).
Bulgarian parallel of build/ui_smali_edit.py. Every replacement asserts an expected
occurrence count so a miss is caught. Cyrillic in smali is written as \\uXXXX escapes.
AO dropdown names + comparison literals stay ENGLISH (org.w3c.dom + runtime compares)."""
import sys, glob, os

WORK = sys.argv[1] if len(sys.argv) > 1 else "../work_bg"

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
    (">Discard Card<", ">Сложи карта<", 1),      # Сложи карта
    (">Shuffle Deck<", ">Разбъркай тестето<", 1),  # Разбъркай тестето
    (">Remove Card<", ">Махни карта<", 1),        # Махни карта
    (">End Game<", ">Край на играта<", 1),  # Край на играта
    (">Remove Expedition<", ">Махни експедиция<", 1),  # Махни експедиция
    (">Region<", ">Регион<", 1),                                    # Регион
])

# ---- app_name + title (RU shipped both "Eldritch Companion" occurrences as the brand) ----
edit(f"{WORK}/res/values/strings.xml", [
    (">Eldritch Companion<", ">Eldritch BG<", 2),
])

# ---- B/C/D. layouts (both default + -large variants) ----
# Layouts store raw UTF-8 text (Android does NOT decode \uXXXX in resource XML) -- matches RU.
LAYOUT_SETUP = [
    ('"Select Expansions"', '"Избери допълнения"', 1),
    ('"Base"', '"Основна игра"', 1),
    ('"Forsaken Lore"', '"Забравени знания"', 1),
    ('"Mountains of Madness"', '"Планините на лудостта"', 1),
    ('"Antarctica"', '"Антарктида"', 1),
    ('"Strange Remnants"', '"Загадъчни останки"', 1),
    ('"Cosmic Alignment - Prelude Card"', '"Космическо подравняване — карта прелюдия"', 1),
    ('"Under the Pyramids"', '"Под пирамидите"', 1),
    ('"Egypt"', '"Египет"', 1),
    ('"Litany of Secrets - Prelude Card"', '"Литания от тайни — карта прелюдия"', 1),
    ('"Signs of Carcosa"', '"Знаците на Каркоза"', 1),
    ('"The Dreamlands"', '"Светът на сънищата"', 1),
    ('"Dreamlands Board"', '"Табло на Света на сънищата"', 1),
    ('"Cities in Ruin"', '"Градове в руини"', 1),
    ('"Masks of Nyarlathotep"', '"Маските на Нярлатотеп"', 1),
    ('"Select Ancient One"', '"Избери Древен"', 1),
    ('"Start"', '"Започни"', 1),
    ('"Continue"', '"Продължи"', 1),
]
LAYOUT_MAIN = [
    ('"Arkham - San Francisco - Buenos Aires"',
     '"Аркам — Сан Франциско — Буенос Айрес"', 1),
    ('"London - Rome - Istanbul"',
     '"Лондон — Рим — Истанбул"', 1),
    ('"Shanghai - Tokyo - Sydney"',
     '"Шанхай — Токио — Сидни"', 1),
    ('"City of the Elder Things - Plateau of Leng - Snowy Mountains"',
     '"Градът на Древните — Платото Ленг — Снежните планини"', 1),
    ('"Frozen Waste - Lake Camp - Miskatonic Outpost"',
     '"Замръзналата пустош — Езерният лагер — Пост Мискатоник"', 1),
    ('"The Sahara Desert - Tel el-Amarna - The Nile River"',
     '"Пустинята Сахара — Тел ел-Амарна — река Нил"', 1),
    ('"Alexandria - The Bent Pyramid - Cairo"',
     '"Александрия — Пречупената пирамида — Кайро"', 1),
    ('"Celephaïs - Ulthar - Dylath-Leen"',
     '"Целефаис — Ултар — Дилат-Лийн"', 1),
    ('"City - Wilderness - Sea"',
     '"Град — Дива местност — Море"', 1),
    ('"Gate"', '"Портал"', 1),
    ('"Expedition [LOCATION]"', '"Експедиция [LOCATION]"', 1),
    ('"Remove"', '"Махни"', 1),
    ('"Mystic Ruins [LOCATION]"', '"Мистични руини [LOCATION]"', 1),
    ('"Dream-Quest [LOCATION]"', '"Сън-Странствие [LOCATION]"', 1),
    ('"Research"', '"Изследване"', 1),
    ('"Antarctica Research"', '"Изследване на Антарктида"', 1),
    ('"Special-1"', '"Особена-1"', 1),
    ('"Special-2"', '"Особена-2"', 1),
    ('"Special-3"', '"Особена-3"', 1),
    ('"Disaster"', '"Бедствие"', 1),
    ('"Devastation"', '"Опустошение"', 1),
    ('"Discard"', '"Сложени"', 1),
]
for f in glob.glob(f"{WORK}/res/layout*/activity_setup.xml"):
    edit(f, LAYOUT_SETUP)
for f in glob.glob(f"{WORK}/res/layout*/activity_eldritch_companion.xml"):
    edit(f, LAYOUT_MAIN)
for f in glob.glob(f"{WORK}/res/layout*/activity_remove_expedition.xml"):
    edit(f, [('"Remove"', '"Махни"', 1)])

# ---- F. Setup.smali : Random (x2) + validation message ----
# NOTE: Ancient One display names ship in ENGLISH (RU committed smali proves this) -> not translated.
setup = [
    ('const-string v5, "Random"', f'const-string v5, "{uesc("Произволно")}"', 1),   # Произволно
    ('const-string v21, "Random"', f'const-string v21, "{uesc("Произволно")}"', 1),  # Произволно
    ('const-string v22, "Choose At Least One Expansion"',
     f'const-string v22, "{uesc("Изберете поне едно допълнение")}"', 1),  # Изберете поне едно допълнение
]
edit(f"{WORK}/smali/io/github/javormin/eldritchcompanion/GUI/Setup.smali", setup)

# ---- G. EldritchCompanion.smali : runtime labels + toasts (translate word, preserve " [") ----
ec = [
    ('const-string v2, "EXPEDITION ["', f'const-string v2, "{uesc("ЕКСПЕДИЦИЯ [")}"', 1),  # ЕКСПЕДИЦИЯ [
    ('const-string v2, "Mystic Ruins ["', f'const-string v2, "{uesc("Мистични руини [")}"', 1),  # Мистични руини [
    ('const-string v2, "Dream-Quest ["', f'const-string v2, "{uesc("Сън-Странствие [")}"', 1),  # Сън-Странствие [
    ('const-string v2, "Discard Pile is Empty."',
     f'const-string v2, "{uesc("Купчината за слагане е празна.")}"', 1),  # Купчината за слагане е празна.
    ('const-string v1, "Expedition Deck is Empty."',
     f'const-string v1, "{uesc("Тестето с експедиции е празно.")}"', 1),  # Тестето с експедиции е празно.
]
edit(f"{WORK}/smali/io/github/javormin/eldritchcompanion/GUI/EldritchCompanion.smali", ec)
print("UI + smali edits complete.")
