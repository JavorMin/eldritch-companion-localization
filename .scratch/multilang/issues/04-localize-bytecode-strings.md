# 04 — Localize the bytecode-embedded UI strings

**What to build:** The remaining ~8 UI strings that live in bytecode also switch with the
flag, so UI localization is complete.

**Blocked by:** 03.

**Status:** done

- [x] Spinner "Random", the "Choose At Least One Expansion" validation, and the runtime deck labels/toasts switch language via resource lookups
- [x] Ancient-One dropdown remains English in all languages (ADR-0002)
- [x] Occurrence-count assertions guard each conversion (fail loudly if the English source changes)
- [x] Location-button prefixes (`EXPEDITION [`, `Mystic Ruins [`, `Dream-Quest [`) and the
      two empty-deck toasts converted 2026-09-06 by `build/localize_ui_strings.py` — the
      buttons now render from `btn_expedition` / `btn_mystic_ruins` / `btn_dream_quest`
      with the location substituted for the `LOCATION` placeholder, so no English text is
      left in EldritchCompanion's bytecode. `build/assert_bytecode_localized.py` guards
      all nine literals.
