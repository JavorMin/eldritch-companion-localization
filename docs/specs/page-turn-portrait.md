# Spec: Page-turn card entrance, portrait lock, crash triage

> No project issue tracker is configured (no git remote). This spec is published as
> a repo file, like `docs/specs/bulgarian.md`.

## Problem Statement

Testing the 9.0 redesign on the phone (ASUS I005DA) raised three complaints:

1. Opening a card shows the deck's back and then 3D-flips it over (~340 ms in,
   ~520 ms out). It feels slow, and the back is unwanted.
2. Rotating the phone gives a cramped landscape layout. The app should always be
   portrait.
3. "A lot of crashes."

## Findings (facts, not decisions)

- The flip is `CardFx.flipIn()` / `CardFx.back()` / `CardFx.deckBack()` in
  `build/fx/src/reynier/eldritchcompanion/GUI/fx/CardFx.java` (~lines 836–883).
  Both the deck back and the pager get `cameraDistance = 900·density`; the front
  turns −90°→0° with `PathInterpolator(.2,.8,.2,1)`. Skipped entirely under
  reduced motion.
- No manifest or code anywhere sets orientation. All five activities
  (`EldritchCompanion`, `Setup`, `RemoveExpedition`, `DeckGallery`,
  `DiscardGallery`) lack `screenOrientation`/`configChanges`, so every rotation
  destroys and recreates the activity, re-running the `attach` hooks and every
  entrance animation.
- `build/redesign_apply.py` runs on all three trees (merged/ru/bg) in every build
  and already reads the manifest; it is the single place to add a manifest rule.
- The phone's dropbox holds exactly three crashes, all from Sep 7 builds older
  than the shipped APKs, and both root causes are already fixed:
  - `Decks.getRemovedExpeditionLocations` NPE (merged v12/v13, 10:07–10:08):
    receiver-first `card.encountered.equals("removed")`; fixed in `129abb4` via
    the `customize_expedition.py` repair pass. Re-tested today: Expedition Deck
    screen opens.
  - `NoSuchFieldError Config.EMPTY_LABEL` in `MainFx.dress` (bg, 14:51): a
    merged-only field read from a single-language APK; fixed in
    `MainFx.expeditionEmpty()` and shipped by the slice 8 rebuild. Re-tested today:
    bg in-game board renders.
- One latent NPE remains in the same pattern: `MainFx.java:554`
  `at.equals(a.getString(id))` where `at` can be null in the merged app for an
  empty expedition deck before `LangHelper.apply` has run.
- Rebuild chain: `build_merged.ps1` re-decompiles and applies `merged.patch` only —
  it does not run `redesign_apply.py`. Any Java edit needs
  `fx_compile → redesign_apply work_merged → snapshot_merged` before it, or the
  merged APK silently ships stale smali. RU/BG builds run the Python scripts
  themselves and only need `fx_compile` first.

## Solution

Replace the deck-back flip with a fast book-page turn hinged on the card's left
edge; lock every activity to portrait through the one script every build already
runs; treat the logged crashes as fixed, verify that on device, and close the one
remaining receiver-first `equals`. Rebuild all three APKs, install, commit once.

## User Stories

1. As a player, I want the card to swing in like a turned page in about a fifth of a second, so that drawing a card feels immediate.
2. As a player, I never want to see the deck's back when I open a card, so that the screen shows the card, not a placeholder.
3. As a player, I want closing the card screen to swing the page back out, so that open and close feel like one gesture.
4. As a player, I want the shuffle shake and the discard drop to keep working, so that only the entrance changes.
5. As a player, I want the animation to stay smooth on a mid-range phone, so that the shorter motion doesn't stutter.
6. As a player, I want every screen — including New game — to stay portrait no matter how I hold the phone, so that the layout never becomes cramped.
7. As a player with reduced motion enabled, I want the card screen to still skip animations, so that the accessibility setting is honoured.
8. As a maintainer, I want the portrait rule applied by the shared build step, so that merged, RU and BG cannot drift.
9. As a maintainer, I want the crash log's two root causes confirmed fixed on the installed build, so that "a lot of crashes" is closed with evidence, not assumption.
10. As a maintainer, I want the remaining receiver-first `equals` in `MainFx` reversed, so that the pattern that caused crash A cannot recur there.
11. As a maintainer, I want one commit carrying source, patch and the three APKs, so that history never has a commit whose APKs don't match its source.

## Implementation Decisions

- **Hinge**: left edge — `pager.setPivotX(0)`, set after layout (inside `ready()`,
  which is already `post`-ed). Camera distance stays `900·density`.
- **Under the page**: nothing. `deckBack()` is deleted; no overlay is added to
  `host`. The page swings in over the dark screen background.
- **Timing**: enter `rotationY 90°→0°` in **220 ms** with the existing `enter()`
  interpolator plus `alpha 0.6→1`; close `0°→90°` in **180 ms** with
  `AccelerateInterpolator`, then `a.finish(); overridePendingTransition(0,0)`.
- **Smoothness**: `ViewPropertyAnimator.withLayer()` on both animations (hardware
  layer for the duration, released on end).
- **Untouched**: `shuffle()` (shake + relaunch, now covered by the page turn),
  `discardCard()` (drop), `Ui.reducedMotion` early returns, the ViewPager's own
  `DepthPageTransformer`.
- **Portrait**: in `redesign_apply.py::main()` right after the manifest is read,
  one idempotent substitution —
  `<activity ` → `<activity android:screenOrientation="portrait" ` for every
  activity lacking one — written back to `AndroidManifest.xml`. Value is
  `portrait` (never upside-down), not `sensorPortrait`. No `configChanges` needed:
  the OS never rotates a portrait-locked activity. Docstring step list updated.
- **Hardening**: `MainFx.java:554` → `a.getString(id).equals(at)`.
- **No new crash fixes**: both logged crashes are already fixed; only a regression
  check is added to verification.
- **Delivery**: `fx_compile.ps1` → `redesign_apply.py work_merged` →
  `snapshot_merged.py` → `build_merged.ps1` → `build_lang.ps1 ru` →
  `build_lang.ps1 bg` → `adb install -r` ×3 → one commit.

## Testing Decisions

Assert observable behaviour on the built artifacts and the device; reuse the seams
that already exist:

- **`fx_compile.ps1` self-checks** (`java -ea` mains) and **`build_merged.ps1`'s
  bytecode guard** (`assert_bytecode_localized.py`, expects exactly one `"EMPTY"`)
  must pass unchanged.
- **Manifest**: `screenOrientation="portrait"` appears 5× in each of
  `work_merged/`, `work/`, `work_bg/` `AndroidManifest.xml`; `build/merged.patch`
  diff shows only the manifest lines and the fx smali.
- **Idempotence**: running `redesign_apply.py` twice on one tree yields an
  identical manifest.
- **On device**: `adb shell settings put system accelerometer_rotation 0` +
  `user_rotation 1` → every screen (setup, board, card, expedition, discard) stays
  portrait; settings restored afterwards.
- **Card screen**: tap a region tile → page swings in from the spine in ~0.2 s, no
  deck back; back arrow → page swings out; shuffle and discard still work; with
  animator duration scale 0 nothing animates.
- **Crash regression**: open the Expedition Deck (pencil on the expedition tile),
  discard a card, reopen it; play the bg app to its board. `adb shell dumpsys
  dropbox | grep data_app_crash | tail -1` must still be the 2026-09-07 14:51 entry.

## Out of Scope

- Any other animation on the card screen (shuffle, discard) or elsewhere.
- Landscape layouts of any kind.
- `assert_bytecode_localized.py` guarding only `work_merged` (RU/BG builds get no
  bytecode guard) and `validate_variants.py` not being called by any build script —
  both noted in the commit body as follow-ups, not fixed here.
- Refreshing `docs/*.png`: the static screens are unchanged by an animation edit.

## Further Notes

- Crash traces naming `RemoveExpedition.java:69` with no `fx` frames come from a
  pre-redesign 8.0 APK; any APK built from the current trees is past that bug.
- `Config.EMPTY_LABEL` is a merged-only field; the `build/fx/stubs/Config.java`
  classpath is the guard that stops fx code referencing it, so the bg crash cannot
  recur without failing `javac`.
- Locking portrait also removes the destroy/recreate on rotation, which was
  re-running every entrance animation and dropping `CardFx` in-memory state.
