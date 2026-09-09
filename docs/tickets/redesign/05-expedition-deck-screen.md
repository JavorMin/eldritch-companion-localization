# 05 — Expedition Deck screen

**What to build:** Over a sepia world map, the screen shows the active expedition in a gold slot
with its map thumbnail, then the deck order as rows with number, map thumbnail and name, tagged
Current or Removed. Tapping a row selects it; Set as next lifts the row into the slot and returns
to the table; one contextual button reads Remove or Return. Removed locations are struck through
and greyed. A compass swings gently in the header. The Current label is localized.

**Blocked by:** 01 — Pipeline proof.

**Status:** done

- [x] World map at .18 with sepia and gradient; header with back arrow, display-font title, compass swinging −6°↔+7° over 5 s
- [x] Active slot: gold border and tint, 44 dp map thumbnail, kicker, name; reads the active expedition
- [x] Rows built from the hidden radio group's children: numeral, 32 dp thumbnail (grayscale when removed), name, Current/Removed tags; tap checks the radio and highlights the row
- [x] Set as next: rise animation 380 ms → existing handler → finish after 520 ms; the Expedition deck's top card is the chosen location
- [x] Contextual Remove/Return button: label follows the selected row's state; strike-through 300 ms on remove; existing handlers still remove/return cards
- [x] Both buttons disabled with no selection
- [x] "Current" label uses the localized string, not the hardcoded English
- [x] Segmented footer in Merged; stripped in RU/BG
- [x] Built, installed, screenshotted on the phone in EN, RU, BG (Merged) - `docs/exp-{en,ru,bg}.png`
