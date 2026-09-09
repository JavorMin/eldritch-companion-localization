# 05 — Validator: leftover-Latin-in-prose check

**What to build:** An automated guard that fails the card pipeline if any English
prose leaks into a translated unit — the exact class of miss that shipped in the
Russian build ("…recognize allusions to…"). Prefactor that makes ticket 06 safe.

**Blocked by:** None — can start immediately.

**Status:** ready-for-agent

- [ ] `cards_pipeline.py::validate()` gains a check that flags any translated leaf unit still containing a run of Latin letters outside `[...]` tokens.
- [ ] The check reports the offending unit indices and a count, and the count must be zero for the build to proceed.
- [ ] Running the extended validator against the existing Russian `work/assets/cards.xml` demonstrates it would have caught the known RU leak (sanity check of the check itself).
