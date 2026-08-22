# 01 — Installable Bulgarian shell

**What to build:** A signed Bulgarian APK — still English inside — that installs and
runs on a phone *alongside* the existing English and Russian builds. This is the
tracer bullet: it proves the whole decompile → repackage → sign → coexist path
before any translation work goes in.

**Blocked by:** None — can start immediately.

**Status:** ready-for-agent

- [ ] `apktool d eldritchCompanion.apk -o work_bg/` produces a clean tree; `work/` and `work_orig/` are untouched.
- [ ] `work_bg/AndroidManifest.xml` has `package="reynier.eldritchcompanion.bg"`; activity class refs remain fully-qualified `reynier.eldritchcompanion.GUI.*`; the `smali/` tree is NOT renamed.
- [ ] A distinct keystore `build/eldritch_bg.keystore` is generated: alias `eldritchbg`, store+key password `android`, validity 10000 days, `CN=Eldritch BG`.
- [ ] `.gitignore` gains `work_bg/` and `build/eldritch_bg.keystore`.
- [ ] `apktool b work_bg/` → zipalign → `apksigner sign` with the new keystore produces `eldritchCompanion.bg.apk`; `apksigner verify` passes.
- [ ] The APK installs with both the English and Russian apps already present (three distinct package ids) and launches to Setup without crashing.
