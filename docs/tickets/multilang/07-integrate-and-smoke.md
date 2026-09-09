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
## Re-smoke round 3 (device M3AIKN077068NDX, 2026-09-06)

Closed everything round 2 left open.

7. **Bulgarian card keywords localised.** `build/glossary_bg.json` had 22 identity
   mappings, so card-type keywords (INCANTATION, ITEM, RELIC, TOME, ...) and
   condition-deck names (MADNESS, BANE, INJURY, ...) stayed English inside
   Bulgarian card text - "получете 1 INCANTATION Заклинание". The glossary now
   carries Bulgarian for all 22, and `build/localize_bg_terms.py` applies them
   across the 21 terms-on BG batches (1265 substitutions); `gen_terms_off.py
   --all-bg` regenerates the terms-off batches from those, so both variants
   carry the localised keywords and the glossary star keeps toggling skill
   words only. `validate_variants.py` passes: five variants, parity 1086 IDs,
   glossary-diff clean for both languages.

   INCANTATION is "ЗАКЛИНАТЕЛСТВО" rather than "ЗАКЛИНАНИЕ" because the prose
   already uses "Заклинание" for Spell; "1 ЗАКЛИНАНИЕ Заклинание" would read as
   a stutter. The RU glossary still leaves BANE / BOON / ILLNESS / INJURY /
   TALENT in English - BG is now more fully localised than RU. Worth deciding
   whether RU should follow.

8. **Last five bytecode literals localised** (closes the ticket-04 gap noted
   above). `build/localize_ui_strings.py` converts `"EXPEDITION ["`,
   `"Mystic Ruins ["`, `"Dream-Quest ["`, `"Discard Pile is Empty."` and
   `"Expedition Deck is Empty."` to resource lookups. The three prefixes reuse
   the existing `btn_expedition` / `btn_mystic_ruins` / `btn_dream_quest`
   strings, whose `[LOCATION]` placeholder the button text now substitutes into
   (only the bare word `LOCATION` is replaced, so the brackets survive:
   `ЭКСПЕДИЦИЯ [Рим]`). Two new resources cover the toasts. Five string ids are
   pinned in `public.xml` at 0x7f07000e-0x7f070012 and mirrored in `R$string`.
   `assert_bytecode_localized.py` now guards all nine literals.

9. **The chosen Ancient One survives a language switch.** Android saves the
   spinner's position, which is meaningless once the adapter is rebuilt.
   `Setup.onSaveInstanceState()` now stores the selected name and
   `onRestoreInstanceState()` re-selects it after the repopulate from fix 5.

### Round-3 evidence

- `apksigner verify` passes (v1/v2/v3); aapt confirms the five pinned ids.
- Full round-2 regression re-run, 12/12 checks pass: Setup EN->RU->BG->EN,
  "The Key and the Gate" -> "Ключ и врата", deck toolbar re-inflate RU->BG,
  glossary star flips skill tokens both ways, parent screens follow a
  deck-screen switch, footer on every screen.
- Location button: `EXPEDITION [Tunguska]` / `ЭКСПЕДИЦИЯ [Рим]` /
  `ЕКСПЕДИЦИЯ [...]` - prefix localised, brackets preserved.
- Empty-discard toast in RU reads "Сброс пуст." (screenshot; toasts do not
  appear in a uiautomator dump).
- Nephren-Ka stays selected across EN->RU->BG on Setup; 9 expansion boxes and
  13 spinner rows survive EN->RU->EN.
- Bulgarian card text reads "получете 1 ЗАКЛИНАТЕЛСТВО Заклинание",
  "получете 1 РИТУАЛ Заклинание", "Състояние Параноя" - no English keywords
  left; the star still flips `[ВОЛЯ + 1]` <-> `[WILL + 1]` and `[ЗНАНИЕ]` <->
  `[LORE]` while leaving the card types Bulgarian.
- All five special-case Ancient Ones start in Bulgarian against the regenerated
  card XML with no crash-log entry.
## Re-smoke round 4 (device M3AIKN077068NDX, 2026-09-06)

10. **Russian brought to the same level as Bulgarian.** The RU batches turned
    out to be *mixed*, not merely five terms short: ЗАКЛЯТИЕ and РИТУАЛ were
    translated, while ALLY (27), RELIC (44), ITEM (21), TOME (15), GLAMOUR (15),
    WEAPON (8), TASK (8), TRINKET (7), MAGICAL (7), CHARACTER (3) and the
    guillemet-wrapped condition decks «MADNESS» (21), «INJURY» (27),
    «ILLNESS» (24), «BANE» (15), «TALENT» (10), «BOON» (2) were left English.
    `glossary_ru.json` now covers all of them (SERVICE and TASK added to
    card_types; BANE/BOON/ILLNESS/INJURY/TALENT/PURSUIT/DEAL/MADNESS to
    conditions) and 254 substitutions were applied across five batch files.

    `build/localize_bg_terms.py` is now `build/localize_card_terms.py <lang>` -
    one script for both languages instead of a BG-only copy.

    Note for anyone re-running the leftover sweep by hand: `grep "BANE"`
    silently misses `«BANE»` in this locale, because the boundary sits against a
    multi-byte guillemet. Grep without ``, or use the script's `--check`,
    which uses Python's Unicode-aware ``.

### Round-4 evidence

- `validate_variants.py`: five variants, parity 1086 IDs, glossary-diff clean
  for both languages; `apksigner verify` passes v1/v2/v3.
- Keyword sweep over `batch_*.ru.json` + `batch_*.ru.off.json` for all 22
  keywords: zero hits. Same for BG.
- Russian card text reads "Получите 1 заклинание ЗАКЛЯТИЕ", "Состояние
  «Галлюцинации»", "Состояние «Благословение»"; nothing English on screen.
- Full 12-check regression passes again; 9 expansion boxes and 13 spinner rows
  survive EN->RU->EN; all five special-case Ancient Ones start in Russian
  against the regenerated card XML with no crash-log entry.
## Round 5 — terminology checked against the published editions (2026-09-06)

### Bulgarian: no edition to check against

Eldritch Horror has never been published in Bulgarian. Bulgarian retailers
(time2play.bg, Ozone.bg, boardgames-bg.com, bgknijarnica.com) list only the
English edition, several explicitly noting there are no Bulgarian rules. The
whole BG glossary is therefore an original translation with no external
authority; it stands or falls on the maintainer's judgement.

### Russian: checked against Hobby World's «Древний ужас»

Sources, all official Hobby World PDFs:

- Справочник (rules reference) — alphabetical index, "см. Подтипы" entries
- Правила игры «Древний ужас» (base rulebook)
- «Под пирамидами», «Хребты безумия», «Мир грёз», «Таинственные руины»

| English | Official RU | Was | Verdict |
|---|---|---|---|
| Ally | союзник | СОЮЗНИК | correct |
| Weapon | оружие | ОРУЖИЕ | correct |
| Trinket | безделушка | БЕЗДЕЛУШКА | correct |
| Service | услуга | УСЛУГА | correct |
| Ritual | ритуал | РИТУАЛ | correct |
| Character | персонаж | ПЕРСОНАЖ | correct |
| Madness | безумие | БЕЗУМИЕ | correct |
| Bane | напасть | НАПАСТЬ | correct |
| Talent | талант | ТАЛАНТ | correct |
| Item | **вещь** | ПРЕДМЕТ | **corrected** |
| Glamour | **чары** | ГЛАМУР | **corrected** |
| Magical | **волшебная** | МАГИЧЕСКИЙ | **corrected** |
| Task | **задача** | ЗАДАНИЕ | **corrected** |
| Boon | **дар** | БЛАГО | **corrected** |
| Mystic Ruins | таинственные руины | Таинственные руины | correct |
| Strange Remnants | **Таинственные руины** | Загадочные руины | **corrected** |
| Dream-Quest | **сновидческие искания** | Сновидческий поиск | **corrected** |
| Expedition | экспедиция | ЭКСПЕДИЦИЯ | correct |

Quotes behind the corrections: the Справочник index lists the subtypes as
"Безделушка · Вещь · Волшебная · Оружие · Ритуал · Союзник · Услуга · Чары";
«Под пирамидами» and «Хребты безумия» write "активы-задачи" and
"активами-задачами"; «Под пирамидами» has "на карте состояния с подтипом
напасть или дар"; «Мир грёз» has "Локации сновидческих исканий" and "жетон
сновидческих исканий"; both printings of the Strange Remnants rulebook use
«Таинственные руины» throughout, for the expansion and the encounters alike
(«Загадочные руины» survives only in an old filename slug).

Applied by `build/fix_ru_official_terms.py` (157 substitutions across 17 batch
files, plus the glossary), with `values-ru/strings.xml` updated for the
expansion name and the Dream-Quest button.

### Not found in any official source

Relic, Tome, Incantation, Elixir, Illness, Injury, Pursuit and Deal do not
appear as named subtypes in the rulebooks that Hobby World publishes as PDFs;
they are presumably printed only on the cards themselves. The current values
(РЕЛИКВИЯ, ТОМИК, ЗАКЛЯТИЕ, ЭЛИКСИР, БОЛЕЗНЬ, ТРАВМА, ПРЕСЛЕДОВАНИЕ, СДЕЛКА)
are plausible and internally consistent but unverified.

### Open question: the five skill names

The Справочник states outright: "пять навыков: знания ([), общение (]),
внимание (|), сила (}) и воля ({)". The app's `skill_words` - the locked,
user-approved section, and by far the most visible tokens in play - use
ВЛИЯНИЕ for Influence and НАБЛЮДАТЕЛЬНОСТЬ for Observation, where the published
edition says **общение** and **внимание**. ЗНАНИЕ is singular where the edition
uses the plural «знания». СИЛА and ВОЛЯ match.

Not changed: `skill_words` is marked LOCKED and user-approved, changing it
rewrites every bracket token in the RU card text and both RU variants, and the
decision is the maintainer's to make.
### Expansion, prelude and deity names (found while verifying the above)

Checking the card terms surfaced seven more Russian UI strings that do not match
Hobby World's published titles. All corrected:

| English | Official RU | Was |
|---|---|---|
| Forsaken Lore | Забытые тайны | Забытые знания |
| Signs of Carcosa | Знамения Каркозы | Знаки Каркозы |
| The Dreamlands | Мир грёз | Мир снов |
| Dreamlands Board | Поле Мира грёз | Поле Мира снов |
| Masks of Nyarlathotep | Маски Ньярлатхотепа | Маски Ньярлатотепа |
| Cosmic Alignment prelude | Парад светил | Космическое выравнивание |
| "Prelude Card" | карта прелюдии | карта пролога |

«Забытые тайны» is the Hobby World title (hobbygames.ru/drevnij-uzhas-zabitie-tajni);
«Забытые знания» is the Ukrainian-market name. «Маски Ньярлатхотепа» is confirmed
by the publisher's own store page and six retailers. «Парад светил» is the
prelude that gates Mystic Ruins encounters in «Таинственные руины». Every
expansion rulebook says "карта прелюдии", never "пролога".

The deity's name was also respelled in card prose: 9 occurrences of
«Ньярлатотеп» -> «Ньярлатхотеп». The RU glossary's prose entry for Rise of the
Elder Things became «Возрождение Старцев» («Хребты безумия»: "если Древним
выбрано возрождение Старцев"), replacing «Возвышение Древних».

The Russian name of the Litany of Secrets prelude appears in no Hobby World PDF,
so only its "карта пролога" wording was corrected; the name itself is unverified.

### Round-5 device evidence

- Signature verifies v1/v2/v3; `validate_variants.py` passes (five variants,
  parity 1086 IDs, glossary-diff clean both languages).
- Full 12-check regression passes.
- Setup in Russian shows all eight corrected names; none of the superseded ones
  appear anywhere on the screen.
- Mystic Ruins button: «Таинственные руины [Великая Китайская стена - Шанхай]».
- Dream-Quest button: «Сновидческие искания [Неведомый Кадат]».
- Expedition button: «ЭКСПЕДИЦИЯ [Аркхэм]».
- Corrected card terms visible in play (ЗАДАЧА); none of ПРЕДМЕТ / ГЛАМУР /
  МАГИЧЕСКИЙ / ЗАДАНИЕ / БЛАГО remain on screen.
- 9 expansion boxes and 13 spinner rows survive EN->RU->EN; all five
  special-case Ancient Ones start in Russian with no crash-log entry.
## Round 6 — the five Russian skill names (2026-09-06)

The Справочник states: "На листе каждого сыщика указаны пять навыков: знания
([), общение (]), внимание (|), сила (}) и воля ({)". `skill_words` disagreed on
three of the five, so the locked section was reopened and corrected:

| English | Official RU | Was | Tokens rewritten |
|---|---|---|---|
| Observation | ВНИМАНИЕ | НАБЛЮДАТЕЛЬНОСТЬ | 889 |
| Influence | ОБЩЕНИЕ | ВЛИЯНИЕ | 538 |
| Lore | ЗНАНИЯ | ЗНАНИЕ | 553 |
| Strength | СИЛА | СИЛА | — |
| Will | ВОЛЯ | ВОЛЯ | — |

Reckoning stays РАСПЛАТА ("Расплата", Справочник index). 1980 bracket tokens
rewritten across all 21 terms-on batches; the terms-off batches were regenerated
from them, so the glossary star still swaps exactly these tokens and nothing
else. Every occurrence in the card text was already inside brackets, so the
substitution could not touch prose.

Bulgarian skill words are untouched - there is no Bulgarian edition to check
them against.

### Round-6 evidence

- `validate_variants.py` passes: five variants, parity 1086 IDs, glossary-diff
  clean for both languages; signature verifies v1/v2/v3.
- All five official tokens seen in play: `[ЗНАНИЯ]`, `[ОБЩЕНИЕ]`,
  `[ОБЩЕНИЕ - 1]`, `[ВНИМАНИЕ]`, `[ВОЛЯ]`, `[ВОЛЯ + 1]`, `[ВОЛЯ - 1]`. No
  `НАБЛЮДАТЕЛЬНОСТЬ` or `ВЛИЯНИЕ` anywhere in the RU tree.
- Glossary star still reverts them: `[ЗНАНИЯ]` -> `[LORE]`, `[ВОЛЯ + 1]` ->
  `[WILL + 1]`.
- Full 12-check regression passes; 9 expansion boxes and 13 spinner rows survive
  EN->RU->EN; all five special-case Ancient Ones start in Russian with no
  crash-log entry.

### Still open

- **Bulgarian is unverifiable in principle** - no published Bulgarian edition
  exists, so the whole BG glossary rests on the maintainer's judgement.
- **Eight Russian subtypes unverified**: Relic, Tome, Incantation, Elixir,
  Illness, Injury, Pursuit, Deal are not named in any Hobby World PDF, and
  neither is the Litany of Secrets prelude.
