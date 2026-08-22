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
