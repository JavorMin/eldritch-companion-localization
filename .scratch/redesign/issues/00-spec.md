# 00 — Spec: Redesign: night-sky chrome, art deck tiles, parchment cards, motion

**Triage:** ready-for-agent
**Source:** `design/DDesign_handoff_eldritch_companion/` (README, PLAN, HTML prototype, curated art);
`design/wiki-assets/` (art library). Plan and decisions: `~/.claude/plans/polished-foraging-mango.md`.
**Status:** open

## Problem Statement

The three Eldritch Companion apps (Merged, RU, BG) still look like the 2014 original: a Holo Light
column of flat coloured buttons, a plain black-on-white card, a radio list for the Expedition deck.
Nothing on screen evokes the game on the table. The Ancient One is a dropdown of English names,
decks are labels rather than the encounter backs players recognise, expansion choices are a wall of
checkboxes, and every transition is a hard cut. The owner has approved a high-fidelity redesign
("Hybrid": dark night-sky chrome with the encounter card as the one light object) and wants it in
all three apps, built and checked on a real phone.

## Solution

Recreate the approved prototype pixel-close in the existing apps: a night sky with stars and the
occasional shooting star behind Setup and End game; a hero header showing the chosen Ancient One's
art; a horizontal portrait picker for Ancient Ones (with Random); expansion rows with their glyphs
and collapsing dependent rows; a two-column grid of deck tiles carrying the real encounter-back art;
a parchment card screen with round station map thumbnails, a glossary panel for the bracket tokens,
and a dark header with Shuffle / Discard; an Expedition Deck screen over a sepia world map with an
active-expedition slot and tappable location rows; a full-screen End game confirmation; and a
motion system (press pulse, deal-in, card flip, discard drop, iris, glyph reveal on language switch).
The Merged app keeps its language footer and terms toggle; the RU and BG apps get the same screens
without them. The game logic is untouched.

## User Stories

### Setup
1. As a player, I want the Setup screen to open on a night sky with the chosen Ancient One's art in the header, so that starting a game feels like opening the box.
2. As a player, I want to pick the Ancient One from a row of round portraits with names, so that I can recognise the deity instead of reading a dropdown.
3. As a player, I want the portrait row to only contain Ancient Ones from the expansions I enabled, so that I never pick one whose decks are missing.
4. As a player, I want a Random cell in the portrait row, so that the app chooses an Ancient One for me from the enabled expansions when I press Start.
5. As a player, I want the selected portrait to glow and a subline to tell me which expansion it belongs to, so that I know what I chose.
6. As a player, I want the header art to cross-fade when I change my pick, so that the choice feels immediate.
7. As a Russian or Bulgarian player, I want Ancient One display names in my language, so that the picker reads naturally, while the app keeps working internally.
8. As a player, I want each expansion row to show its symbol and a clear checkbox, so that I can find an expansion at a glance.
9. As a player, I want dependent options (Antarctica board, Cosmic Alignment, Egypt board, Litany of Secrets, Dreamlands board) to appear only when their parent expansion is checked and to collapse when it is unchecked, so that the list stays short.
10. As a player, I want Start to be the prominent action and Continue to appear only when a saved game exists, so that I do not restart by accident.
11. As a player, I want pressing Start to close an iris to black and open on the deck table, so that the game start feels like a scene change.
12. As a player, I want my expansion and Ancient One choices to survive rotation, so that I do not redo them.

### Main deck table
13. As a player, I want the deck table header to show the Ancient One's art and name, so that I always know which game I am in.
14. As a player, I want every deck as a tile carrying its real encounter-back art and a colour edge, so that I find the deck the same way I would on the table.
15. As a player, I want region tiles to list their three stations, so that I pick the right region for my investigator's location.
16. As a player, I want the Research tile to name the Ancient One and the Expedition tile to name the active expedition, so that special decks tell me what they hold.
17. As a player, I want expansion decks (Antarctica West/East, Africa, Egypt, Dreamlands, Antarctica Research, Special 1–3, Disaster, Devastation) to appear as tiles with matching art only when their expansion or Ancient One is in play, so that the table stays uncluttered.
18. As a player, I want the Special deck tiles to keep their data-driven labels, so that prelude decks are named correctly.
19. As a player, I want a small pencil button on the Expedition tile that opens the Expedition Deck screen, so that reordering does not require a separate button row.
20. As a player, I want an empty deck's tile to look dimmed and say Empty, so that I do not tap a deck with nothing in it.
21. As a player, I want a Discard row that shows the discard pile count, so that I know how many cards are out.
22. As a player, I want the Discard row to pulse and its count to tick when I come back from discarding a card, so that I get confirmation.
23. As a player, I want tiles to deal in with a stagger when the table first appears, so that the screen feels alive without slowing me down.
24. As a player, I want a press to squash the tile and release to send a pulse ring before the deck opens, so that taps feel acknowledged.
25. As a player, I want an End game button in the header, so that I do not hunt for a menu.

### Card screen
26. As a player, I want a drawn card on parchment with the deck's colour bar and a dark header, so that the card is the one bright object on screen.
27. As a player, I want region cards to show three stations, each with a round map thumbnail and its name in the display font, so that I find my station instantly.
28. As a player, I want single-encounter decks (Gate, Research, Expedition, Mystic Ruins, Dream-Quest, Disaster, Devastation) laid out as a centred title and paragraph, so that the card reads like the physical one.
29. As a player, I want the deck's back art to fade in at the bottom of the card without sitting under text, so that the card stays legible.
30. As a player, I want the header to show the deck name and "Card <id> · <n> left", so that I know where I am in the deck.
31. As a player, I want to swipe through the rest of the deck as I can today, so that the redesign does not remove a feature I use.
32. As a player, I want Shuffle to shake the card and flip in the new top card while staying on the card screen, so that a reshuffle feels like one.
33. As a player, I want Discard to drop the card away and return me to the table, so that discarding feels physical.
34. As a player, I want Back to flip the card out and return to the table, so that leaving feels consistent.
35. As a player, I want bracketed skill tests such as [LORE + 1] to stay bold, so that tests stand out as they do today.
36. As a Russian or Bulgarian player, I want a Book button that opens a glossary panel listing the bracket tokens on this card with their equivalent in the other language, so that I can match the app to the physical edition on the table.
37. As an English player, I want no Book button, so that the header is not cluttered with a panel that has nothing to show.
38. As a Merged-app player, I want the Elder Sign terms toggle to switch between Native and English skill terms, greyed in English, so that the card matches my physical edition.
39. As a Merged-app player, I want switching to RU or BG to reset the terms toggle to Native, so that a language switch is a fresh start.
40. As a player, I want the Discard pile screen to look like the card screen with a Remove action, so that reviewing discards is consistent.

### Expedition Deck
41. As a player, I want the Expedition Deck screen to show the active expedition in a gold slot with its map thumbnail, so that I know where the next expedition is.
42. As a player, I want every location as a row with number, map thumbnail and name, tagged Current or Removed, so that I see the deck's state at a glance.
43. As a player, I want to tap a row to select it and then Set as next, which lifts the row into the slot and returns me to the table, so that reordering is one gesture.
44. As a player, I want one contextual button that reads Remove or Return depending on the selected location, so that I never see an action that does not apply.
45. As a player, I want removed locations struck through and greyed, so that removal is unmistakable.
46. As a player, I want the buttons disabled until I select a row, so that I cannot act on nothing.
47. As a player, I want a compass token swinging gently in the header, so that the screen has a touch of life.
48. As a Russian or Bulgarian player, I want the "Current" label localized, so that the screen is not half English.

### End game
49. As a player, I want End game to open a full-screen confirmation over the night sky with the Ancient One's art, so that I understand it is the end.
50. As a player, I want the confirmation to state that deck order, discards and the expedition deck are lost, so that I know the cost.
51. As a player, I want a danger-styled End game button and a Keep playing button, so that the safe choice is obvious.
52. As a player, I want tapping the art band or the X to close the confirmation, so that a mis-tap costs nothing.
53. As a player, I want confirming to iris to black and open on Setup with the stars fading in, so that the game ends with a scene change.

### Language and motion (Merged app)
54. As a Merged-app player, I want the EN / RU / BG segmented control on every screen, so that I can switch mid-game as today.
55. As a Merged-app player, I want a language switch to resolve every label and card text through a brief arcane glyph reveal, so that the switch feels intentional rather than a flicker.
56. As a Merged-app player, I want draw order and discard piles preserved across a switch, so that switching language never costs game state.
57. As a player with animations disabled in system settings, I want instant swaps instead of iris, flips and reveals, so that the app respects my accessibility choice.

### Owner / maintainer
58. As the owner, I want the redesign to reach the RU and BG apps too, so that all three installs look the same.
59. As the owner, I want the RU and BG apps to have no language footer or terms toggle, so that single-language apps stay single-language.
60. As the maintainer, I want one idempotent script that applies the redesign to any decompiled tree, so that the RU/BG rebuild flow stays what it is.
61. As the maintainer, I want the Merged app's patch to remain the single source of truth, so that the reproducible build script still works unchanged.
62. As the maintainer, I want new view code written in Java and compiled into smali by a script, so that I never hand-write smali for UI.
63. As the maintainer, I want the activities touched by one hook line each, so that game logic diffs stay reviewable.
64. As the maintainer, I want the apps to require Android 5.0 and carry version 9.0, so that the redesign installs as an upgrade and can use vector icons.
65. As the maintainer, I want README screenshots and a credits line for the wiki art, so that the repository documents what ships.
66. As the maintainer, I want the domain vocabulary in a CONTEXT.md, so that later work uses the same words.

## Implementation Decisions

- **Architecture.** A Java "fx" layer (views, animations, per-screen attach helpers) is compiled
  with javac against the SDK android.jar, dexed with d8, disassembled with the baksmali bundled in
  apktool, and injected into each decompiled tree. Each activity's onCreate (and Main's onResume)
  gains one static hook call after the layout is set. No AppCompat or other library is added; the
  theme becomes a Holo NoActionBar dark theme with the design's window and status-bar colours.
- **State carriers.** Existing widgets stay in the layouts, hidden where the design replaces them:
  the Ancient One Spinner, the expansion CheckBoxes, the Expedition RadioGroup, the options menu
  items. New views render the design and drive these widgets (select spinner index, check radio,
  invoke the menu handler with a stub MenuItem). Every existing view id and every `onClick`
  handler name survives, so game logic is untouched.
- **Apply script.** One idempotent Python script applies the redesign to any tree: copies the fx
  smali and resources, appends fixed resource ids, inserts the hooks, raises minSdk to 21, sets
  version 9.0 / code 13. For the Merged tree the result is snapshotted into the patch; for RU/BG
  the script runs on a fresh decompile of the shipped APK. The language footer and terms toggle
  are wrapped in marker comments and stripped for RU/BG. Layout-large duplicates are removed.
- **Compile-only stubs.** The Java layer compiles against hand-written stubs of the few app
  members it touches (deck access, config, per-activity handlers); stubs are never dexed.
- **Resources.** Colours, dimensions, drawables, vector icons (Phosphor paths, Elder Sign path from
  the prototype), and nodpi art copied from the prototype assets with folder prefixes; the nine
  Ancient Ones the prototype lacks come from the wiki library (same dimensions). New EN strings use
  the design copy; RU/BG strings are drafted with locked glossary terms and reviewed on the phone.
- **Random Ancient One.** A Random cell is added by the fx layer; at Start it selects a uniformly
  random entry of the spinner's adapter before delegating to the existing start handler. Setup
  keeps showing Random; the saved game carries the concrete Ancient One key.
- **Ancient One display names.** RU/BG show the transliterations from the glossary; the English
  key remains the app's identifier and drives deck tags.
- **Deck tiles.** A two-column grid that skips hidden children so the existing visibility gating
  works. Per-deck table: hue, art, crop, subtitle source (stations from the card XML headers,
  Research = display name, Expedition = active expedition). Antarctica West uses the mountain
  back, East the outpost back; Special decks reuse the general back. Empty decks dim with an
  Empty tag. Deal-in on creation only.
- **Card screen.** The pager over the deck is kept. Header title mirrors the activity title via a
  wrapping page-change listener; meta counts cards beneath the current page. Shuffle = shake, then
  finish and relaunch the same deck with no window transition so the flip-in covers it. Discard =
  drop, then existing finish. Existing bold-bracket formatting and encounter click handling stay.
- **Glossary panel.** Ships the skill-word map from the RU/BG glossary as an asset; the panel lists
  only tokens on the current card, mapped to the other language for the current terms mode. Hidden
  in EN.
- **Terms toggle.** Forced to Native on every switch to RU/BG by writing the preference before
  delegating to the existing switch handler.
- **Expedition Deck.** Rows are built from the RadioGroup's runtime children; a tap checks the
  radio. Two buttons: Set as next, and one contextual Remove/Return; both delegate to the existing
  handlers after their animations. The hardcoded "Current: " label becomes the localized string.
- **End game.** Overlay view on Main; confirm runs the iris then the existing end-game menu handler.
  Setup opens with iris and star fade-in when launched from an end.
- **Language switch.** On screens that recreate, strings are snapshotted by view id before the
  switch and the glyph reveal runs in the new instance; the card screen reveals in place. Timings
  follow the prototype script where the README disagrees. Reduced motion honours the system
  animator scale.

## Testing Decisions

- A good test observes external behaviour: the tree after the script, the APK produced, what the
  phone shows. Nothing asserts on view hierarchies or animation internals.
- **Primary seam — apply script + build.** Running the apply script twice on a fresh decompile
  yields an identical tree (idempotence). The Merged build script and the RU/BG build steps
  succeed end to end: patch applies, bytecode guard passes, apktool builds, zipalign, sign, verify,
  install over the existing app. Prior art: `build_merged.ps1`, `assert_bytecode_localized.py`,
  `validate_variants.py` as build-time gates.
- **Secondary seam — JVM self-check.** Android-free pure logic (glyph morph frames, deck table,
  station-name → map-key lookup, "n left" arithmetic) lives in classes with no Android imports and
  a `main()` self-check with asserts, run by the compile script. Prior art: the `demo()`-style
  checks in the build scripts.
- **Device smoke.** adb screenshots of every screen in EN, RU, BG saved under docs/; manual checks:
  Random starts a game, expansion collapse, every tile opens the right deck with expansions on,
  discard count ticks, language switch preserves order and discards, terms toggle changes only
  tokens, Expedition actions still update the deck, End game returns to Setup, Continue resumes,
  long Cyrillic labels wrap. Prior art: the smoke-test evidence in earlier tickets.

## Out of Scope

- Any change to card loading, deck logic, save format or translation pipelines.
- Migrating the app to Gradle, Compose, AppCompat or RecyclerView.
- Tablet-specific layouts (large-screen duplicates are dropped; tablets use the phone layout with
  the existing wide-screen margins).
- Instrumented UI tests.
- Card texts for expansion decks in the prototype (sample copy) — real texts come from the card
  XML as today.
- Android 4.x support.

## Further Notes

- The prototype script is the source of truth for timings; seventeen README/prototype
  discrepancies were catalogued and resolved in favour of the script.
- Wiki art is fan material; the apps remain side-load, personal use, with a credits line added.
- CONTEXT.md is created with the glossary from the planning session before implementation starts;
  ADRs only if a decision proves hard to reverse (the Java-to-smali pipeline is the one candidate).
- Delivery order: pipeline proof (empty hooks build and run) → Setup → Main + End game → Card
  screen → Expedition Deck → RU/BG ports → patch snapshot, screenshots, README.
