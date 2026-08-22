#!/usr/bin/env python3
"""Extract / reinject translatable text for cards.xml.

Boundaries (verified against smali):
- Translate ONLY the character text of these leaf tags. Never tag names or attributes.
- Structural/section/expansion/region tags are hardcoded keys in CardLoader -> leave untouched.
- Rename ONLY the 15 Ancient-One deck tags (reached solely via ANCIENT_ONE.toUpperCase()).
"""
import sys, json, re, os
import lxml.etree as ET

LEAF_TAGS = ["TOP", "MIDDLE", "BOTTOM", "NAME",
             "TOP_HEADER", "MIDDLE_HEADER", "BOTTOM_HEADER"]

# display -> tag transform is display.replace(" ","_").replace("'",".").upper()
# so the new (Russian) tag = ru_display.replace(" ","_").replace("'",".").upper()
AO_RENAME = {}  # disabled: Android DOM rejects non-ASCII element names

def parse(path):
    # Hardened against XXE/entity attacks (trusted local asset, but cheap to lock down):
    # no entity resolution, no network, no DTD load.
    return ET.parse(path, ET.XMLParser(strip_cdata=False, resolve_entities=False,
                                       no_network=True, load_dtd=False, dtd_validation=False))

def iter_units(root):
    """Yield (element, tag) for every translatable leaf with real text, in doc order."""
    for el in root.iter():
        if el.tag in LEAF_TAGS and (el.text or "").strip():
            yield el

def extract(src, units_json):
    root = parse(src).getroot()
    units = []
    for i, el in enumerate(iter_units(root)):
        units.append({"i": i, "tag": el.tag, "en": el.text.strip()})
    json.dump(units, open(units_json, "w", encoding="utf-8"),
              ensure_ascii=False, indent=1)
    print(f"extracted {len(units)} units -> {units_json}")

def reinject(src, ru_map, out):
    """ru_map: dict[str(index)] -> russian text. Missing keys keep English."""
    tree = parse(src)
    root = tree.getroot()
    for i, el in enumerate(iter_units(root)):
        ru = ru_map.get(str(i))
        if ru:
            lead = el.text[:len(el.text) - len(el.text.lstrip())]
            trail = el.text[len(el.text.rstrip()):]
            el.text = lead + ru + trail
    for el in root.iter():
        if el.tag in AO_RENAME:
            el.tag = AO_RENAME[el.tag]
    tree.write(out, encoding="utf-8", xml_declaration=False)
    print(f"wrote {out}")

def structural_signature(path):
    """(tags-in-order excluding renamed AO, ids-in-order) — for round-trip identity."""
    root = parse(path).getroot()
    inv = {v: k for k, v in AO_RENAME.items()}
    tags, ids = [], []
    for el in root.iter():
        t = el.tag
        t = inv.get(t, t)              # normalise renamed AO tags back for comparison
        tags.append(t)
        if el.get("id"):
            ids.append(el.get("id"))
    return tags, ids

TOKEN_RE = re.compile(r"\[[^\]]*\]")
EN_SKILL = re.compile(r"\b(OBSERVATION|LORE|WILL|INFLUENCE|STRENGTH|RECKONING)\b")
# prose leak = a Latin run containing a lowercase letter, once [...] tokens are stripped.
# ALL-CAPS runs (RELIC, ALLY, INJURY, ITEM, TOME, ... — mechanical card-category keywords the
# build keeps in English, like the skill words) are excluded to avoid ~220 false positives.
LATIN_RUN = re.compile(r"[A-Za-z]*[a-z][A-Za-z]*")

def _load_prose_whitelist():
    """In-universe proper names intentionally kept in Latin (see the .txt for why)."""
    path = os.path.join(os.path.dirname(__file__), "prose_latin_whitelist.txt")
    if not os.path.exists(path):
        return []
    names = []
    for line in open(path, encoding="utf-8"):
        line = line.split("#", 1)[0].strip()
        if line:
            names.append(line)
    return names

PROSE_WHITELIST = _load_prose_whitelist()

def prose_latin_hits(text):
    """Latin runs left in prose after removing [...] tokens and whitelisted proper
    names — i.e. genuine untranslated leaks. Empty list == clean."""
    s = TOKEN_RE.sub("", text or "")
    for name in PROSE_WHITELIST:
        s = s.replace(name, " ")
    return LATIN_RUN.findall(s)

def validate(src, out, check_en_skill=True):
    """Structure identical (modulo AO rename); token counts per unit preserved."""
    st_a, id_a = structural_signature(src)
    st_b, id_b = structural_signature(out)
    assert st_a == st_b, "TAG STRUCTURE CHANGED"
    assert id_a == id_b, "IDS CHANGED"
    ra, rb = parse(src).getroot(), parse(out).getroot()
    ua = list(iter_units(ra)); ub = list(iter_units(rb))
    assert len(ua) == len(ub), f"unit count {len(ua)} != {len(ub)}"
    bad_tokens = leftover = 0
    latin_units = []
    for i, (a, b) in enumerate(zip(ua, ub)):
        if len(TOKEN_RE.findall(a.text)) != len(TOKEN_RE.findall(b.text)):
            bad_tokens += 1
        if check_en_skill and EN_SKILL.search(b.text or ""):
            leftover += 1
        if prose_latin_hits(b.text):
            latin_units.append(i)
    print(f"OK structure+ids identical; units={len(ub)}; "
          f"token-count-mismatches={bad_tokens}; leftover-EN-skill-units={leftover}; "
          f"leftover-Latin-units={len(latin_units)} {latin_units}")
    return bad_tokens, leftover, latin_units

def map_brackets(text, mapping):
    """Apply token→token mapping to every [...] bracket in text, preserving +/-N modifiers."""
    def sub(m):
        inner = m.group(1)
        parts = re.split(r'(\s*[+\-]\s*\d+)', inner, maxsplit=1)
        tok = parts[0].strip()
        suf = parts[1] if len(parts) > 1 else ""
        return f"[{mapping.get(tok, tok)}{suf}]"
    return re.sub(r'\[([^\]]+)\]', sub, text)


def validate_parity(files):
    """All files must share identical sets of element IDs."""
    id_sets = []
    for f in files:
        _, ids = structural_signature(f)
        id_sets.append((f, set(ids)))
    ref_f, ref_ids = id_sets[0]
    bad = []
    for f, ids in id_sets[1:]:
        if ids != ref_ids:
            extra = ids - ref_ids
            miss = ref_ids - ids
            bad.append(f"  {os.path.basename(f)}: +{len(extra)} extra -{len(miss)} missing vs {os.path.basename(ref_f)}")
    if bad:
        print(f"PARITY FAIL:"); [print(b) for b in bad]
    else:
        print(f"parity OK: {len(ref_ids)} IDs across {len(files)} files")
    return bad


def validate_glossary_diff(on_xml, off_xml, skill_words):
    """terms-off must differ from terms-on only by reversed skill-word bracket substitutions.

    Applies the forward glossary (EN->native) to each off unit and checks it reproduces on.
    """
    on_units = list(iter_units(parse(on_xml).getroot()))
    off_units = list(iter_units(parse(off_xml).getroot()))
    assert len(on_units) == len(off_units), f"unit count mismatch {on_xml} vs {off_xml}"
    fwd = {k: v for k, v in skill_words.items() if k != "Random"}

    bad = []
    for i, (on_el, off_el) in enumerate(zip(on_units, off_units)):
        on_t = (on_el.text or "").strip()
        off_t = (off_el.text or "").strip()
        if on_t == off_t:
            continue
        if map_brackets(off_t, fwd) != on_t:
            bad.append(i)
    if bad:
        print(f"GLOSSARY-DIFF FAIL ({os.path.basename(off_xml)} vs {os.path.basename(on_xml)}): "
              f"{len(bad)} units have non-skill-word diffs: {bad[:10]}")
    else:
        print(f"glossary-diff OK: {os.path.basename(off_xml)} differs from on only in skill words")
    return bad


if __name__ == "__main__":
    cmd = sys.argv[1]
    if cmd == "extract":
        extract(sys.argv[2], sys.argv[3])
    elif cmd == "reinject":
        ru = json.load(open(sys.argv[3], encoding="utf-8"))
        reinject(sys.argv[2], ru, sys.argv[4])
    elif cmd == "validate":
        validate(sys.argv[2], sys.argv[3])
    elif cmd == "parity":
        sys.exit(0 if not validate_parity(sys.argv[2:]) else 1)
    elif cmd == "glossary-diff":
        import json as _json
        skill = _json.load(open(sys.argv[4], encoding="utf-8")).get("skill_words", {})
        sys.exit(0 if not validate_glossary_diff(sys.argv[2], sys.argv[3], skill) else 1)
