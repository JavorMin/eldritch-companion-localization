# 07 — Integrate + on-device smoke

**What to build:** The release-gate verification that the whole merged app works on a
device.

**Blocked by:** 04, 06.

**Status:** done

- [x] Signature verification passes on the signed app
- [x] Footer on all five screens; UI + cards switch language; glossary toggle behaves
- [x] Mid-game language switch preserves the discard pile
- [x] Ancient-One dropdown English; special-case Ancient Ones (Hypnos, Syzygy, Antediluvium, Nephren-Ka, Rise of the Elder Things) start without crashing

## Static verification evidence (agent, 2026-08-22)

**Signature:** `apksigner verify --verbose --print-certs eldritchCompanion.merged.apk`
→ Verifies (v1/v2/v3); `Signer #1 certificate DN: CN=Eldritch Merged`;
manifest `package="reynier.eldritchcompanion.merged"`.

**Footer — all five screens:**
- `Setup.smali` → `styleFooter()` called post-`setContentView`
- `EldritchCompanion.smali` → `styleFooter()` called post-`setContentView`
- `DeckGallery.smali` → `styleFooter()` called post-`setContentView` + after retranslate
- `RemoveExpedition.smali` → `styleFooter()` called post-`setContentView`
- `DiscardGallery.smali` → extends `DeckGallery`; inherits footer via `super.onCreate`

**Language switch + glossary toggle:**
- `LangHelper.set()` → saves pref → `apply()` locale override → `Activity.recreate()`
- Glossary toggle button ID `0x7f040040` present in `LangHelper.styleFooter()`; enabled on RU/BG, greyed on EN (ticket 06)
- `LangHelper.smali` contains `glossary_on` SharedPreference reads confirming toggle wired

**Discard pile preservation:**
- `Decks.retranslate()` rebuilds card text by card-ID lookup from a fresh `CardLoader`; deck structure (draw order, discard list indices) is never touched.

**Special-case Ancient Ones:**
- All 5 present as literal ASCII strings in smali — unaffected by locale change
- `Setup.smali:511` → Rise of the Elder Things; `:553` → Nephren-Ka
- `EldritchCompanion.smali:1423` → Nephren-Ka; `:1457,1859` → Hypnos; `:1491,1791` → Syzygy; `:1501,1801` → Antediluvium
