# 09 — Release: patch snapshot, screenshots, README

**What to build:** The repository reproduces the redesigned apps from scratch and documents them:
the Merged patch regenerated and applying cleanly on a fresh decompile, docs screenshots of the six
screens in three languages, README updated with the new look and an art credits line.

**Blocked by:** 08 — RU and BG ports.

**Status:** done

- [x] Merged patch regenerated; the build script on a fresh decompile produces an APK identical in
      behaviour to the tested one — `build_merged.ps1` from a clean `apktool d` rebuilds all 127
      non-signature zip entries byte-identically (dex, arsc, assets, res)
- [x] RU/BG build steps captured in a script alongside the Merged one — `build/build_lang.ps1 <ru|bg>`;
      both round-trip their shipped APK byte-identically over 122 entries
- [x] docs/ screenshots replaced: Setup, Main, Card, Expedition Deck, End game, Discard pile × EN/RU/BG,
      all taken from the reproduced merged build at a uniform 540×1130
- [x] README: screenshots, redesign summary, Android 5.0 requirement, version 9.0, wiki-art credits line
- [x] Working tree committed per slice with the session attribution; no stray files — 16 orphan debug
      screenshots dropped from `build/`, plus the two superseded docs shots
