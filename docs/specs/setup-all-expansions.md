# Spec: Crisp expansion glyphs, "All" expansions switch, Setup crash sweep

**Triage:** ready-for-agent
**Source:** grilling session 2026-09-08; plan `~/.claude/plans/i-want-the-icons-delegated-spindle.md`.
**Status:** open

> No project issue tracker is configured (no git remote). Published as a repo file, like
> `docs/specs/page-turn-portrait.md`.

## Problem Statement

On the Setup screen the eight expansion glyphs read as soft white blobs. The symbols are black
glyphs with a white outline, and the screen tints every opaque pixel white, so all interior detail
is lost; at a glance Forsaken Lore, Strange Remnants and Under the Pyramids are the same shape.

Enabling a full collection means ticking eight rows one by one. There is no single control that
turns every expansion on, and no way to see all the add-on rows (Antarctica board, Cosmic
Alignment, Egypt, Litany of Secrets, Dreamlands board) at once without ticking their parents
first.

The owner also wants Setup exercised through a range of scenarios on a real phone, and any crash
that turns up fixed.

## Solution

The expansion glyphs are drawn inverted, the way the approved prototype drew them: the glyph
becomes near-white with its interior detail intact, the outline turns near-black and disappears
into the night sky. Base keeps its Elder Sign vector.

The EXPANSIONS header row gains an **All** switch on its right, styled from the redesign's
accent palette. Switching it on ticks every expansion (Base included) through the app's own
handlers, so the add-on rows unfold beneath their parents, unticked. Switching it off unticks
every expansion except Base, so Start still has a game to start. The switch always tells the
truth: it shows on only while every expansion is ticked, and flips off by itself when one is
unticked by hand. The label is localized (EN "All", RU "Все", BG "Всички").

All three apps (Merged, RU, BG) get the change. Setup is swept through the scenario list below
on the attached phone, RU and BG get a smoke pass, and the README's Setup screenshots are
refreshed.

## User Stories

1. As a player, I want each expansion glyph to show its real symbol, so that I can recognise an expansion by its icon and not only by its name.
2. As a player, I want the glyphs to stay legible against the star field, so that the icons do not vanish where a star sits behind them.
3. As a player with the full collection, I want one switch that ticks every expansion, so that I do not tick eight rows before every game.
4. As a player, I want the All switch to sit with the EXPANSIONS header, directly under the Ancient One picker, so that it reads as the master control for the list beneath it.
5. As a player, I want the add-on rows to unfold when I switch All on, so that I can see which boards and card sets I could add.
6. As a player, I want the add-ons to stay unticked when I switch All on, so that side boards I do not own are not silently added to my game.
7. As a player, I want to tick an add-on after switching All on, so that a full collection with the Antarctica board is two taps, not nine.
8. As a player, I want switching All off to leave Base ticked, so that Start still works afterwards.
9. As a player, I want switching All off to untick and hide the add-ons along with their parents, so that no orphaned add-on survives with its parent off.
10. As a player, I want the switch to flip off when I untick one expansion by hand, so that the switch never claims a state the list does not have.
11. As a player, I want the switch to flip on when I tick the last remaining expansion by hand, so that it reflects the list rather than my last tap on it.
12. As a player, I want the Ancient One picker to show every Ancient One once All is on, so that the switch and the picker agree.
13. As a player, I want the Random subline to keep reading "Drawn from the enabled expansions" after using the switch, so that Random's meaning is unchanged.
14. As a player, I want the switch to survive switching the language mid-setup, so that my choices are intact after the screen rebuilds itself.
15. As a player, I want the switch label in my language, so that the control matches the rest of the localized screen.
16. As a player, I want the switch to look like part of the redesign, so that it does not read as a stock Android control dropped onto the night sky.
17. As a player, I want tapping anywhere on the header row to flip the switch, so that the target is not a 20 dp thumb.
18. As a player, I want switching All on and off rapidly to end in a consistent state, so that a fast double tap does not leave a row half-collapsed or hidden while ticked.
19. As a player, I want Start with All on to open a deck table holding every deck, so that the switch and the game agree.
20. As a player, I want End game to bring me back to Setup with the switch and rows as I left them, so that the next game starts from the same collection.
21. As a player, I want backgrounding the app on Setup and returning to leave everything intact, so that a phone call does not reset my collection.
22. As a player, I want unticking Base with All on and pressing Start to behave as it does today (the app's own "choose an expansion" refusal), so that the switch adds no new failure mode.
23. As an RU or BG player, I want the same switch and glyphs in my single-language app, so that the three apps stay one design.
24. As the owner, I want the change confined to the Setup view layer, so that the game logic, view ids and click handlers survive untouched.
25. As the owner, I want the merged patch refreshed, so that the merged app stays reproducible from the English APK plus one file.
26. As the owner, I want the README screenshots to show the new Setup, so that the docs do not advertise the blob icons.
27. As the owner, I want every crash found during the sweep fixed, not logged, so that the sweep leaves the app better than it found it.

## Implementation Decisions

- **Glyph invert.** The tint on the expansion glyph image views is replaced by a colour-matrix
  invert equivalent to the prototype's `invert(.9)`: channel' = 233 − 0.9·channel, alpha
  untouched. Black glyph pixels land on the design's text tone; the white outline lands near
  black. No PNGs change, glyph size stays 20 dp. Base's Elder Sign row is not inverted.
- **Placement.** The EXPANSIONS kicker becomes a horizontal row: kicker left, then a muted
  "All" caption and an Android `Switch` right-aligned. The whole row forwards taps to the switch,
  the same pattern the expansion rows use for their checkboxes.
- **Styling.** The switch hides its own text and split track and takes custom track and thumb
  drawables built from the existing rect and oval helpers as state lists: track 36×14 dp,
  checked = accent tint fill with 1 dp accent stroke, unchecked = 1 dp border stroke; thumb
  20 dp oval, checked = accent, unchecked = muted. API 21 safe, no tint-list APIs.
- **Switching on/off drives the app's handlers.** For each top-level expansion whose checked
  state differs from the target, and which is enabled, the switch performs a click on that
  expansion's checkbox. Setting the checked flag directly is not acceptable: only a click runs
  the layout's `onClick` handlers, and those are what enable the add-on checkboxes and
  repopulate the Ancient One spinner. Add-ons are never clicked by the switch. Off skips Base.
- **Derived state.** The switch's checked state is recomputed as "every top-level expansion is
  checked" from the existing per-checkbox checked-change listener, which already runs for hand
  taps, for the app's own cascades, and for the state restore after a language-switch recreate.
  A re-entrancy guard keeps the switch's own listener quiet while it is being synced.
- **Strings.** One new redesign string key for the caption, in the redesign strings file that
  the apply script already merges into every tree's `values`, `values-ru` and `values-bg`.
- **Glossary.** `CONTEXT.md` gains **Add-on**: an option that exists only while its parent
  expansion is ticked (Antarctica board, Cosmic Alignment, Egypt, Litany of Secrets, Dreamlands
  board). Avoid: bonus map, sub-board, child row.
- **Shipping.** fx compile, apply to the merged tree, snapshot the merged patch, reproducible
  merged, RU and BG builds, install all three. versionCode stays 13, versionName 9.0.

## Testing Decisions

- A good test drives the app the way a player does and judges what is on screen and in logcat;
  it does not inspect view hierarchies for private state.
- **One seam: the on-device sweep.** The attached phone runs each scenario below through adb
  taps, with logcat filtered to fatal exceptions in the app's process. A screenshot per
  scenario is the evidence. This is the seam the page-turn and redesign tickets used.
- The fx compile self-checks (JVM, assertions on) keep running; no new self-check is added, the
  switch logic is a five-line loop over the app's own checkboxes.
- Scenarios, merged app:
  1. All on: every top-level ticked, five add-on rows unfolded and unticked, picker shows Random plus sixteen Ancient Ones.
  2. All off: only Base ticked, add-on rows folded.
  3. All on, untick one by hand: switch off; tick it again: switch on.
  4. Rapid on/off/on and off/on/off.
  5. All on, tick Antarctica board, All off: Antarctica board unticked, disabled, hidden.
  6. All on, Start: deck table shows every deck; End game: Setup returns with state intact.
  7. All on, EN to RU to BG to EN: switch on, rows correct, caption localized each time.
  8. Home then return; Back from Main to Setup.
  9. All on, untick Base, Start: the app's own refusal, iris cleared, screen usable.
  10. Glyph screenshot compared with `docs/setup-en.png`: interior detail visible.
- Smoke pass, RU and BG apps: All on, All off, Start, End game.
- Any fatal found is fixed at its root and its scenario re-run before shipping.

## Out of Scope

- Larger or vector expansion symbols. Only the 45 px wiki symbols exist offline; the invert
  restores the detail the prototype showed from the same source.
- Remembering the pre-switch selection to restore it on off.
- A switch for the add-ons themselves.
- Crash sweeps of Main, the card screen or the Expedition Deck screen beyond what scenarios 6
  and 8 pass through.

## Further Notes

- Device: M3AIKN077068NDX, 1080×2448 at 420 dpi. 20 dp is 52.5 px, so the 45 px glyphs are
  upscaled 1.17×; acceptable once the detail is back.
- The redesign's Java is the only thing edited; no smali is written by hand, per the pipeline.
