# 07 — Language switch reveal on recreating screens

**What to build:** In the Merged app, switching language on Setup, Main or the Expedition Deck
resolves every visible label through the arcane glyph reveal, even though those screens rebuild
themselves on switch. Game state is untouched by the switch.

**Blocked by:** 02 — Setup screen; 03 — Main deck table; 05 — Expedition Deck screen.

**Status:** done

- [x] Segmented control taps snapshot the visible strings before the existing switch handler runs
      (in tree order, not by view id: the redesign builds its labels in code, without ids)
- [x] The rebuilt screen replays the 19-frame reveal from old to new strings (identical strings still cycle); accent glyph band, faint violet text shadow during the reveal
- [x] Content descriptions exempt; card text on the deck table not involved
- [x] Deck order, discard pile and active expedition unchanged across a switch on every screen
- [x] Reduced motion: instant swap on all screens; iris, flips, meteors and reveals skipped app-wide
- [x] Verified on the phone EN → RU → BG → EN on each of the three screens
