# 03 — Sweep, fix, ship

**What to build:** All three apps carry the crisp glyphs and the All switch, have been driven through the Setup scenarios on the attached phone with logcat watching for fatals, and every crash found has been fixed at its root and its scenario re-run. The merged patch is snapshotted so the merged app rebuilds from the English APK plus that one file; the merged, RU and BG APKs are rebuilt with the reproducible scripts and installed; the Setup screenshots in `docs/` are refreshed so the README no longer shows the blob icons; everything is committed.

Scenarios on the merged app: All on then Start opens a deck table with every deck, and End game returns to Setup with rows and switch intact; All on then EN to RU to BG to EN keeps the switch on, rows correct and the caption localized each time; Home then return, and Back from Main to Setup, leave Setup intact; All on, untick Base, Start gives the app's own "choose an expansion" refusal with the iris cleared and the screen usable. Smoke pass on RU and BG: All on, All off, Start, End game.

**Blocked by:** 01 — Crisp expansion glyphs; 02 — All expansions switch.

**Status:** done

- [x] All on, Start: deck table shows every deck; End game: Setup returns with state intact
- [x] All on, EN to RU to BG to EN: switch on, rows correct, caption localized
- [x] Home then return, and Back from Main: Setup intact
- [x] All on, untick Base, Start: app's own refusal, iris cleared, screen usable — Base off with other expansions still on starts a game, as it does today; the refusal ("Choose At Least One Expansion") is the nothing-ticked case, and both were run
- [x] RU and BG apps: All on, All off, Start, End game with no fatal
- [x] Every fatal met during the sweep is fixed and its scenario re-run green — no fatal was met in any of the three apps
- [x] `build/merged.patch` snapshotted; merged, RU and BG APKs rebuilt with the reproducible scripts and installed
- [x] `docs/setup-en.png`, `docs/setup-ru.png`, `docs/setup-bg.png` refreshed
- [x] versionCode stays 13, versionName 9.0; work committed
