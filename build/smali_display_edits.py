#!/usr/bin/env python3
"""Apply ONLY display-safe smali edits on pristine Setup/EldritchCompanion smali.
AO names + XML-tag compare literals stay English/ASCII (Android DOM rejects Cyrillic
element names, and the selected name is used to derive the deck tag)."""
import os
WORK = "../work"

def uesc(s):
    return "".join(ch if ord(ch) < 128 else "\\u%04x" % ord(ch) for ch in s)

def edit(path, pairs):
    t = open(path, encoding="utf-8").read()
    for old, new, n in pairs:
        c = t.count(old)
        assert c == n, f"{os.path.basename(path)}: expected {n} of {old!r}, found {c}"
        t = t.replace(old, new)
    open(path, "w", encoding="utf-8", newline="").write(t)
    print("  OK", os.path.basename(path), f"({len(pairs)} edits)")

edit(f"{WORK}/smali/io/github/javormin/eldritchcompanion/GUI/Setup.smali", [
    ('const-string v5, "Random"', f'const-string v5, "{uesc("Случайно")}"', 1),
    ('const-string v21, "Random"', f'const-string v21, "{uesc("Случайно")}"', 1),
    ('const-string v22, "Choose At Least One Expansion"',
     f'const-string v22, "{uesc("Выберите хотя бы одно дополнение")}"', 1),
])
edit(f"{WORK}/smali/io/github/javormin/eldritchcompanion/GUI/EldritchCompanion.smali", [
    ('const-string v2, "EXPEDITION ["', f'const-string v2, "{uesc("ЭКСПЕДИЦИЯ [")}"', 1),
    ('const-string v2, "Mystic Ruins ["', f'const-string v2, "{uesc("Мистические руины [")}"', 1),
    ('const-string v2, "Dream-Quest ["', f'const-string v2, "{uesc("Сон-Странствие [")}"', 1),
    ('const-string v2, "Discard Pile is Empty."',
     f'const-string v2, "{uesc("Стопка сброса пуста.")}"', 1),
    ('const-string v1, "Expedition Deck is Empty."',
     f'const-string v1, "{uesc("Колода экспедиций пуста.")}"', 1),
])
print("display-safe smali edits done; AO names + compare literals remain English/ASCII")
