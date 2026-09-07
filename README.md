<p align="center">
  <img src="docs/icons.png" alt="Four launcher icons: English (blue), Russian (red), Bulgarian (green), multi-language (purple)" width="520">
</p>

<h1 align="center">Eldritch Companion · Localization</h1>

<p align="center">
  Russian, Bulgarian and multi-language builds of the <em>Eldritch Companion</em> Android app,<br>
  produced by decompiling the English APK, translating 3 634 card texts plus the UI, and rebuilding.
</p>

<p align="center">
  <img alt="languages" src="https://img.shields.io/badge/languages-EN%20%C2%B7%20RU%20%C2%B7%20BG-8b5cf6">
  <img alt="cards" src="https://img.shields.io/badge/card%20units-3%20634-10b981">
  <img alt="apktool" src="https://img.shields.io/badge/apktool-2.9.3-64748b">
  <img alt="platform" src="https://img.shields.io/badge/android-side--load-334155">
</p>

---

## What this is

*Eldritch Companion* is a third-party Android helper for the board game **Eldritch Horror**: it deals Mythos, Encounter and Location cards so you can leave the physical decks in the box. The app only ever shipped in English.

This repository holds the pipeline that turns that one English APK into **four apps that install side by side** on the same phone:

| App | Package | Icon | What you get |
|---|---|---|---|
| English | `reynier.eldritchcompanion` | 🔵 blue | the original, untouched |
| Eldritch RU | `reynier.eldritchcompanion.ru` | 🔴 red | fully Russian cards and UI |
| Eldritch BG | `reynier.eldritchcompanion.bg` | 🟢 green | fully Bulgarian cards and UI |
| Eldritch Merged | `reynier.eldritchcompanion.merged` | 🟣 purple | one app, three languages, switchable mid-game |

All three builds replace the Remove Expedition screen with an **Expedition Deck** screen (main-screen button *Customize*): pick a location and set it as the next expedition, remove its cards, or return removed cards to the deck. The merged build adds a **flag footer** to every screen. Tapping a flag re-translates the current card and every deck in place, preserving discard piles and draw order. A second toggle chooses between *localized* and *original English* game terms (skill words such as LORE / WILL, card types, conditions) so you can match whichever physical edition is on the table.

<p align="center">
  <img src="docs/setup-en.png" alt="Merged app setup screen in English" width="230">&nbsp;
  <img src="docs/setup-ru.png" alt="Same screen after tapping RU" width="230">&nbsp;
  <img src="docs/setup-bg.png" alt="Same screen after tapping BG" width="230">
  <br><sub>The same Setup screen, switched with the footer: EN → RU → BG.</sub>
</p>

<p align="center">
  <img src="docs/card-en.png" alt="Encounter card in English" width="230">&nbsp;
  <img src="docs/card-bg.png" alt="Same card in Bulgarian with localized skill words" width="230">&nbsp;
  <img src="docs/card-bg-off.png" alt="Same card in Bulgarian with English skill words" width="230">
  <br><sub>One encounter card re-translated in place. Right: Bulgarian prose with the ★ toggle off, keeping the English <code>[LORE + 1]</code> tokens.</sub>
</p>

## How it works

```mermaid
flowchart LR
  APK[eldritchCompanion.apk] -->|apktool d| TREE[decompiled tree]
  TREE -->|cards_pipeline.py extract| UNITS[units.json · 21 batches]
  UNITS -->|LLM translation + locked glossary| RU[batch_NN.ru.json]
  UNITS -->|LLM translation + locked glossary| BG[batch_NN.bg.json]
  RU & BG -->|validate_variants.py| CARDS[cards.en / ru.on / ru.off / bg.on / bg.off]
  TREE -->|merged.patch| PATCHED[patched tree]
  CARDS --> PATCHED
  PATCHED -->|apktool b · zipalign · apksigner| OUT[signed APK]
```

**Cards.** `cards_pipeline.py` pulls every translatable leaf out of `assets/cards.xml`, the translations come back as JSON batches, and the validator refuses to reinject unless structure, per-card token counts (`[LORE]`, `[WILL + 1]`, `[LOCATION]`…) and glossary parity all hold and no Latin prose leaks through.

**UI.** Layout and menu strings live in `values-ru/` and `values-bg/` resources; the handful of strings baked into bytecode were converted to resource lookups, guarded by `assert_bytecode_localized.py`.

**Merged app.** The entire delta from the English decompile, about 370 lines of smali plus resources and icons, is one reviewable file: [`build/merged.patch`](build/merged.patch). `build_merged.ps1` rebuilds the app from the English APK and that patch alone; `snapshot_merged.py` regenerates the patch after edits.

## Build the merged app

Requirements: Java, Python 3 with `lxml` and `Pillow`, git, Android SDK build-tools 33.0.1, and [`apktool.jar`](https://github.com/iBotPeaches/Apktool) in the repo root.

```powershell
.\build\build_merged.ps1          # -> eldritchCompanion.merged.apk
adb install -r eldritchCompanion.merged.apk
```

The script decompiles fresh, applies `merged.patch`, copies the five validated card files, runs the bytecode guard, then builds, aligns, signs and verifies. `work_merged/` is disposable output.

## Repository layout

```
build/
  cards_pipeline.py        extract / reinject / validate card XML   (the core seam)
  validate_variants.py     builds all five card files and gates them
  glossary_ru.json         locked terminology: skills, card types, conditions, deities
  glossary_bg.json
  batches/                 English source + RU/BG translations, 21 batches × 5 variants
  cards/                   the five validated card files bundled into the merged app
  merged.patch             everything the merged app changes vs. the English decompile
  build_merged.ps1         reproducible merged build
  snapshot_merged.py       regenerate merged.patch from work_merged/
  customize_expedition.py  Expedition Deck screen (set next / remove / return) applied to any decompiled tree
  icon_tint.py             recolours the Elder Sign launcher icon (HSV, alpha-safe)
SPEC-bulgarian.md          spec for the Bulgarian build
.scratch/*/issues/         the tickets each build was delivered against
docs/                      screenshots
```

## Constraints worth knowing

- **Ancient One names stay English.** The app derives an XML deck tag from the selected Ancient One's name, and Android's `org.w3c.dom` rejects non-ASCII element names, so a translated dropdown crashes on *Start*. Deity names are transliterated inside card prose only.
- **Each app has its own signing key.** The three keystores are deliberately not in the repository. Losing one means that app can no longer be updated in place.
- **Cyrillic in smali is written as `\uXXXX` escapes.** Safest for baksmali round-tripping.

## Credits and legal

*Eldritch Companion* is by its original author; *Eldritch Horror* and its card text are © Fantasy Flight Games. The Ancient One art and expansion symbols in the redesigned screens come from [eldritchhorror.fandom.com](https://eldritchhorror.fandom.com); they are fan-wiki scans of Fantasy Flight artwork. This is a fan localization for personal use, distributed by side-loading only. No affiliation with either party.
