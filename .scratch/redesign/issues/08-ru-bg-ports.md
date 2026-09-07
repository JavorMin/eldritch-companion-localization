# 08 — RU and BG ports

**What to build:** The single-language RU and BG apps show every redesigned screen in their own
language with no language footer and no terms toggle, installed side by side with the Merged app.

**Blocked by:** 02 — Setup screen; 03 — Main deck table; 04 — Card screen; 05 — Expedition Deck screen; 06 — End game overlay; 07 — Language switch reveal.

**Status:** ready-for-agent

- [ ] Apply script inlines RU/BG copy for every new string (kickers, tags, End game copy, help text, tile titles, Empty, Random, glossary labels) using locked glossary terms
- [ ] Footer block stripped; glossary panel present; terms fixed to the shipped card file
- [ ] Ancient One display names transliterated; English keys still drive the game
- [ ] Long Cyrillic labels wrap inside tiles and rows without clipping
- [ ] Fresh decompile → apply → build → sign (RU: debug keystore, BG: BG keystore) → install as upgrades over the shipped apps
- [ ] Every screen screenshotted on the phone in both apps; the new strings listed in the commit message for review
- [ ] Decide what card text the single-language apps ship: their assets/cards.xml comes from their own shipped APK and is thousands of lines behind build/cards/cards.{ru,bg}.on.xml (older skill terms, and the Amazon naming fixed in slice 5)
