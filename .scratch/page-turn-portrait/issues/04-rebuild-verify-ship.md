# 04 — Rebuild, verify and ship all three apps

**What to build:** The merged, RU and BG apps rebuilt from the current sources, installed side by side on the phone, and committed as one change whose APKs match its source.

Order matters: the merged app is built from the checked-in patch only, so the fx smali and the manifest change must be snapshotted into the patch first, or the merged APK silently ships stale code. The RU and BG builds run the apply step themselves and only need the fx layer compiled.

Crash triage closes here: the phone's crash log holds exactly three crashes, all from builds older than the ones already installed, and both root causes were fixed the same day. This ticket re-runs the two scenarios on the new build and checks the log has gained nothing.

**Blocked by:** 01 — Portrait lock on every screen; 02 — Page-turn card entrance and exit; 03 — Expedition-empty null guard.

**Status:** done

- [x] fx compiled, apply step run on the merged tree, patch snapshotted; the patch diff shows only the fx smali and the manifest lines
- [x] merged, RU and BG APKs built, signed, verified and installed with `adb install -r`
- [x] In each of the three apps: rotating the phone keeps every screen portrait; opening a card shows the page turn with no deck back
- [x] Regression: open the Expedition Deck, discard a card, reopen it; play the BG app to its board — no crash, and the crash log's newest entry is still the 2026-09-07 14:51 record
- [x] One commit containing source, patch and the three APKs; body notes the two untouched follow-ups (bytecode guard only covers the merged tree; the card validator is not called by any build script)
