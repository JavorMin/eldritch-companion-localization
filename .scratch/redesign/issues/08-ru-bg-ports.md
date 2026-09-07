# 08 — RU and BG ports

**What to build:** The single-language RU and BG apps show every redesigned screen in their own
language with no language footer and no terms toggle, installed side by side with the Merged app.

**Blocked by:** 02 — Setup screen; 03 — Main deck table; 04 — Card screen; 05 — Expedition Deck screen; 06 — End game overlay; 07 — Language switch reveal.

**Status:** done

- [x] Apply script inlines RU/BG copy for every new string (kickers, tags, End game copy, help text, tile titles, Empty, Random, glossary labels) using locked glossary terms
- [x] Footer block stripped; glossary panel present; terms fixed to the shipped card file
- [x] Ancient One display names transliterated; English keys still drive the game
- [x] Long Cyrillic labels wrap inside tiles and rows without clipping
- [x] Fresh decompile → apply → build → sign (RU: debug keystore, BG: BG keystore) → install as upgrades over the shipped apps
- [x] Every screen screenshotted on the phone in both apps (docs/port-ru.png, docs/port-bg.png);
      the new strings listed in the commit message for review
- [x] Card text comes from build/cards/: build_lang.ps1 copies cards.<lang>.on.xml over the tree's assets/cards.xml, so the shipped APK is no longer the source of stale translations
