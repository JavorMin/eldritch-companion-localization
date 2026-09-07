# 07 — Language switch reveal on recreating screens

**What to build:** In the Merged app, switching language on Setup, Main or the Expedition Deck
resolves every visible label through the arcane glyph reveal, even though those screens rebuild
themselves on switch. Game state is untouched by the switch.

**Blocked by:** 02 — Setup screen; 03 — Main deck table; 05 — Expedition Deck screen.

**Status:** ready-for-agent

- [ ] Segmented control taps snapshot visible strings by view id before the existing switch handler runs
- [ ] The rebuilt screen replays the 19-frame reveal from old to new strings (identical strings still cycle); accent glyph band, faint violet text shadow during the reveal
- [ ] Content descriptions exempt; card text on the deck table not involved
- [ ] Deck order, discard pile and active expedition unchanged across a switch on every screen
- [ ] Reduced motion: instant swap on all screens; iris, flips, meteors and reveals skipped app-wide
- [ ] Verified on the phone EN → RU → BG → EN on each of the three screens
