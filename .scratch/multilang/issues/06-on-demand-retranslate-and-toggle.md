# 06 — On-demand in-place re-translation + toggle

**What to build:** Changing language or the toggle mid-game re-renders the current card
and all decks with no loss of the discard pile or draw order.

**Blocked by:** 05.

**Status:** ready-for-agent

- [ ] Re-translate overwrites card text by identifier across all decks, including the discard pile (ADR-0001)
- [ ] Discard pile and draw order preserved across a switch; current card re-renders in place
- [ ] Footer flag + toggle wired: set state → apply locale → re-translate → refresh current screen
- [ ] Toggle enabled on RU/BG, greyed on English; on by default
