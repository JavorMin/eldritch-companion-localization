#!/usr/bin/env python3
"""Generate and validate all five card variant XML files.

Usage (from build/):
  python validate_variants.py ../work_merged/assets/cards.xml

Outputs to build/cards/:
  cards.en.xml         — English base (copied from source)
  cards.ru.on.xml      — Russian, skill words translated
  cards.ru.off.xml     — Russian, skill words in English
  cards.bg.on.xml      — Bulgarian, skill words translated
  cards.bg.off.xml     — Bulgarian, skill words in English

Checks:
  1. Each translated variant passes finalize_cards.py validation
  2. Identifier-set parity across all five files
  3. Glossary-only-diff: on vs off differ only in skill-word brackets
"""
import sys, os, shutil, subprocess, json

import cards_pipeline as P

HERE = os.path.dirname(os.path.abspath(__file__))
OUT_DIR = os.path.join(HERE, "cards")

VARIANTS = [
    ("ru", "on"),
    ("ru", "off"),
    ("bg", "on"),
    ("bg", "off"),
]

GLOSSARIES = {
    "ru": os.path.join(HERE, "glossary_ru.json"),
    "bg": os.path.join(HERE, "glossary_bg.json"),
}


def run_finalize(src_cards, out_cards, lang_suffix):
    """Call finalize_cards.py as a subprocess so its cwd is build/."""
    result = subprocess.run(
        [sys.executable, os.path.join(HERE, "finalize_cards.py"),
         src_cards, out_cards, lang_suffix],
        capture_output=True, text=True, encoding="utf-8",
        cwd=HERE
    )
    print(result.stdout.strip())
    if result.returncode != 0 or result.stderr.strip():
        print(result.stderr.strip())
        return False
    return True


def main():
    if len(sys.argv) < 2:
        print("usage: validate_variants.py <source_cards.xml>")
        sys.exit(1)
    src = sys.argv[1]
    if not os.path.exists(src):
        print(f"source not found: {src}"); sys.exit(1)

    os.makedirs(OUT_DIR, exist_ok=True)
    all_files = []
    failures = []

    # 1. English base: copy source
    en_out = os.path.join(OUT_DIR, "cards.en.xml")
    shutil.copy2(src, en_out)
    print(f"copied EN base -> {os.path.relpath(en_out, HERE)}")
    all_files.append(en_out)

    # 2. Four translated variants
    for lang, variant in VARIANTS:
        lang_suffix = f"{lang}.{variant}" if variant == "off" else lang
        out = os.path.join(OUT_DIR, f"cards.{lang}.{variant}.xml")
        print(f"\n--- {lang} {variant} ---")
        ok = run_finalize(src, out, lang_suffix)
        if ok:
            all_files.append(out)
        else:
            failures.append(f"{lang}.{variant}")

    if failures:
        print(f"\nFAILED finalize for: {failures}")
        sys.exit(1)

    # 3. Identifier-set parity
    print("\n--- parity check ---")
    bad_parity = P.validate_parity(all_files)

    # 4. Glossary-only-diff for each language pair
    bad_diff = []
    for lang in ("ru", "bg"):
        on_xml  = os.path.join(OUT_DIR, f"cards.{lang}.on.xml")
        off_xml = os.path.join(OUT_DIR, f"cards.{lang}.off.xml")
        g = json.load(open(GLOSSARIES[lang], encoding="utf-8"))
        skill = g.get("skill_words", {})
        print(f"\n--- glossary-diff {lang} ---")
        bad_diff += P.validate_glossary_diff(on_xml, off_xml, skill)

    if bad_parity or bad_diff:
        print(f"\nVALIDATION FAILED — parity={len(bad_parity)} glossary-diff={len(bad_diff)}")
        sys.exit(1)
    print("\nAll five variants PASS.")


if __name__ == "__main__":
    main()
