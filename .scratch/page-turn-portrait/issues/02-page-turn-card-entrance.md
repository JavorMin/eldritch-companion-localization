# 02 — Page-turn card entrance and exit

**What to build:** Opening a card from any deck tile feels like turning a page in a book: the card face swings in around its left edge (the spine) in about 220 ms, over the dark screen background. The deck's back is never shown. Pressing the back arrow swings the page out the same way in about 180 ms and then leaves the screen. The motion is smooth on a mid-range phone (hardware layer for the duration of the turn) and the edge-on first frame does not pop (slight fade-in alongside the turn).

Everything else on the card screen stays as it is: the shuffle shake and relaunch (now covered by the page turn instead of the flip), the discard drop, the pager's own page transformer, and the reduced-motion path that skips animation entirely. The old deck-back overlay and its helper are removed, not left dormant.

**Blocked by:** None — can start immediately.

**Status:** done

- [x] Tapping a region/gate/expedition/research tile shows the card swinging in from the left spine in ~0.2 s with no deck back visible at any point
- [x] Back arrow swings the page out and returns to the board with no further transition
- [x] Shuffle and discard still work and animate as before
- [x] With the system animator duration scale at 0, the card screen shows no animation
- [x] The fx compile self-checks pass and the merged build's bytecode guard passes
- [x] The rotation pivot is set after layout so the hinge is the card's actual left edge, not its centre
