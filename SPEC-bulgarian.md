# Spec: Bulgarian build of Eldritch Companion

> No project issue tracker / triage-label vocabulary is configured (no git remote,
> no `.mattpocock` setup). This spec is published as a repo file instead of an
> issue. Run `/setup-matt-pocock-skills` if you want it filed with a
> `ready-for-agent` label.

## Problem Statement

I have an English Eldritch Companion APK and a Russian localization of it. I want a
**third, Bulgarian** version. All three must be installable on the same phone at
once, each must be visually distinguishable on the home screen, and the Bulgarian
one must be fully translated without crashing the way a naive Cyrillic build would.

## Solution

Reproduce the existing Russian localization pipeline for Bulgarian: a fresh apktool
decompile of the English APK, translated card data and UI, a distinct package name
so it coexists with the English and Russian apps, a distinct signing keystore, and a
light-green launcher icon so it's told apart from the red original. The same
architectural decisions and tooling as the Russian build are reused; only the
translation content, package suffix, keystore, and icon tint change.

## User Stories

1. As a Bulgarian-speaking player, I want the app's cards translated into Bulgarian, so that I can read game text in my language.
2. As a Bulgarian-speaking player, I want the menus, buttons, and toasts in Bulgarian, so that the whole app feels localized, not just the cards.
3. As a player, I want the Ancient One selection dropdown to keep working, so that starting a game never crashes.
4. As a player, I want entity names (Cthulhu, Yog-Sothoth, …) transliterated to Bulgarian in card prose, so that the narrative reads naturally.
5. As a player, I want game skill words (Observation, Lore, Will, Influence, Strength, Reckoning) shown in consistent uppercase Bulgarian, so that card effects are unambiguous.
6. As a player, I want the bracketed tokens ([LORE], [WILL + 1], [LOCATION]) preserved exactly, so that card mechanics still parse and render.
7. As a phone owner, I want the Bulgarian app to install alongside the English and Russian apps, so that I can keep all three.
8. As a phone owner, I want three visually distinct launcher icons, so that I can tell the versions apart at a glance.
9. As a phone owner, I want the Bulgarian icon tinted light green (#8BC34A), so that it's obviously the Bulgarian build.
10. As a maintainer, I want the Bulgarian build signed with its own keystore, so that it has a distinct signing identity.
11. As a maintainer, I want to keep that keystore, so that I can ship future in-place updates to the Bulgarian app.
12. As a maintainer, I want to approve the translation glossary before bulk translation, so that terminology is locked and consistent.
13. As a maintainer, I want an automated check that no English prose leaks into translated cards, so that I don't ship half-translated text (as happened once in the Russian build).
14. As a maintainer, I want the existing card-structure/token validator to still pass, so that translation never corrupts the XML the game depends on.
15. As a maintainer, I want the UI/smali string edits to fail loudly if the English source they target changes, so that a silent miss can't slip through.
16. As a maintainer, I want to reuse the existing pipeline and English batch files, so that I don't redo extraction work.
17. As a maintainer, I want to smoke-test the built APK on device, including the special-case Ancient Ones, so that I'm confident it runs before release.
18. As a player, I want the app launcher labeled "Eldritch BG", so that it's named consistently with "Eldritch RU".

## Implementation Decisions

- **New decompile tree** `work_bg/` from the English APK via apktool; `work/`,
  `work_orig/` untouched. `work_bg/` and the new keystore added to `.gitignore`.
- **Package identity**: `package="reynier.eldritchcompanion.bg"` in the manifest;
  activity class refs stay fully-qualified English; the `smali/` tree is **not**
  renamed. This mirrors the Russian build and is what enables side-by-side install.
- **Signing**: distinct keystore `build/eldritch_bg.keystore`, alias `eldritchbg`,
  store/key password `android`, validity 10000 days, `CN=Eldritch BG`. Must be
  retained for future updates.
- **Ancient One constraint**: AO display names and cards.xml deck tags stay ASCII
  English. The code derives an XML deck tag via `ANCIENT_ONE.toUpperCase()` and
  `org.w3c.dom` rejects non-ASCII element names — translating them crashes on Start.
  The special-case comparison literals in the runtime smali (Hypnos, Syzygy,
  Antediluvium, Nephren-Ka, Rise_of_the_Elder_Things) also stay English.
- **Prose transliteration**: entity proper names inside card text bodies ARE
  transliterated to Bulgarian Cyrillic (distinct from Russian forms, e.g.
  Cthulhu → Ктулу, not Ктулху). Dropdown/tags remain English.
- **Glossary**: locked and user-approved before bulk translation. Skill words
  (provisional): OBSERVATION→НАБЛЮДАТЕЛНОСТ, LORE→ЗНАНИЕ, WILL→ВОЛЯ,
  INFLUENCE→ВЛИЯНИЕ, STRENGTH→СИЛА, RECKONING→РАЗПЛАТА, Random→ПРОИЗВОЛНО;
  plus a 16-name AO transliteration table.
- **Card translation**: reuse the English `batch_NN.json` files directly (they hold
  English source — no re-extract) and produce `batch_NN.bg.json` for all 21 batches
  via a parallel Workflow fan-out (one agent per batch, glossary injected). Reinject
  and validate with the existing `cards_pipeline.py`.
- **UI/smali translation**: a Bulgarian copy of the UI edit script applies only the
  string set that actually shipped in Russian — `strings.xml` (6 strings +
  `app_name`="Eldritch BG"), the setup/main/remove layouts (+`-large`), and the small
  set of runtime smali strings (Random ×2, the validation message, and 5
  EldritchCompanion labels/toasts). Cyrillic written as `\uXXXX` escapes.
- **Font**: the existing `se-caslon-ant.ttf` already covers every Bulgarian glyph;
  reused as-is, no patch.
- **Icon**: `icon_tint.py` (Pillow) recolors the red Elder-Sign star to light green
  in HSV, preserving shading and alpha, across the 4 drawable densities. Target
  color `#8BC34A` exposed as a tunable knob.
- **Build**: apktool build → zipalign → apksigner sign with the new keystore →
  `eldritchCompanion.bg.apk` at repo root.

## Testing Decisions

Good tests here assert **external, observable behavior** — the shape and integrity
of produced artifacts and that the app runs — never internals of how a string was
replaced. Reuse the two existing seams rather than adding new ones (ideal seam count
is one; these are the highest points available):

- **Card pipeline validator** (`cards_pipeline.py::validate()`) — the primary seam,
  gating all 3634 translated units. Existing assertions: identical tag/id structure,
  preserved per-unit token counts, zero leftover English skill words. **New
  assertion added here**: zero leftover-Latin runs in translated prose (outside
  `[...]` tokens). Prior art: this function already exists and gated the Russian build.
- **UI/smali edit occurrence-count asserts** (`edit()` in the UI edit script) — each
  replacement declares an expected count and raises on mismatch. Prior art: the
  Russian `ui_smali_edit.py`.
- **End-to-end**: `apksigner verify` on the signed APK; on-device smoke test —
  install alongside EN + RU (three distinct icons), launch to Setup without crash,
  start games including the special-case Ancient Ones (Hypnos, Syzygy, Antediluvium,
  Nephren-Ka, Rise of the Elder Things), confirm Bulgarian cards/labels/toasts and an
  English AO dropdown.

## Out of Scope

- Translating the Ancient One dropdown or cards.xml deck tags (must stay English).
- Re-signing or modifying the English or Russian builds.
- Google Play / store distribution (side-load only); the `.idsig` v4 side-file.
- Font replacement or glyph additions (existing font suffices).
- Any new abstraction or generalized "multi-locale" build framework — the Bulgarian
  build is a straight parallel of the Russian one.
- Setting up an issue tracker or CI.

## Further Notes

- The Russian build contains at least one untranslated English fragment ("…recognize
  allusions to…") that the original validator did not catch; the new leftover-Latin
  check is specifically motivated by that miss.
- The stale AO-translation block in the Russian `ui_smali_edit.py` should be ignored —
  the committed Russian smali proves AO names shipped in English.
- Bulgarian alphabet uses no Ё/Ы/Э, so it is a subset of the glyphs the font already
  renders for Russian.
