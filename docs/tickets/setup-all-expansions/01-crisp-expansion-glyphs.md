# 01 — Crisp expansion glyphs

**What to build:** On the Setup screen each expansion row shows its real symbol instead of a white blob. The glyph is drawn inverted the way the approved prototype drew it (`invert(.9)`): the black glyph becomes near-white with its interior detail intact, and the white outline turns near-black so it disappears into the night sky while still separating the glyph from any star behind it. Base keeps its Elder Sign vector untouched. No image assets change and the glyph stays 20 dp.

The change goes through the pipeline: fx compile with self-checks, apply to the merged tree, build, install on the attached phone.

**Blocked by:** None — can start immediately.

**Status:** ready-for-agent

- [ ] Forsaken Lore, Mountains of Madness, Strange Remnants, Under the Pyramids, Signs of Carcosa, The Dreamlands, Cities in Ruin and Masks of Nyarlathotep each show a distinguishable symbol with interior detail on the phone
- [ ] The Base row's Elder Sign looks exactly as before
- [ ] A Setup screenshot side by side with `docs/setup-en.png` shows the detail restored and nothing else moved
- [ ] The fx compile self-checks pass and the merged app installs and opens Setup without a fatal in logcat
