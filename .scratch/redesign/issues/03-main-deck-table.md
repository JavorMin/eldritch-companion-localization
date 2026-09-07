# 03 — Main deck table

**What to build:** The deck table shows the Ancient One's art and name in a header with an End game
button, and every deck as a tile carrying its encounter-back art, colour edge, title and subtitle.
Region tiles list their stations; Research names the Ancient One; Expedition names the active
expedition and carries a pencil button that opens the Expedition Deck screen; expansion and Special
decks appear only when in play. Empty decks are dimmed and tagged. The Discard row shows the count
and pulses when a card lands. Tiles deal in on first appearance and respond to touch.

**Blocked by:** 01 — Pipeline proof.

**Status:** ready-for-agent

- [ ] Header 132 dp: hero art from the Ancient One key (localized display name in RU/BG), kicker, name in the display font, "End game" ghost button firing the existing end-game action; stars and meteors confined to the header band
- [ ] Two-column tile grid that skips hidden tiles; Gate and Discard span both columns; sizes 108 / 88 / 76 / 44 dp per design
- [ ] Every deck tile keeps its id and draw handler; per-deck hue, art, crop and opacity per the prototype table; expansion decks and Special 1–3 styled with the extended art set and brightened legacy hues
- [ ] Station subtitles read from the card XML headers (localized); Research subtitle = display name; Expedition title = active expedition
- [ ] Expedition tile: 40 dp glass pencil button opens the Expedition Deck screen; the rest of the tile draws; content description = the Customize string
- [ ] Empty deck: tile dimmed with an "Empty" tag; existing toast unchanged
- [ ] Discard row: dashed, trash icon, "Discard · N"; on resume after a discard the row pulses and the count ticks
- [ ] Deal-in 45 ms stagger on creation only; press scale/brighten and 450 ms pulse ring; navigation after 170 ms
- [ ] Deck visibility gating and Special labels behave exactly as before with every expansion combination
- [ ] Built, installed, screenshotted on the phone in EN, RU, BG (Merged)
