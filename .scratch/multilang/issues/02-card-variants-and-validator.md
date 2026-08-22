# 02 — Card variants + validator gate

**What to build:** The locked extended glossary and the five validated card files, so the
data the runtime will select from exists and is proven correct. Data layer only — no
runtime code.

**Blocked by:** None — can start immediately (parallel with 01).

**Status:** done

- [x] Glossary extended with card-type + condition keywords and maintainer-approved (locked)
      → glossary_bg.json + glossary_ru.json created with conditions + card_types sections
- [x] Five card files generated: English; Russian terms-on/terms-off; Bulgarian terms-on/terms-off
      → build/cards/cards.{en,ru.on,ru.off,bg.on,bg.off}.xml
- [x] Validator extended with identifier-set parity across all five files
      → cards_pipeline.validate_parity()
- [x] Validator extended with glossary-only-diff (each variant differs from base only in approved terms)
      → cards_pipeline.validate_glossary_diff()
- [x] All five files pass the full validator (structure, per-unit token counts, leftover-Latin)
      → all zero mismatches/leaks on 3634 units
