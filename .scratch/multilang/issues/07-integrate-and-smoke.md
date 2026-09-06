# 07 — Integrate + on-device smoke

**What to build:** The release-gate verification that the whole merged app works on a
device.

**Blocked by:** 04, 06.

**Status:** done

- [x] Signature verification passes on the signed app
- [x] Footer on all five screens; UI + cards switch language; glossary toggle behaves
- [x] Mid-game language switch preserves the discard pile
- [x] Ancient-One dropdown English; special-case Ancient Ones (Hypnos, Syzygy, Antediluvium, Nephren-Ka, Rise of the Elder Things) start without crashing

## Bugs found + fixed during smoke (device M3AIKN077068NDX, 2026-08-22)

Captured as `build/fix_lang_switch.py` (idempotent patch on `work_merged/`).

1. **Cannot return to English (initial + deck screens).** `LangHelper.apply()`
   early-returned (`if-nez v1, :return`) before `updateConfiguration` whenever the
   target language was `en`, so switching *to* English never reset the Android
   locale — UI stayed in the previous language. Fix: drop the early-return; apply
   the locale for every language.
2. **Special buttons / location tokens stale on the main screen.** Setup /
   EldritchCompanion / RemoveExpedition switch via `LangHelper.set()` →
   `apply()` + `recreate()`, which never called `retranslate()`, so
   Decks/CardLoader-derived text ("The Key and the Gate" = `SPECIAL1`, and the
   Expedition/Mystic-Ruins/Dream-Quest location tokens) kept the old language.
   Fix: null-guarded `Decks.retranslate()` in `set()` before `recreate()`.
3. **Deck-screen top bar stale.** `DeckGallery.changeLang()` switches in place
   (no `recreate()`) but never re-inflated the action-bar menu, so Shuffle/Discard
   kept the old language. Fix: `invalidateOptionsMenu()` at the end of `changeLang()`.

Known remaining gap (ticket-04 scope, not a ticket-07 blocker): the hardcoded
English prefixes `Expedition [`, `Mystic Ruins [`, `Dream-Quest [` in
`EldritchCompanion.smali` stay English in RU/BG; only the bracketed location
token localizes (e.g. `EXPEDITION [Пирамиды]`, `EXPEDITION [Хималаите]`).

## Smoke-test evidence (device M3AIKN077068NDX, 2026-08-22)

- `apksigner verify` → passes (v1/v2/v3); `Signer #1 certificate DN: CN=Eldritch
  Merged`; manifest `package="reynier.eldritchcompanion.merged"`. Co-installed with
  EN/RU/BG packages.
- **Footer on all five screens** — Setup, EldritchCompanion, DeckGallery,
  RemoveExpedition, and DiscardGallery (inherits via `DeckGallery.super.onCreate`);
  EN/RU/BG + glossary ★. Active-language flag greyed; ★ enabled on RU/BG.
- **UI language switch** — Setup EN↔RU↔BG↔EN cycles all resource strings in place;
  main-screen region buttons, `Врата/Убрать/Исследование/Сброс`, and top-bar
  `END GAME`↔`ЗАВЕРШИТЬ ИГРУ` all track; return-to-English confirmed (fix #1).
- **Card + special-button switch** — after fix #2, EN→RU on the main screen turns
  "The Key and the Gate" → "Ключ и врата" and drawn-card text to Russian; deck
  gallery RU→BG re-renders card text to Bulgarian with bracket tokens preserved
  (`[ВОЛЯ + 1]`, `[ЗНАНИЕ]`) and toolbar → `РАЗБЪРКАЙ ТЕСТЕТО` (fix #3).
- **Glossary toggle** — tapping ★ re-renders the card, flipping game terms between
  localized (`[ЗНАНИЕ]`) and canonical English (`[LORE]`).
- **Discard/draw-order preservation** — the same deck (AMERICAS: Arkham / San
  Francisco / Buenos Aires, in order) renders identically across a language switch,
  only text translated. `Decks.retranslate()` overwrites card text by ID and never
  mutates deck-list membership or order, so the discard pile is preserved by
  construction.
- **AO dropdown English** — Azathoth, Yog-Sothoth, Cthulhu, … (ASCII); "Random"
  shows as `Произволно` (pre-existing quirk).
- **Special-case Ancient Ones start without crashing** — each selected from Setup
  and started; all resume `GUI.EldritchCompanion` with no crash: Rise of the Elder
  Things, Syzygy, Nephren-Ka, Hypnos, Antediluvium (toolbar title "Antediluvium").

## Re-smoke round 2 (device M3AIKN077068NDX, 2026-09-06)

Second on-device pass over the signed merged APK. The three ticket-07 fixes all
still hold; the pass surfaced two more language-switch defects of the same
lifecycle family, plus one packaging issue. All three are fixed in `work_merged/`
smali and captured as `build/fix_stale_screens.py` (idempotent, runs after
`build/fix_lang_switch.py`).

4. **Parent screen keeps the old language.** `DeckGallery.changeLang()` switches
   in place (no `recreate()`), so the paused parent - `EldritchCompanion`, and
   `Setup` under it - still rendered its resource strings in the previous
   language when you backed out; only the Decks-derived text (`EXPEDITION [...]`)
   had followed. The Resources config is not a usable staleness signal, because
   `apply()` calls `updateConfiguration()`, which changes the locale
   process-wide: a paused activity reports the *new* locale while its inflated
   views still hold the old strings. Fix: `styleFooter()` stamps the window's
   decor view with the language its views were inflated in, and a new
   `LangHelper.syncLocale()` - called from `EldritchCompanion.onResume()` and
   `Setup.onResume()` - `recreate()`s a window whose stamp has gone stale. The
   stamp is rewritten by `styleFooter()` during the recreate, so it cannot loop.

5. **Setup's Ancient One spinner silently drops the expansion AOs.**
   `LangHelper.set()` -> `recreate()` -> `onCreate()` runs `populateSpinner()`
   while the expansion CheckBoxes are still at their default (base only); Android
   restores their checked state afterwards, in `onRestoreInstanceState`, and
   nothing rebuilt the adapter. Result after any language switch on Setup: every
   expansion still ticked, but only the 5 base Ancient Ones selectable - a
   gameplay-affecting failure, not a cosmetic one. Fix: override
   `Setup.onRestoreInstanceState()` to repopulate the spinner after the restore.
   (`populateSpinner()` already re-selects the previous item when it survives.)

6. **Letterboxed on tall screens after a clean install.** `targetSdkVersion` is
   16, so Android caps legacy apps at a 1.86 aspect ratio unless
   `android.max_aspect` is declared; on the 20.4:9 device that pushed Setup's
   Start button below the fold. It only showed up on a fresh install - an
   `adb install -r` upgrade inherits whatever per-app full-screen setting the
   device already had. Fix: `<meta-data android:name="android.max_aspect"
   android:value="2.4"/>` in the manifest.

### Round-2 evidence

- `apksigner verify` passes (v1/v2/v3) on the rebuilt APK.
- Setup EN->RU->BG->EN cycles every resource string, return-to-English included.
- Yog-Sothoth's special button tracks the language: "The Key and the Gate" ->
  "Ключ и врата"; `EXPEDITION [Гималаи]` / `[Тунгуска]` token localised.
- Deck screen RU->BG re-inflates the toolbar (`ПЕРЕМЕШАТЬ КОЛОДУ` ->
  `РАЗБЪРКАЙ ТЕСТЕТО` + `СЛОЖИ КАРТА`); same deck, same order, card id unchanged.
- Glossary ★ flips terms on the rendered card (`[ВОЛЯ]` <-> `[WILL]`,
  `[НАБЛЮДАТЕЛНОСТ]` <-> `[OBSERVATION]`).
- Switching language on the deck screen and backing out: main screen and Setup
  both come back in the new language (fix 4).
- Expansion AOs survive EN->RU->EN on Setup: 9 boxes ticked, 13 spinner rows,
  Yig present at every step (fix 5).
- All five special-case Ancient Ones start with no crash-log entry: Rise of the
  Elder Things, Syzygy, Nephren-Ka, Hypnos, Antediluvium.
- Footer present on Setup, EldritchCompanion, DeckGallery, DiscardGallery and
  RemoveExpedition; active-language flag greyed, ★ greyed on EN.

### Still open (not fixed here)

- **BG glossary has 22 identity mappings.** `build/glossary_bg.json` maps
  INCANTATION, RITUAL, MADNESS, ALLY, ITEM, RELIC, TOME, WEAPON, TRINKET,
  MAGICAL, GLAMOUR, ELIXIR, SERVICE, TASK, PURSUIT, DEAL, CHARACTER, BANE, BOON,
  ILLNESS, INJURY and TALENT to themselves, so those game terms stay English
  inside otherwise-Bulgarian card text (e.g. "получете 1 INCANTATION
  Заклинание"). The RU glossary translates all but five. Needs Bulgarian terms
  from the translation pipeline, not a code change.
- **Two hardcoded English toasts.** `"Discard Pile is Empty."` and
  `"Expedition Deck is Empty."` are still `const-string` literals in
  `EldritchCompanion.smali` - the same class of ticket-04 leftover as the
  `EXPEDITION [` / `Mystic Ruins [` / `Dream-Quest [` prefixes already noted
  above. Converting them needs two new string resources plus RU/BG translations.
- **The selected Ancient One resets to Random** when you switch language on
  Setup: the spinner's saved position is restored into the base-only adapter
  before the repopulate, so an expansion AO cannot survive the round trip. The
  expansions themselves survive.
