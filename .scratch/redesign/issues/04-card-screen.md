# 04 — Card screen

**What to build:** A drawn card appears on parchment under a dark header showing the deck, its
back thumbnail, "Card <id> · <n> left", Shuffle, Discard and (in RU/BG) a Book button. Region cards
show three stations with round map thumbnails; single decks show a centred title and paragraph;
the deck's back fades in at the bottom. The pager through the deck still works. Shuffle shakes the
card and flips in the new top card without leaving the screen; Discard drops the card and returns
to the table; Back flips out. The glossary panel explains the bracket tokens on this card. The
Merged footer has the segmented control and the Elder Sign terms toggle, which resets to Native on
a language switch; language and terms changes resolve through the glyph reveal in place. The
Discard pile screen shares the look with a Remove action.

**Blocked by:** 01 — Pipeline proof.

**Status:** ready-for-agent

- [ ] Page: parchment texture, ink palette, stations layout (56 dp map thumb keyed by station name, display-font name, body) or single layout (kicker, title, fading rule, paragraph); card id bottom-right; 120 dp bottom padding
- [ ] Footer art per deck (height, opacity, crop, sepia, alpha mask) never under text; Mystic Ruins cropped to its art band
- [ ] Header: back arrow, 22×32 deck thumb, title mirrored from the activity title on page change, meta counts cards beneath the current page, 3 dp hue bar (Gate = accent)
- [ ] Shuffle: shake 450 ms, relaunch the same deck at 420 ms with no window transition, flip-in; deck is reshuffled
- [ ] Discard: 380 ms drop then the existing discard-and-finish; Back: flip-out then finish
- [ ] Flip-in on open (back 260 ms and face 340 ms concurrent, 900 dp camera distance)
- [ ] Bold bracket tokens and encounter text taps unchanged
- [ ] Glossary panel: Book button (RU/BG only) toggles a panel above the text listing the tokens on this card with the other-language equivalent for the current terms mode; accent icon when open; asset built from the RU/BG glossary skill words
- [ ] Terms toggle: Elder Sign 52×36, disabled in EN, filled when Native; switching to RU/BG resets it to Native before the switch; 12-frame reveal on changed strings only
- [ ] Language switch on this screen: 19-frame glyph reveal in place; deck order and page position preserved
- [ ] Discard pile screen: title "Discard", neutral hue, "Remove" header button firing the existing action, no footer art
- [ ] Reduced motion: instant swaps
- [ ] Built, installed, screenshotted on the phone in EN, RU, BG (Merged), region and single decks, discard pile
