#!/usr/bin/env python3
"""Localise the last hardcoded English UI strings in EldritchCompanion.smali.

Ticket 04 converted four bytecode literals to R.string lookups and left five,
noted as a known gap in ticket 07:

  "EXPEDITION ["      "Mystic Ruins ["    "Dream-Quest ["
  "Discard Pile is Empty."               "Expedition Deck is Empty."

The three prefixes already have string resources (btn_expedition,
btn_mystic_ruins, btn_dream_quest, each with a "[LOCATION]" placeholder) that
the layout uses for the button's initial text - onResume() then overwrote them
with a hardcoded English StringBuilder. Those now render from the resource with
the location substituted in, so they follow the language. The two toasts get
new resources.

Idempotent: applies each edit only if the pre-fix shape is present.

Usage (from build/):
  python localize_ui_strings.py [../work_merged]
"""
import sys, os, re

WORK = sys.argv[1] if len(sys.argv) > 1 else "../work_merged"

# name -> (pinned id, EN, RU, BG). The three btn_* already exist in values/;
# only the two toast_* are new there. RU/BG rows are written for all five.
STRINGS = [
    ("btn_expedition",         0x7f07000e,
     "EXPEDITION [LOCATION]",  "ЭКСПЕДИЦИЯ [LOCATION]",  "ЕКСПЕДИЦИЯ [LOCATION]"),
    ("btn_mystic_ruins",       0x7f07000f,
     "Mystic Ruins [LOCATION]", "Таинственные руины [LOCATION]", "Мистични руини [LOCATION]"),
    # RU wording checked against Hobby World's «Древний ужас»: the Strange
    # Remnants rulebook uses «Таинственные руины» throughout, and «Мир грёз»
    # names the Dream-Quest locations «локации сновидческих исканий».
    ("btn_dream_quest",        0x7f070010,
     "Dream-Quest [LOCATION]", "Сновидческие искания [LOCATION]", "Сънно търсене [LOCATION]"),
    ("toast_discard_empty",    0x7f070011,
     "Discard Pile is Empty.", "Сброс пуст.",             "Няма сложени карти."),
    ("toast_expedition_empty", 0x7f070012,
     "Expedition Deck is Empty.", "Колода экспедиции пуста.", "Тестето за експедиция е празно."),
]
IDS = {name: i for name, i, *_ in STRINGS}


def read(p):
    return open(os.path.join(WORK, p), encoding="utf-8").read()


def write(p, t):
    open(os.path.join(WORK, p), "w", encoding="utf-8", newline="").write(t)


def patch(path, old, new, label):
    t = read(path)
    if new in t:
        print(f"  SKIP (already fixed): {label}"); return
    if t.count(old) != 1:
        raise SystemExit(f"!! {label}: expected exactly 1x anchor in {path}, found {t.count(old)}")
    write(path, t.replace(old, new))
    print(f"  OK {label}")


# ---------------------------------------------------------------- resources
def upsert_strings(path, col):
    """Set every STRINGS entry in one values*/strings.xml, adding what's missing."""
    t = read(path)
    added = updated = 0
    for name, _id, *vals in STRINGS:
        value = vals[col]
        line = f'    <string name="{name}">{value}</string>'
        rx = re.compile(rf'    <string name="{name}">.*?</string>')
        if rx.search(t):
            if rx.search(t).group(0) != line:
                t = rx.sub(lambda _m: line, t, count=1)
                updated += 1
        else:
            t = t.replace("</resources>", line + "\n</resources>")
            added += 1
    write(path, t)
    print(f"  OK {path}: +{added} added, {updated} updated")


for path, col in (("res/values/strings.xml", 0),
                  ("res/values-ru/strings.xml", 1),
                  ("res/values-bg/strings.xml", 2)):
    upsert_strings(path, col)

# Pin ids so the smali can reference them as constants.
pub = read("res/values/public.xml")
new_pub = ""
for name, i, *_ in STRINGS:
    if f'name="{name}" id=' in pub:
        continue
    new_pub += f'    <public type="string" name="{name}" id="0x{i:08x}" />\n'
if new_pub:
    anchor = '    <public type="style" name="AppTheme"'
    write("res/values/public.xml", pub.replace(anchor, new_pub + anchor))
    print(f"  OK res/values/public.xml: pinned {len(new_pub.splitlines())} id(s)")
else:
    print("  SKIP (already pinned): res/values/public.xml")

RSTR = "smali/reynier/eldritchcompanion/R$string.smali"
r = read(RSTR)
new_fields = ""
for name, i, *_ in STRINGS:
    if f"{name}:I" in r:
        continue
    new_fields += f".field public static final {name}:I = 0x{i:08x}\n\n"
if new_fields:
    anchor = "\n\n# direct methods"
    write(RSTR, r.replace(anchor, "\n\n" + new_fields.rstrip("\n") + anchor, 1))
    print(f"  OK {RSTR}: pinned {len(STRINGS)} field(s)")
else:
    print(f"  SKIP (already present): {RSTR}")

# ---------------------------------------------------------------- bytecode
MAIN = "smali/reynier/eldritchcompanion/GUI/EldritchCompanion.smali"

# onResume() needs a 4th register for String.replace(placeholder, location).
patch(MAIN,
    ".method public onResume()V\n    .locals 3\n",
    ".method public onResume()V\n    .locals 4\n",
    "EldritchCompanion.onResume: .locals 3 -> 4")


PREFIX_TEXT = {
    "btn_expedition":   "EXPEDITION [",
    "btn_mystic_ruins": "Mystic Ruins [",
    "btn_dream_quest":  "Dream-Quest [",
}


def prefix_block(res_name, getter):
    """The StringBuilder shape onResume uses for each location button, and the
    R.string equivalent that replaces it."""
    old = (
        "    new-instance v1, Ljava/lang/StringBuilder;\n\n"
        "    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V\n\n"
        f"    const-string v2, \"{PREFIX_TEXT[res_name]}\"\n\n"
        "    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;\n\n"
        "    move-result-object v1\n\n"
        "    sget-object v2, Lreynier/eldritchcompanion/Decks;->CARDS:Lreynier/eldritchcompanion/Decks;\n\n"
        f"    invoke-virtual {{v2}}, Lreynier/eldritchcompanion/Decks;->{getter}()Ljava/lang/String;\n\n"
        "    move-result-object v2\n\n"
        "    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;\n\n"
        "    move-result-object v1\n\n"
        "    const-string v2, \"]\"\n\n"
        "    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;\n\n"
        "    move-result-object v1\n\n"
        "    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;\n\n"
        "    move-result-object v1\n"
    )
    new = (
        f"    const v1, 0x{IDS[res_name]:08x}\n\n"
        "    invoke-virtual {p0, v1}, Lreynier/eldritchcompanion/GUI/EldritchCompanion;->getString(I)Ljava/lang/String;\n\n"
        "    move-result-object v1\n\n"
        "    const-string v2, \"LOCATION\"\n\n"
        "    sget-object v3, Lreynier/eldritchcompanion/Decks;->CARDS:Lreynier/eldritchcompanion/Decks;\n\n"
        f"    invoke-virtual {{v3}}, Lreynier/eldritchcompanion/Decks;->{getter}()Ljava/lang/String;\n\n"
        "    move-result-object v3\n\n"
        "    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;\n\n"
        "    move-result-object v1\n"
    )
    return old, new


for res_name, getter in (("btn_expedition",   "getExpeditionLocation"),
                         ("btn_mystic_ruins", "getMysticRuinsLocation"),
                         ("btn_dream_quest",  "getDreamQuestLocation")):
    old, new = prefix_block(res_name, getter)
    patch(MAIN, old, new, f"EldritchCompanion.onResume: {res_name} from resources")

# The two toasts: swap the literal for a getString() on the same register.
patch(MAIN,
    '    const-string v2, "Discard Pile is Empty."\n',
    f'    const v2, 0x{IDS["toast_discard_empty"]:08x}\n\n'
    '    invoke-virtual {p0, v2}, Lreynier/eldritchcompanion/GUI/EldritchCompanion;->getString(I)Ljava/lang/String;\n\n'
    '    move-result-object v2\n',
    "EldritchCompanion: 'Discard Pile is Empty.' toast")

patch(MAIN,
    '    const-string v1, "Expedition Deck is Empty."\n',
    f'    const v1, 0x{IDS["toast_expedition_empty"]:08x}\n\n'
    '    invoke-virtual {p0, v1}, Lreynier/eldritchcompanion/GUI/EldritchCompanion;->getString(I)Ljava/lang/String;\n\n'
    '    move-result-object v1\n',
    "EldritchCompanion: 'Expedition Deck is Empty.' toast")

print("UI string localisation applied.")
