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

**Status:** done

- [x] Page: parchment texture, ink palette, stations layout (56 dp map thumb keyed by station name, display-font name, body) or single layout (kicker, title, fading rule, paragraph); card id bottom-right; 120 dp bottom padding
- [x] Footer art per deck (height, opacity, crop, sepia, alpha mask) never under text; Mystic Ruins cropped to its art band
- [x] Header: back arrow, 22×32 deck thumb, title mirrored from the activity title on page change, meta counts cards beneath the current page, 3 dp hue bar (Gate = accent)
- [x] Shuffle: shake 450 ms, relaunch the same deck at 420 ms with no window transition, flip-in; deck is reshuffled
- [x] Discard: 380 ms drop then the existing discard-and-finish; Back: flip-out then finish
- [x] Flip-in on open (back 260 ms and face 340 ms concurrent, 900 dp camera distance)
- [x] Bold bracket tokens and encounter text taps unchanged
- [x] Glossary panel: Book button (RU/BG only) toggles a panel above the text listing the tokens on this card with the other-language equivalent for the current terms mode; accent icon when open; asset built from the RU/BG glossary skill words
- [x] Terms toggle: Elder Sign 52×36, disabled in EN, filled when Native; switching to RU/BG resets it to Native before the switch; 12-frame reveal on changed strings only
- [x] Language switch on this screen: 19-frame glyph reveal in place; deck order and page position preserved
- [x] Discard pile screen: title "Discard", neutral hue, "Remove" header button firing the existing action, no footer art
- [x] Reduced motion: instant swaps
- [x] Built, installed, screenshotted on the phone in EN, RU, BG (Merged), region and single decks, discard pile — `docs/card-{en,ru,bg,bg-off}.png`, `docs/card-single.png`, `docs/discard-pile.png`

## Notes

- **The pager's child is not the card layout.** The support library wraps each fragment's view in a
  `NoSaveStateFrameLayout`, so the hierarchy-change listener finds the page by `cardScroll` and
  takes its parent, rather than testing the child's type.
- **Stations or single is read off the loader's `PASS` marker**, the same test `CardView` itself
  makes. That is per card, not per deck, so the discard pile lays each of its cards out the way its
  own deck would.
- **Map tokens are keyed by deck and slot** (`Fx.mapKey`), not by the station name: the names are
  localized and the art file names are not. The order is the card XML's `TOP/MIDDLE/BOTTOM_HEADER`,
  which is *not* the order the deck button lists the same three stations in. The discard pile shows
  no tokens - a discarded card no longer says which deck slot it came from.
- **Deck titles are new `rd_` strings** (`rd_deck_gate`, `rd_deck_research`, `rd_deck_special`, …).
  Ticket 03 could read them off the deck button; there is no button on this screen, and the RU and
  BG trees carry those labels inline in their layout rather than as `btn_*` resources.
- **The glossary ships as one string, `rd_terms_map`** (`EN=NATIVE|…`, empty in English) rather than
  a new asset and a loader for it. It also decides the Book button: a language with no map has
  nothing to show. The pairs are the locked `skill_words` from `build/glossary_{ru,bg}.json`.
- **The footer's own handlers are replaced** so a switch can be wrapped in the reveal - snapshot,
  call the activity's `setLangXx`, re-read this screen's own strings, replay. They are looked up
  inside the footer, not through the activity: at that moment the footer is detached from the tree.
- **The glyph reveal lands here** (`Fx.morph`, self-checked, plus `Reveal`) because this is the
  first screen that switches language without recreating. Ticket 07 replays the same engine.
- **PASS / FAIL stay English.** `CardLoader` writes those two markers as literals, not as card text
  or a resource; they are now set as the design's small tracked labels but not translated. Changing
  that is a bytecode edit outside this ticket.
- **Review fixes.** The single-card kicker is re-read on a language switch like every other
  string this screen owns (it lives on the page, which a switch never recreates, so it used to
  scramble through the reveal and resolve back to the English deck name). A new switch stops the
  reveal in flight first: a 12-frame terms reveal started during a 19-frame language reveal would
  finish first and then be overwritten by the older one's stale target. The Book button now follows
  the card as well as the language, so it is not offered on a card that prints no skill token. The
  back arrow carries a content description - it replaces the ActionBar's Up button, which had one.
- `Ui.CoverImageView` is no longer `final`: the footer art extends it to draw the design's
  `DST_IN` gradient mask over its own layer.
