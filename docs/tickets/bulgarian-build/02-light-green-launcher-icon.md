# 02 — Light-green launcher icon

**What to build:** The Bulgarian app's launcher icon recolored from the red
Elder-Sign star to light green, so it is visually distinct from the red English
build and the Russian build on the home screen.

**Blocked by:** 01 — Installable Bulgarian shell (needs the `work_bg/` tree to write icons into and a build to verify).

**Status:** ready-for-agent

- [ ] `build/icon_tint.py` (Pillow) recolors each `work_bg/res/drawable-{mdpi,hdpi,xhdpi,xxhdpi}/ic_launcher.png` from red to target `#8BC34A`, working in HSV so the star's shading and transparency are preserved.
- [ ] The target color is exposed as a tunable knob at the top of the script (on-device shade may need eyeballing).
- [ ] A rebuilt APK shows a light-green star icon, clearly distinct from the red original.
