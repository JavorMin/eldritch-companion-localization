# 06 — End game overlay

**What to build:** Pressing End game on the deck table opens a full-screen confirmation over the
night sky: the Ancient One's art in a top band with an X, the launcher icon with a glow, the
Ancient One's display name, "End this game?", a short warning, a danger-styled End game button and
Keep playing. Confirming irises to black, discards the saved game and opens Setup with an iris and
the stars fading in layer by layer.

**Blocked by:** 02 — Setup screen; 03 — Main deck table.

**Status:** ready-for-agent

- [ ] Overlay on Main with sky, stars, meteors; 42 % hero band with X; tapping the band or X closes
- [ ] Content column per design: icon 44 dp with accent glow, kicker, title in the display font, rule, body
- [ ] Danger primary "End game" (red text/border/tint) and secondary "Keep playing", pinned bottom
- [ ] Confirm: iris close → existing end-game action (saved game removed, Continue disappears) → Setup opens with iris open and star layers fading in (0.9 s, 0.25 s stagger)
- [ ] Reduced motion: no iris, 150 ms fades
- [ ] Built, installed, screenshotted on the phone in EN, RU, BG (Merged)
