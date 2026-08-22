# 07 — Final build, sign, verify, smoke test

**What to build:** The fully-assembled Bulgarian APK — icon, UI, and cards all in —
built, signed, verified, and confirmed working on a real device alongside the
English and Russian apps.

**Blocked by:** 02 — Light-green launcher icon; 03 — Bulgarian UI; 06 — Bulgarian card translation.

**Status:** done

- [x] `apktool b work_bg/` → zipalign → `apksigner sign` with `build/eldritch_bg.keystore` produces the final `eldritchCompanion.bg.apk`; `apksigner verify` passes.
- [x] Installs on-device with the English and Russian apps present — three distinct launcher icons, the Bulgarian one light green.
- [x] Launches to Setup without crashing; the AO dropdown is English.
- [x] Starting games — including the special-case Ancient Ones (Hypnos, Syzygy, Antediluvium, Nephren-Ka, Rise of the Elder Things) — does not crash.
- [x] Card text, menus, deck labels, and toasts display in Bulgarian.

## Smoke-test evidence (device M3AIKN077068NDX, 2026-08-22)

- `apksigner verify` → `Signer #1 certificate DN: CN=Eldritch BG`; manifest
  `package="reynier.eldritchcompanion.bg"`, `app_name="Eldritch BG"`.
- All three packages co-installed: `reynier.eldritchcompanion` (EN),
  `reynier.eldritchcompanion.ru` (RU), `reynier.eldritchcompanion.bg` (BG).
- Launch → `GUI.Setup` resumed, no crash. AO dropdown lists ASCII English names
  (Azathoth, Yog-Sothoth, Cthulhu, …); "Random" shown as "Произволно".
- All five special-case Ancient Ones start on `GUI.EldritchCompanion` with no
  crash, toolbar title in English, verified by name: Rise of the Elder Things,
  Syzygy, Nephren-Ka, Antediluvium, Hypnos.
- Bulgarian renders across Setup (expansion list, "Избери Древен", "Започни"),
  game deck buttons, deck galleries (EUROPE/GATE/EGYPT/RESEARCH), and toolbar
  ("КРАЙ НА ИГРАТА"). Bracket tokens preserved (e.g. `ЕКСПЕДИЦИЯ [Истанбул]`,
  `Мистични руини [Атлантида - 8]`, `[ВОЛЯ]`, `[ВЛИЯНИЕ]`); deck tags stay
  English (EUROPE). AO proper names transliterated in prose (Абхот).
