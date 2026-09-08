# 03 — Expedition-empty null guard

**What to build:** The board's expedition tile can be dressed for an empty expedition deck even if the current-expedition label has not yet been populated (null) — the merged app's language layer sets it during activity creation, and the comparison must not depend on that ordering. This is the same receiver-first `equals` pattern that crashed the Expedition Deck screen in 8.0; flip it so the constant is the receiver.

No behaviour change when the label is present.

**Blocked by:** None — can start immediately.

**Status:** done (empty-deck render not reachable on device; see note)

- [x] The expedition-empty check in the board's fx layer never calls a method on the possibly-null current-expedition value
- [x] The merged build's bytecode guard still finds exactly one `"EMPTY"` marker
- [x] The board renders for a game whose expedition deck is not empty (merged RU, BG, RU apps)
- [ ] The board renders for a game whose expedition deck is empty - not reached on device: removing
      every location from the Expedition Deck advances the current expedition instead of emptying
      the deck, so the empty branch has no UI route. Covered by review only.
