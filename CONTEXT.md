# CONTEXT

Domain vocabulary for the Eldritch Companion localization and redesign work. Use these words in
code, commits and UI copy; the *Avoid* entries are terms that were in circulation and
turned out to be ambiguous.

## The apps

- **Merged app** — the three-language build (`io.github.javormin.eldritchcompanion.merged`), EN/RU/BG
  switchable mid-game. Built from the English APK plus `build/merged.patch`, which is its single
  source of truth. _Avoid_: multilang app.
- **Single-language app** — the RU (`…​.ru`) or BG (`…​.bg`) build. Rebuilt by decompiling its own
  shipped APK and re-running the idempotent scripts; there is no patch.
- **Tree** — a decompiled app directory (`work_merged/`, `work/`, `work_bg/`). Disposable output,
  regenerated on every build.

## The game

- **Deck** — an ordered pile of encounter cards the app deals from: Americas, Europe,
  Asia/Australia, General, Gate, Expedition, Research, Mystic Ruins, Dream-Quest, Disaster,
  Devastation, plus the expansion decks. _Avoid_: button, pile.
- **Deck tile** — the Main-screen control that draws from one deck. _Avoid_: deck button.
- **Draw** — opening a deck's gallery at its top card; the pager shows the rest beneath.
- **Card screen** — the parchment gallery page showing one card. _Avoid_: card view, gallery page.
- **Station** — one of the three locations printed on a region card (Arkham, London, Tokyo…).
  _Avoid_: header, region.
- **Discard pile** — the cards discarded this game, reviewed on the Discard pile screen.
  _Avoid_: discard deck.
- **Ancient One key** — the English name the app derives XML deck tags from. It must stay English:
  `org.w3c.dom` rejects non-ASCII element names. _Avoid_: AO name (ambiguous).
- **Ancient One display name** — what the UI shows; localized in RU and BG.
- **Add-on** — an option that exists only while its parent expansion is ticked (Antarctica
  board, Cosmic Alignment, Egypt, Litany of Secrets, Dreamlands board).
  _Avoid_: bonus map, sub-board, child row.
- **Expedition Deck screen** — the screen that reorders the Expedition deck.
  _Avoid_: Remove Expedition, Customize.
- **Active expedition** — the location of the top Expedition card. _Avoid_: current location, next.
- **Removed location** — a location whose Expedition cards are taken out of the deck.
- **Saved game** — the on-device game state that makes Continue available; End game discards it.

## Language and terms

- **Terms toggle** — the Elder Sign footer button choosing Native or English skill terms in card
  text (`cards.xx.on.xml` vs `cards.xx.off.xml`). _Avoid_: glossary toggle, star.
- **Glossary panel** — the Book overlay explaining the bracket tokens on the current card.
- **Language footer** — the EN/RU/BG segmented control. Merged app only. _Avoid_: flag footer.
- **Bracket token** — a skill test or keyword printed in brackets in card prose, e.g. `[LORE + 1]`.
  Always rendered bold.

## The redesign pipeline

- **fx layer** — the redesign's Java view code under `build/fx/src/…/GUI/fx/`. Compiled to smali by
  `build/fx_compile.ps1` (javac → d8 → baksmali) and checked in at `build/fx/smali/`. No smali is
  ever written by hand.
- **Hook** — the single `invoke-static/range` line the apply script inserts into an activity: four
  after `setContentView` calling that screen's `attach(Activity)`, and one at the end of Main's and
  of Setup's `onResume` calling its `resume(Activity)`. Six hooks total; game logic is otherwise
  untouched.
- **Attach helper** — `SetupFx`, `MainFx`, `CardFx`, `ExpeditionFx`: the per-screen entry points the
  hooks call.
- **State carrier** — an existing widget kept in the layout (Ancient One `Spinner`, expansion
  `CheckBox`es, Expedition `RadioGroup`, options-menu items) that the new views drive instead of
  replacing, so every view id and `onClick` handler name survives.
- **Apply script** — `build/redesign_apply.py <tree>`. Idempotent; runs on all three trees; strips
  the language footer for the single-language apps.
- **Self-check** — a `main()` with assertions on an Android-free fx class. `fx_compile.ps1` runs
  every one of them under `java -ea` and fails the build on an `AssertionError`.
