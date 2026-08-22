#!/usr/bin/env python3
"""Generate terms-off batch files from terms-on batches.

terms-off = translated text with skill words reverted to English brackets.
  [ВОЛЯ] -> [WILL], [ЗНАНИЕ] -> [LORE], etc.

Conditions and AO prose names stay translated (user sees BG/RU game narrative,
only the mechanical skill-check tokens show English).

Usage:
  python gen_terms_off.py glossary_bg.json batches/batch_00.bg.json
  python gen_terms_off.py glossary_ru.json batches/batch_00.ru.json
  python gen_terms_off.py --all-bg   # process every batch_*.bg.json
  python gen_terms_off.py --all-ru
"""
import json, glob, sys, os, argparse
import cards_pipeline as P


def load_glossary(path):
    g = json.load(open(path, encoding="utf-8"))
    return g.get("skill_words", {})


def revert_skill_words(text, skill_words):
    """Replace [NATIVE] bracket tokens with [ENGLISH] skill-word tokens."""
    rev = {v: k for k, v in skill_words.items() if k != "Random"}
    return P.map_brackets(text, rev)


def process_batch(glossary_path, batch_path):
    skill_words = load_glossary(glossary_path)
    data = json.load(open(batch_path, encoding="utf-8"))
    out = {k: revert_skill_words(v, skill_words) for k, v in data.items()}
    # Derive output path: batch_00.bg.json -> batch_00.bg.off.json
    base, ext = os.path.splitext(batch_path)   # ext = ".json"
    out_path = base + ".off" + ext
    with open(out_path, "w", encoding="utf-8", newline="\n") as f:
        items = list(out.items())
        f.write("{\n")
        for i, (k, v) in enumerate(items):
            comma = "," if i < len(items) - 1 else ""
            f.write(f'"{k}": {json.dumps(v, ensure_ascii=False)}{comma}\n')
        f.write("}\n")
    return out_path


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("glossary", nargs="?", help="glossary JSON file")
    ap.add_argument("batch", nargs="?", help="single batch JSON file")
    ap.add_argument("--all-bg", action="store_true")
    ap.add_argument("--all-ru", action="store_true")
    args = ap.parse_args()

    pairs = []
    if args.all_bg:
        g = os.path.join(os.path.dirname(__file__), "glossary_bg.json")
        pairs = [(g, f) for f in sorted(glob.glob("batches/batch_*.bg.json"))
                 if ".off." not in f]
    elif args.all_ru:
        g = os.path.join(os.path.dirname(__file__), "glossary_ru.json")
        pairs = [(g, f) for f in sorted(glob.glob("batches/batch_*.ru.json"))
                 if ".off." not in f]
    elif args.glossary and args.batch:
        pairs = [(args.glossary, args.batch)]
    else:
        ap.print_help(); sys.exit(1)

    for g, b in pairs:
        out = process_batch(g, b)
        print(f"  {b} -> {out}")
    print(f"done ({len(pairs)} files)")


if __name__ == "__main__":
    main()
