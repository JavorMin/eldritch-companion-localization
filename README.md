<p align="center">
  <img src="docs/screenshots/icons.png" alt="Four launcher icons: English (blue), Russian (red), Bulgarian (green), multi-language (purple)" width="520">
</p>

<h1 align="center">Eldritch Companion · Localization &amp; Redesign</h1>

<p align="center">
  Russian, Bulgarian and multi-language builds of the <em>Eldritch Companion</em> Android app,<br>
  produced by decompiling the English APK, translating 3 634 card texts plus the UI,<br>
  rebuilding the interface, and packing it all back up.
</p>

<p align="center">
  <img alt="languages" src="https://img.shields.io/badge/languages-EN%20%C2%B7%20RU%20%C2%B7%20BG-8b5cf6">
  <img alt="cards" src="https://img.shields.io/badge/card%20units-3%20634-10b981">
  <img alt="version" src="https://img.shields.io/badge/version-9.1-a855f7">
  <img alt="android" src="https://img.shields.io/badge/android-5.0%2B-3ddc84">
  <img alt="apktool" src="https://img.shields.io/badge/apktool-2.9.3-64748b">
</p>

---

## What this is

*Eldritch Companion* is a third-party Android helper for the board game **Eldritch Horror**: it deals Mythos, Encounter and Location cards so you can leave the physical decks in the box. The app only ever shipped in English, and it still looked like 2014 — a column of flat coloured buttons and black text on white.

This repository holds the pipeline that turns that one English APK into **four apps that install side by side** on the same phone, all of them redesigned:

| App | Package | Icon | What you get |
|---|---|---|---|
| English | `reynier.eldritchcompanion` | 🔵 blue | the original 8.0, untouched |
| Eldritch RU | `io.github.javormin.eldritchcompanion.ru` | 🔴 red | fully Russian cards and UI |
| Eldritch BG | `io.github.javormin.eldritchcompanion.bg` | 🟢 green | fully Bulgarian cards and UI |
| Eldritch Merged | `io.github.javormin.eldritchcompanion.merged` | 🟣 purple | one app, three languages, switchable mid-game |

Version **9.1**, minimum **Android 5.0** (API 21), target API 30.

## Download

On an Android phone or tablet, open one of these and allow the browser to install apps when Android asks:

- [**Eldritch Companion**](https://github.com/JavorMin/eldritch-companion-localization/raw/master/eldritchCompanion.merged.apk): English, Russian and Bulgarian, switchable mid-game. Pick this one if you are not sure.
- [Eldritch RU](https://github.com/JavorMin/eldritch-companion-localization/raw/master/eldritchCompanion.ru.apk): Russian only
- [Eldritch BG](https://github.com/JavorMin/eldritch-companion-localization/raw/master/eldritchCompanion.bg.apk): Bulgarian only

No ads, no account, no permissions. You need the physical board game to play.

## Install with F-Droid

The RU, BG and Merged apps are in this project's own F-Droid repository:

1. Install the F-Droid app from [f-droid.org](https://f-droid.org).
2. On the phone, open this link and tap **Add repository**:

   https://javormin.github.io/eldritch-companion-localization/repo?fingerprint=DCDD8EDF21E2EBA174B3192B19E2A84EAAD51E8E308C25B70D789C2D7CEEF328

3. Search for **Eldritch**, pick an app, tap **Install**. Updates then arrive through F-Droid.

If the link does not open F-Droid, paste it in F-Droid under *Settings → Repositories → +*.
The repository's files live on the `gh-pages` branch.

The target matters: Android 15 and later refuse to install anything targeting below API 24, so
9.0 and earlier fail with `INSTALL_FAILED_DEPRECATED_SDK_VERSION` on Android 15/16.

## The redesign

Every screen was rebuilt: a night sky with drifting stars behind Setup and End game, the chosen Ancient One's art in the header, decks as tiles carrying their real encounter-back art, and the drawn card as the one light object on screen — parchment, round station thumbnails, a serif display face.

<p align="center">
  <img src="docs/screenshots/game-en.png" alt="The original 2014 interface: a column of flat coloured buttons" width="200">
  <br><sub><b>Before</b> — the shipped English app, untouched.</sub>
</p>

<p align="center">
  <img src="docs/screenshots/setup-en.png" alt="Setup: Ancient One portrait picker over a night sky" width="200">&nbsp;
  <img src="docs/screenshots/main-en.png" alt="Deck table: two-column grid of art tiles" width="200">&nbsp;
  <img src="docs/screenshots/card-en.png" alt="Card screen: three stations on parchment" width="200">
  <br><sub><b>After</b> — Setup, deck table, encounter card.</sub>
</p>

On Setup each expansion carries its own printed symbol, drawn inverted so the interior detail survives against the night sky, and the EXPANSIONS header has an **All** switch: one tap ticks the whole collection and unfolds the add-on rows — Antarctica board, Cosmic Alignment, Egypt, Litany of Secrets, Dreamlands board — beneath their parents, unticked. Tapping it off leaves Base ticked so *Start* still has a game to start, and the switch flips itself off the moment an expansion is unticked by hand.

<p align="center">
  <img src="docs/screenshots/exp-en.png" alt="Expedition Deck screen over a sepia world map" width="200">&nbsp;
  <img src="docs/screenshots/discard-en.png" alt="Discard pile screen with a Remove action" width="200">&nbsp;
  <img src="docs/screenshots/end-en.png" alt="Full-screen End game confirmation" width="200">
  <br><sub>Expedition Deck, discard pile, End game.</sub>
</p>

The **Expedition Deck** screen (the pencil on the Expedition tile) replaces the old Remove Expedition list: pick a location and set it as the next expedition, remove its cards, or return removed cards to the deck. Single-encounter decks — Gate, Research, Expedition, Mystic Ruins, Dream-Quest, Disaster, Devastation — get a centred title-and-paragraph card instead of the three-station layout:

<p align="center">
  <img src="docs/screenshots/card-single.png" alt="A Gate card: centred title, pass and fail paragraphs" width="200">
</p>

Motion carries the same idea: tiles deal in with a stagger, a press squashes the tile and releases a pulse ring, Start closes an iris to black and opens on the deck table, cards flip in and drop away on discard.

## Tablets

Phones stay portrait; a tablet (600 dp or more on its short side) turns with the device and lays every screen out for it. On its side, the Ancient One art moves into a side panel down the left that carries the screen's title, its actions and the language footer: Setup shows every Ancient One at once in a grid with the expansions in two columns, the deck table runs four columns, a region card sets its three stations side by side, and the Expedition Deck lists its order in two columns beside the active expedition.

<p align="center">
  <img src="docs/screenshots/tablet-setup.png" alt="Tablet Setup: Ancient One art in a side panel, portrait grid and two expansion columns" width="380">&nbsp;
  <img src="docs/screenshots/tablet-main.png" alt="Tablet deck table: four columns of deck tiles beside the Ancient One panel" width="380">
  <br>
  <img src="docs/screenshots/tablet-card.png" alt="Tablet card screen: three stations side by side on a parchment sheet" width="380">&nbsp;
  <img src="docs/screenshots/tablet-exp.png" alt="Tablet Expedition Deck: active expedition beside a two-column deck order" width="380">
  <br><sub>A tablet on its side: Setup, deck table, encounter card, Expedition Deck.</sub>
</p>

Held upright, a tablet keeps the phone's layout with room to breathe: three deck columns, and the card as a parchment sheet on the dark table with its prose held to a readable width.

<p align="center">
  <img src="docs/screenshots/tablet-port-main.png" alt="Upright tablet deck table: three columns under the Ancient One header" width="250">&nbsp;
  <img src="docs/screenshots/tablet-port-card.png" alt="Upright tablet Gate card: centred prose on a parchment sheet" width="250">
  <br><sub>Upright: the deck table and a Gate card.</sub>
</p>

## Three languages, switched mid-game

The merged build adds a **language footer** to every screen. Tapping EN / RU / BG re-translates the current card and every deck in place — discard piles and draw order survive — and the screen reveals itself again through an Elder Sign glyph.

<p align="center">
  <img src="docs/screenshots/setup-en.png" alt="Setup screen in English" width="200">&nbsp;
  <img src="docs/screenshots/setup-ru.png" alt="The same screen after tapping RU" width="200">&nbsp;
  <img src="docs/screenshots/setup-bg.png" alt="The same screen after tapping BG" width="200">
  <br><sub>The same Setup screen, switched with the footer: EN → RU → BG.</sub>
</p>

The **Elder Sign terms toggle** next to the footer on the card screen chooses between localized and original English game terms — skill words such as LORE / WILL, card types, conditions — so you can match whichever physical edition is on the table. In Russian and Bulgarian a **Book** button appears beside them and opens a glossary panel explaining the bracket tokens on the card in front of you.

<p align="center">
  <img src="docs/screenshots/card-ru.png" alt="Encounter card in Russian" width="200">&nbsp;
  <img src="docs/screenshots/card-bg.png" alt="The same card in Bulgarian with localized skill words" width="200">&nbsp;
  <img src="docs/screenshots/card-bg-off.png" alt="The same Bulgarian card keeping the English skill words" width="200">
  <br><sub>One encounter card re-translated in place. Right: Bulgarian prose with the terms toggle off, keeping the English <code>[LORE + 1]</code> tokens.</sub>
</p>

`docs/screenshots/` holds the deck table, Expedition Deck, discard pile and End game screens in all three languages too.

The RU and BG apps are the same screens in one language: no footer, no terms toggle, glossary panel still there.

<p align="center">
  <img src="docs/screenshots/port-ru.png" alt="The Russian app: setup, deck table, card, expedition deck, end game" width="760">
  <br>
  <img src="docs/screenshots/port-bg.png" alt="The Bulgarian app: the same five screens" width="760">
  <br><sub>The single-language builds: Russian above, Bulgarian below.</sub>
</p>

## How it works

```mermaid
flowchart LR
  APK[eldritchCompanion.apk] -->|apktool d| TREE[decompiled tree]
  TREE -->|cards_pipeline.py extract| UNITS[units.json · 21 batches]
  UNITS -->|LLM translation + locked glossary| RU[batch_NN.ru.json]
  UNITS -->|LLM translation + locked glossary| BG[batch_NN.bg.json]
  RU & BG -->|validate_variants.py| CARDS["cards.en / ru.on / ru.off / bg.on / bg.off"]
  JAVA["build/fx/src/*.java"] -->|fx_compile.ps1: javac · d8 · baksmali| FXSMALI[build/fx/smali]
  TREE -->|merged.patch| PATCHED[patched tree]
  CARDS --> PATCHED
  FXSMALI --> PATCHED
  PATCHED -->|apktool b · zipalign · apksigner| OUT[signed APK]
```

**Cards.** `cards_pipeline.py` pulls every translatable leaf out of `assets/cards.xml`, the translations come back as JSON batches, and the validator refuses to reinject unless structure, per-card token counts (`[LORE]`, `[WILL + 1]`, `[LOCATION]`…) and glossary parity all hold and no Latin prose leaks through.

**UI strings.** Layout and menu strings live in `values-ru/` and `values-bg/` resources; the handful of strings baked into bytecode were converted to resource lookups, guarded by `assert_bytecode_localized.py`.

**Redesign.** The new screens are ordinary Java under `build/fx/src/`, compiled to smali by `fx_compile.ps1` (javac → d8 → baksmali) — no smali is ever written by hand. `redesign_apply.py` drops that smali into a decompiled tree and inserts **six** `invoke-static` hooks: one after `setContentView` in each of the four activities, plus one at the end of Main's and Setup's `onResume`. Game logic is untouched; the new views drive the widgets that are already there (the Ancient One spinner, the expansion checkboxes, the expedition radio group), so every view id and `onClick` handler survives. Android-free fx classes carry a `main()` of assertions that `fx_compile.ps1` runs under `java -ea` and fails the build on.

**Merged app.** The entire delta from the English decompile is one reviewable file: [`build/merged.patch`](build/merged.patch). `build_merged.ps1` rebuilds the app from the English APK and that patch alone; `snapshot_merged.py` regenerates the patch after edits.

## Build

Requirements: Java, Python 3 with `lxml` and `Pillow`, git, Android SDK build-tools 33.0.1, and [`apktool.jar`](https://github.com/iBotPeaches/Apktool) in the repo root.

```powershell
.\build\build_merged.ps1          # -> eldritchCompanion.merged.apk
.\build\build_lang.ps1 ru         # -> eldritchCompanion.ru.apk
.\build\build_lang.ps1 bg         # -> eldritchCompanion.bg.apk
adb install -r eldritchCompanion.merged.apk
```

`build_merged.ps1` decompiles the English APK fresh, applies `merged.patch`, copies the five validated card files and the redesign art, runs the bytecode guard, then builds, aligns, signs and verifies.

The single-language builds have no patch: the shipped RU/BG APK is the source of everything but the card text, and `redesign_apply.py` is idempotent, so decompile → apply → build round-trips. `work_merged/`, `work/` and `work_bg/` are disposable output.

## Repository layout

```
eldritchCompanion*.apk     the four built apps - and the input the RU/BG builds decompile
apktool.jar                the decompiler, not in the repo: fetch it (see Build)
build/
  cards_pipeline.py        extract / reinject / validate card XML   (the core seam)
  validate_variants.py     builds all five card files and gates them
  glossary_ru.json         locked terminology: skills, card types, conditions, deities
  glossary_bg.json
  batches/                 English source + RU/BG translations, 21 batches × 5 variants
  cards/                   the five validated card files bundled into the apps
  fx/src/                  the redesigned screens, in Java
  fx/smali/                their compiled smali, checked in
  fx_compile.ps1           javac -> d8 -> baksmali, plus the fx self-checks
  redesign_apply.py        drops the fx layer and its resources into any decompiled tree
  redesign/res/            the staged wiki art the redesigned screens draw
  redesign/art_stage.py    crops and tints the wiki scans into it
  redesign/source/         the design kit and wiki scans art_stage.py crops (not in the repo)
  rename_package.py        moves a decompiled tree to this project's package name
  customize_expedition.py  Expedition Deck screen applied to any decompiled tree
  merged.patch             everything the merged app changes vs. the English decompile
  build_merged.ps1         reproducible merged build
  build_lang.ps1           reproducible RU / BG build
  snapshot_merged.py       regenerate merged.patch from work_merged/
  icon_tint.py             recolours the Elder Sign launcher icon (HSV, alpha-safe)
docs/screenshots/          every screen, in all three languages
CONTEXT.md                 the vocabulary these apps are written in
```

Everything else in the tree is regenerable and gitignored: the `work*/` decompiles, the
unsigned and aligned APKs under `build/`, `build/fx/out/`. Delete any of them and the next
build makes them again. `build/eldritch.keystore` is the exception - it is gitignored because it
is a secret, and losing it means the apps can never be updated in place again.

## Constraints worth knowing

- **Ancient One names stay English internally.** The app derives an XML deck tag from the selected Ancient One's name, and Android's `org.w3c.dom` rejects non-ASCII element names, so a translated tag crashes on *Start*. The picker shows localized display names over the English keys.
- **One signing key for all three apps.** It is deliberately not in the repository. To build your own copy, make a key with `keytool -genkeypair -keystore build\eldritch.keystore -alias eldritch -keyalg RSA -keysize 4096 -validity 10000` and put its password in `$env:ELDRITCH_KEYSTORE_PASS`.
- **Cyrillic in smali is written as `\uXXXX` escapes.** Safest for baksmali round-tripping.

## The original author of the legacy app

The original *Eldritch Companion*, the English-only app up to version 8.0, was written by **Reynier Otero**. He no longer maintains it and gave his approval for this project to carry it on under a new package name. His last release is kept here unchanged as [`eldritchCompanion.apk`](eldritchCompanion.apk): every build starts from it. Thank you, Reynier.

## Credits and legal

*Eldritch Horror* and its card text are © Fantasy Flight Games. The Ancient One portraits, encounter-back art, location thumbnails and expansion symbols used in the redesigned screens come from [eldritchhorror.fandom.com](https://eldritchhorror.fandom.com); they are fan-wiki scans of Fantasy Flight artwork. This is a fan localization, distributed by side-loading and through this project's own F-Droid repository. It is unofficial: not made, approved or supported by Fantasy Flight Games.

The [MIT licence](LICENSE) covers this project's own code only. It does not cover the original app, the card text and its translations, or the artwork. The display face is SE-Caslon Antique (freeware, modified by C.G. Jennings).
