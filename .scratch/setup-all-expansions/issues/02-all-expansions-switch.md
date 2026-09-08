# 02 — All expansions switch

**What to build:** The EXPANSIONS header row on Setup, directly under the Ancient One picker, gains an **All** switch on its right: a muted caption ("All" / "Все" / "Всички") and a switch styled from the redesign's palette (accent-tinted track and accent thumb when on, border track and muted thumb when off). Tapping anywhere on the header row flips it.

Switching it on ticks every expansion, Base included, by clicking each expansion's own checkbox so the app's handlers run: the add-on rows (Antarctica board, Cosmic Alignment, Egypt, Litany of Secrets, Dreamlands board) unfold beneath their parents and stay unticked, and the Ancient One picker fills with every Ancient One. Switching it off unticks every expansion except Base, folding and unticking the add-ons with their parents. The switch shows on only while every expansion is ticked: unticking one by hand flips it off, ticking the last one by hand flips it on, and it reads the restored state correctly after a language-switch recreate.

`CONTEXT.md` gains the glossary term **Add-on**: an option that exists only while its parent expansion is ticked. Avoid: bonus map, sub-board, child row.

Compiled, applied to the merged tree, built and installed on the attached phone.

**Blocked by:** None — can start immediately.

**Status:** ready-for-agent

- [ ] All on: every top-level expansion ticked, five add-on rows unfolded and unticked, picker shows Random plus sixteen Ancient Ones
- [ ] All off: only Base ticked, add-on rows folded and their boxes unticked and disabled
- [ ] All on, untick one expansion by hand: switch off; tick it again: switch on
- [ ] Rapid on/off/on and off/on/off end with rows and switch consistent
- [ ] All on, tick Antarctica board, All off: Antarctica board unticked, disabled, hidden
- [ ] Caption reads All / Все / Всички in the three languages of the merged app
- [ ] The switch and header row look like the redesign, not a stock control
- [ ] CONTEXT.md defines Add-on
- [ ] The fx compile self-checks pass and no fatal appears in logcat during the above
