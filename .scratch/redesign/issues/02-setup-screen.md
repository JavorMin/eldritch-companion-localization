# 02 — Setup screen

**What to build:** Setup opens on a night sky with twinkling stars and the occasional shooting
star. The header shows the chosen Ancient One's art and cross-fades on change. Ancient Ones are
picked from a horizontal row of round portraits (plus a Random cell) that only lists the enabled
expansions' deities, with localized display names in RU/BG. Expansion rows carry their glyph and an
accent checkbox; dependent rows collapse and expand with their parent. Start is primary, Continue
secondary and only present with a saved game; the Merged app keeps the EN/RU/BG segmented control.
Start closes an iris to black and Main opens with an iris.

**Blocked by:** 01 — Pipeline proof.

**Status:** ready-for-agent

- [ ] Star field: four seeded layers, two twinkle loops, bottom mask; meteors every 2.5–7.5 s within the design bounds
- [ ] Hero header with lighten blend, gradient, kicker row and "New game" in the display font; 600 ms cross-fade on pick
- [ ] Portrait row mirrors the hidden spinner's entries (including after expansion changes) and selects by index; selected cell glows; subline names the expansion
- [ ] Random cell present; pressing Start with Random selected starts a game with a random enabled Ancient One; Setup still shows Random afterwards
- [ ] RU/BG display names from the glossary transliterations; the English key still drives the game (no crash on Start for every Ancient One)
- [ ] All 16 Ancient Ones have hero and portrait art
- [ ] Expansion rows 42 dp with glyphs; dependent rows 36 dp, hidden until the parent is checked, collapse (280 ms) and uncheck when the parent is unchecked; checkbox pop
- [ ] Start / Continue / segmented footer per design; Continue visibility unchanged; active language shown as the selected segment
- [ ] Start: 120 ms press hand-off, iris close, Main opens with iris open
- [ ] Rotation keeps choices; reduced motion skips iris and meteors
- [ ] Built, installed, screenshotted on the phone in EN, RU, BG (Merged)
