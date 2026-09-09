# 03 — Bulgarian UI (menus, buttons, toasts)

**What to build:** The app chrome — menus, buttons, expansion/region labels, and
runtime toasts/deck labels — translated to Bulgarian, while the Ancient One
dropdown deliberately stays English (deck-tag constraint).

**Blocked by:** 01 — Installable Bulgarian shell (needs the `work_bg/` tree).

**Status:** ready-for-agent

- [ ] `work_bg/res/values/strings.xml`: the 6 menu/title strings translated; `app_name` set to `Eldritch BG`.
- [ ] The setup, eldritch_companion, and remove_expedition layouts (default + `-large`) have expansion names, region headers, and buttons translated — the same string set the Russian build shipped.
- [ ] Runtime smali strings translated: `Setup.smali` "Random" (×2) and the "Choose At Least One Expansion" validation message; `EldritchCompanion.smali` "Discard Pile is Empty.", "EXPEDITION [", "Mystic Ruins [", "Dream-Quest [", "Expedition Deck is Empty.". Cyrillic written as `\uXXXX` escapes.
- [ ] Ancient One display names and the special-case comparison literals (Hypnos, Syzygy, Antediluvium, Nephren-Ka, Rise_of_the_Elder_Things) are left English.
- [ ] Every replacement is guarded by an occurrence-count assert that fails if the English source is not found exactly N times.
- [ ] A rebuilt APK shows Bulgarian menus/buttons/toasts and an English AO dropdown.
