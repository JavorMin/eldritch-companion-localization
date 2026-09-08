# 01 — Portrait lock on every screen

**What to build:** However the phone is held, every screen of all three apps — New game, the board, the card screen, the Expedition Deck, the discard pile — stays in normal portrait. No landscape layout is ever shown, and rotating the phone no longer restarts the screen or replays its entrance animation.

The rule lives in the one apply step that every build (merged, RU, BG) already runs, so the three apps cannot drift. Value is `portrait` (never upside-down), not `sensorPortrait`. Applying the step twice to the same tree must leave the manifest unchanged.

**Blocked by:** None — can start immediately.

**Status:** done (5868f68)

- [x] Each of the five activities in the merged, RU and BG manifests carries `screenOrientation="portrait"` after the apply step
- [x] Running the apply step a second time produces a byte-identical manifest
- [x] On the phone with auto-rotate on and the device turned sideways, every screen of the merged app remains portrait
- [x] The apply script's docstring step list mentions the portrait rule
