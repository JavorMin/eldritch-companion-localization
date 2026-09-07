# 03 — Main deck table

**What to build:** The deck table shows the Ancient One's art and name in a header with an End game
button, and every deck as a tile carrying its encounter-back art, colour edge, title and subtitle.
Region tiles list their stations; Research names the Ancient One; Expedition names the active
expedition and carries a pencil button that opens the Expedition Deck screen; expansion and Special
decks appear only when in play. Empty decks are dimmed and tagged. The Discard row shows the count
and pulses when a card lands. Tiles deal in on first appearance and respond to touch.

**Blocked by:** 01 — Pipeline proof.

**Status:** done

- [x] Header 132 dp: hero art from the Ancient One key (localized display name in RU/BG), kicker, name in the display font, "End game" ghost button firing the existing end-game action; meteors confined to the header band
- [x] Two-column tile grid that skips hidden tiles; Gate and Discard span both columns; sizes 108 / 88 / 76 / 44 dp per design
- [x] Every deck tile keeps its id and draw handler; per-deck hue, art, crop and opacity per the prototype table; expansion decks and Special 1–3 styled with the extended art set and brightened legacy hues
- [x] Station subtitles localized; Research subtitle = display name; Expedition title = active expedition
- [x] Expedition tile: 40 dp glass pencil button opens the Expedition Deck screen; the rest of the tile draws; content description = the Customize string
- [x] Empty deck: tile dimmed with an "Empty" tag; existing toast unchanged
- [x] Discard row: dashed, trash icon, "Discard · N"; on resume after a discard the row pulses and the count ticks
- [x] Deal-in 45 ms stagger on creation only; press scale/brighten and 450 ms pulse ring; navigation after 170 ms
- [x] Deck visibility gating and Special labels behave exactly as before with every expansion combination
- [x] Built, installed, screenshotted on the phone in EN, RU, BG (Merged) — `docs/main-{en,ru,bg}.png`

## Notes

- **Station subtitles come from the deck's own button string**, not from a fresh read of the card
  XML headers. `btn_americas` … `btn_dreamlands` already hold the three localized station names;
  the tile only swaps the separator for the design's middle dot (`Fx.stations`, self-checked). One
  source, and it is the same state carrier the tile skins.
- **The header band carries meteors only, no star field.** The prototype's Main header is the hero
  art plus the meteor element; the star layer is Setup and End game. `SkyView.band()` is that mode.
- **"Empty" applies where a deck can actually run out**: the Expedition tile (`EMPTY_LABEL`) is
  dimmed and tagged, and the Discard row is dimmed at 0 — its count already reads "· 0". Every
  other deck reshuffles itself the moment it is asked for, so probing one would reshuffle it.
- **Special 1–3** are 76 dp title-only tiles on the general back, keeping their data-driven labels.
- **Deck titles come off the button, not out of `strings.xml`.** Only the merged tree has the
  `btn_*` / `label_empty` resources; the RU and BG trees carry those labels inline in the layout,
  so `Ui.str(a, "btn_gate")` would have thrown there the moment ticket 08 ran the apply script on
  them. Gate, Research, Antarctica Research, Disaster, Devastation and Discard read `getText()`;
  the Empty tag became `rd_tag_empty`, merged into all three trees like every other `rd_` string.
- **The grid is built at the end of `onResume`, not in `attach`**: `onCreate` decides which decks
  are in play *after* the hook runs, and `onResume` is where the activity refreshes the Expedition,
  Mystic Ruins and Dream-Quest labels. Later resumes only re-read the labels and the discard count.
- The End game button fires the activity's real menu action (menu inflated into a `PopupMenu`'s
  `Menu` to get a genuine `MenuItem`). The full-screen confirmation is ticket 06.
- `fx_compile.ps1` now passes `-encoding UTF-8`; non-ASCII in fx sources stays written as `\uXXXX`.
