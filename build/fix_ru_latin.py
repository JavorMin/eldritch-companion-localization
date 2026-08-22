#!/usr/bin/env python3
"""Fix 8 RU batch units with untranslated Latin words.

Run from build/ directory. Patches batch files in place, then regenerates
the .ru.off.json for affected batches.
"""
import json, os, re, sys
sys.stdout.reconfigure(encoding="utf-8")

def _write_batch(data, path):
    """Write batch JSON in the same format as the originals: { on line 1, one key per line, } last."""
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        items = list(data.items())
        f.write("{\n")
        for i, (k, v) in enumerate(items):
            comma = "," if i < len(items) - 1 else ""
            f.write(f'"{k}": {json.dumps(v, ensure_ascii=False)}{comma}\n')
        f.write("}\n")


FIXES = {
    # batch_03: units 628, 662 — "confrontируете" (should be "противостоите")
    "batches/batch_03.ru.json": {
        "628": ("confrontируете", "противостоите"),
        "662": ("confrontируете", "противостоите"),
    },
    # batch_05: unit 903 — "Изzi" (mixed script bar name → "Иззи")
    "batches/batch_05.ru.json": {
        "903": ("Изzi", "Иззи"),
    },
    # batch_10: unit 1892 — "terrorizes" → "запугивают"
    "batches/batch_10.ru.json": {
        "1892": ("terrorizes", "запугивают"),
    },
    # batch_15: units 2724, 2802 — "overwhelms" → "подавляет"
    "batches/batch_15.ru.json": {
        "2724": ("overwhelms", "подавляет"),
        "2802": ("overwhelms", "подавляет"),
    },
    # batch_19: unit 3588 — "Jewelled" → "Украшенное"
    "batches/batch_19.ru.json": {
        "3588": ("Jewelled", "Украшенное"),
    },
    # batch_17: unit 3228 — "Corruption" condition kept in English;
    # handled via prose_latin_whitelist.txt (no text change needed)
}


def patch_file(path, patches):
    data = json.load(open(path, encoding="utf-8"))
    changed = []
    for key, (old, new) in patches.items():
        if key not in data:
            print(f"  WARNING: key {key} not found in {path}")
            continue
        if old not in data[key]:
            print(f"  WARNING: '{old}' not found in unit {key}")
            continue
        data[key] = data[key].replace(old, new)
        changed.append(key)
        print(f"  fixed {key}: '{old}' -> '{new}'")
    if changed:
        _write_batch(data, path)
    return changed


def main():
    for path, patches in FIXES.items():
        print(f"\n{path}:")
        patch_file(path, patches)

        # Regenerate the .off.json for this batch
        off_path = path[:-5] + ".off.json"
        if os.path.exists(off_path):
            import gen_terms_off
            g = os.path.join(os.path.dirname(__file__), "glossary_ru.json")
            out = gen_terms_off.process_batch(g, path)
            print(f"  regenerated {out}")


if __name__ == "__main__":
    main()
