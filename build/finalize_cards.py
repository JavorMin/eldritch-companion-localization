#!/usr/bin/env python3
"""Validate every translated batch against its source, merge, reinject into a
pristine cards.xml, and run the structural guardrails. Reports all bad batches
instead of failing on the first, so gaps can be fixed in one pass."""
import json, glob, os, re, sys
import cards_pipeline as P

SRC_CARDS = sys.argv[1]   # pristine cards.xml
OUT_CARDS = sys.argv[2]   # translated output
LANG = sys.argv[3] if len(sys.argv) > 3 else "ru"   # batch translation suffix

def main():
    check_en_skill = not LANG.endswith(".off")  # terms-off intentionally keeps English skill tokens
    units = json.load(open("units.json", encoding="utf-8"))
    src_by_i = {str(u["i"]): u["en"] for u in units}
    # group source keys per batch file
    ru_map = {}
    bad = []
    for src_f in sorted(glob.glob("batches/batch_*.json")):
        b = os.path.basename(src_f)
        if not re.fullmatch(r'batch_\d+\.json', b):   # skip .ru.json, .bg.off.json, etc.
            continue
        ru_f = src_f[:-5] + f".{LANG}.json"
        src = json.load(open(src_f, encoding="utf-8"))
        if not os.path.exists(ru_f):
            bad.append((b, f"MISSING .{LANG}.json")); continue
        try:
            ru = json.load(open(ru_f, encoding="utf-8"))
        except Exception as e:
            bad.append((b, f"invalid JSON: {e}")); continue
        if set(ru) != set(src):
            extra = set(ru) - set(src); miss = set(src) - set(ru)
            bad.append((b, f"key mismatch +{len(extra)} -{len(miss)}")); continue
        tok_bad = [k for k in src if len(P.TOKEN_RE.findall(src[k])) != len(P.TOKEN_RE.findall(ru[k]))]
        eng = [k for k in ru if check_en_skill and P.EN_SKILL.search(ru[k])]
        empty = [k for k in ru if not ru[k].strip()]
        if tok_bad or eng or empty:
            bad.append((b, f"token-mismatch={len(tok_bad)} eng-skill={len(eng)} empty={len(empty)} "
                           f"e.g. {(tok_bad+eng+empty)[:3]}"))
            continue
        ru_map.update(ru)
    print(f"batches OK, merged {len(ru_map)}/{len(src_by_i)} units")
    if bad:
        print("BAD BATCHES:")
        for b, why in bad:
            print(f"   {b}: {why}")
        print("Fix these before reinject.")
        return 1
    if len(ru_map) != len(src_by_i):
        print("count mismatch, aborting"); return 1
    P.reinject(SRC_CARDS, ru_map, OUT_CARDS)
    tok, leftover, latin = P.validate(SRC_CARDS, OUT_CARDS, check_en_skill=check_en_skill)
    if leftover or latin:
        print(f"FAIL: leftover-EN-skill units={leftover}; "
              f"leftover-Latin units={len(latin)} {latin[:20]}")
        return 1
    return 0

if __name__ == "__main__":
    sys.exit(main())
