#!/usr/bin/env python3
"""Assert no hardcoded EN UI strings remain in bytecode after ticket-04 localization.

Fails loudly (exit 1) if the count of any pattern changes from its expected count,
which means a new occurrence was introduced and must be converted to R.string lookup.
Expected 0 everywhere but "EMPTY": MainFx.expeditionEmpty() compares the Expedition deck's
location against that marker, which the single-language apps still hardcode - it is a value the
app tests, never one it shows.
"""
import os
import re
import sys

CHECKS = [
    (r'const-string\s+\w+,\s+"Random"',                  0, "Spinner 'Random'"),
    (r'const-string\s+\w+,\s+"Choose At Least One',      0, "'Choose At Least One Expansion' toast"),
    (r'const-string\s+\w+,\s+"Discard - "',              0, "'Discard - ' deck label"),
    (r'const-string\s+\w+,\s+"EMPTY"',                   1, "'EMPTY' location label"),
    (r'const-string\s+\w+,\s+"EXPEDITION \[',            0, "'EXPEDITION [' button prefix"),
    (r'const-string\s+\w+,\s+"Mystic Ruins \[',          0, "'Mystic Ruins [' button prefix"),
    (r'const-string\s+\w+,\s+"Dream-Quest \[',           0, "'Dream-Quest [' button prefix"),
    (r'const-string\s+\w+,\s+"Discard Pile is Empty',    0, "'Discard Pile is Empty.' toast"),
    (r'const-string\s+\w+,\s+"Expedition Deck is Empty', 0, "'Expedition Deck is Empty.' toast"),
]

root = os.path.join(os.path.dirname(__file__), "..", "work_merged", "smali")
smali_files = [
    os.path.join(d, f)
    for d, _, files in os.walk(root)
    for f in files if f.endswith(".smali")
]

failed = False
for pattern, expected, label in CHECKS:
    rx = re.compile(pattern)
    hits = []
    for path in smali_files:
        with open(path, encoding="utf-8") as fh:
            for lineno, line in enumerate(fh, 1):
                if rx.search(line):
                    hits.append((path, lineno, line.strip()))
    if len(hits) != expected:
        print(f"FAIL [{label}]: expected {expected}, found {len(hits)}")
        for path, lineno, line in hits:
            print(f"  {path}:{lineno}: {line}")
        failed = True
    else:
        print(f"OK   [{label}]")

sys.exit(1 if failed else 0)
