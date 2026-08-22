# 04 — Localize the bytecode-embedded UI strings

**What to build:** The remaining ~8 UI strings that live in bytecode also switch with the
flag, so UI localization is complete.

**Blocked by:** 03.

**Status:** done

- [x] Spinner "Random", the "Choose At Least One Expansion" validation, and the runtime deck labels/toasts switch language via resource lookups
- [x] Ancient-One dropdown remains English in all languages (ADR-0002)
- [x] Occurrence-count assertions guard each conversion (fail loudly if the English source changes)
