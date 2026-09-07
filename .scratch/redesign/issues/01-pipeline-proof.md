# 01 — Pipeline proof: Java-to-smali fx layer, apply script, dark shell

**What to build:** The maintainer writes new UI code in Java and it ships inside all three apps
without hand-written smali. One idempotent apply script turns any decompiled tree (Merged, RU, BG)
into the redesign shell: dark NoActionBar theme, Android 5.0 minimum, version 9.0, a hook line in
each activity that calls an (initially empty) per-screen attach helper. The three apps build, sign,
install over the current ones on the phone and play exactly as before. CONTEXT.md holds the glossary.

**Blocked by:** None — can start immediately.

**Status:** ready-for-agent

- [ ] Compile script: javac against the SDK android.jar with compile-only stubs → d8 → baksmali → generated smali checked in; runs the JVM self-check of Android-free classes and fails the build on assert
- [ ] Apply script runs on Merged, RU and BG trees; a second run changes nothing (diff empty)
- [ ] Hooks inserted after the layout is set in Setup, Main, Card gallery (inherited by Discard pile), Expedition Deck, plus Main's resume; empty attach helpers are called without crashing
- [ ] minSdk 21, versionCode 13, versionName 9.0, dark theme with design window/status colours; large-screen layout duplicates removed
- [ ] Language footer and terms toggle wrapped in marker comments; the script strips them for RU/BG
- [ ] Merged: apply → snapshot → build script succeeds end to end (patch applies, bytecode guard, build, align, sign, verify) and installs as an upgrade
- [ ] RU and BG: fresh decompile → apply → build → sign with their keystores → install as upgrades
- [ ] Every existing screen and action still works in all three apps (start, draw, discard, shuffle, expedition, end game, language switch in Merged)
- [ ] CONTEXT.md created from the glossary in the spec
