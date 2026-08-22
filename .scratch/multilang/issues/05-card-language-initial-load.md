# 05 — Card language on initial load

**What to build:** Starting a new game loads the card text in the selected language and
toggle variant.

**Blocked by:** 01, 02, 03.

**Status:** ready-for-agent

- [ ] Five card files bundled into the app; glossary-toggle state persisted + mirrored to process-global state
- [ ] Shared parse-to-map helper extracted (prefactor) and reused by the loader
- [ ] Loader selects the correct card file from language + toggle
- [ ] A new game shows cards in the selected language/variant
