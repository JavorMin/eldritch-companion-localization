# 06 — Bulgarian card translation

**What to build:** All 1086 cards (3634 leaf text units) translated to Bulgarian and
reinjected into the Bulgarian tree, with the full validator passing — the substance
of the localization.

**Blocked by:** 01 — Installable Bulgarian shell; 04 — Locked glossary; 05 — Validator leftover-Latin check.

**Status:** ready-for-agent

- [ ] The English `build/batches/batch_NN.json` files are reused directly (no re-extract); a Workflow fan-out (one agent per batch, glossary injected) produces `build/batches/batch_NN.bg.json` for all 21 batches.
- [ ] Translations preserve every `[...]` token exactly, render skill words in the locked uppercase Bulgarian, and transliterate entity proper names per the glossary; XML element tags stay ASCII.
- [ ] Translations are reinjected into `work_bg/assets/cards.xml` via the existing pipeline.
- [ ] `cards_pipeline.py::validate()` passes with zero failures across all checks: identical tag/id structure, preserved per-unit token counts, zero leftover English skill words, and zero leftover-Latin prose.
