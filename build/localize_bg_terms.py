#!/usr/bin/env python3
"""Localise the ALL-CAPS game-term keywords in the Bulgarian card batches.

The translation batches left card-type keywords (INCANTATION, ITEM, RELIC, ...)
and condition-deck names (MADNESS, BANE, INJURY, ...) in English, so Bulgarian
card text read "получете 1 INCANTATION Заклинание". This applies the Bulgarian
terms now recorded in glossary_bg.json.

Only the terms-on batches are rewritten; run gen_terms_off.py --all-bg
afterwards to regenerate the terms-off variants from them. The glossary star
toggles skill words only, so both variants carry the localised keywords.

Idempotent: a batch that already reads Bulgarian is left alone.

Usage (from build/):
  python localize_bg_terms.py            # rewrite batches/batch_*.bg.json
  python localize_bg_terms.py --check    # report only, change nothing
"""
import json, glob, re, sys, os

HERE = os.path.dirname(os.path.abspath(__file__))


def term_map():
    """EN keyword -> BG keyword, from glossary_bg.json's card_types plus the
    ALL-CAPS condition-deck names."""
    g = json.load(open(os.path.join(HERE, "glossary_bg.json"), encoding="utf-8"))
    out = {k: v for k, v in g["card_types"].items() if k != "_note"}
    out.update({k: v for k, v in g["conditions"].items()
                if k.isupper() and k != "_note"})
    identity = [k for k, v in out.items() if k == v]
    if identity:
        raise SystemExit(f"!! glossary_bg.json still maps to English: {identity}")
    return out


def main():
    check_only = "--check" in sys.argv
    terms = term_map()
    # Longest first so no keyword is a prefix of another (none are today, but
    # the substitution stays correct if one is added).
    rx = re.compile(r"\b(" + "|".join(sorted(terms, key=len, reverse=True)) + r")\b")

    total = changed_files = 0
    for path in sorted(glob.glob(os.path.join(HERE, "batches", "batch_*.bg.json"))):
        if ".off." in os.path.basename(path):
            continue
        data = json.load(open(path, encoding="utf-8"))
        hits = 0
        for k, v in data.items():
            new, n = rx.subn(lambda m: terms[m.group(1)], v)
            hits += n
            data[k] = new
        if not hits:
            continue
        total += hits
        changed_files += 1
        if check_only:
            print(f"  {os.path.basename(path)}: {hits} keyword(s) to localise")
            continue
        with open(path, "w", encoding="utf-8", newline="\n") as f:
            items = list(data.items())
            f.write("{\n")
            for i, (k, v) in enumerate(items):
                comma = "," if i < len(items) - 1 else ""
                f.write(f'"{k}": {json.dumps(v, ensure_ascii=False)}{comma}\n')
            f.write("}\n")
        print(f"  OK {os.path.basename(path)}: {hits} keyword(s)")

    verb = "would localise" if check_only else "localised"
    print(f"{verb} {total} keyword(s) across {changed_files} batch file(s)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
