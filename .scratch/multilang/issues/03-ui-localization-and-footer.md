# 03 — UI localization via resources + language footer

**What to build:** A footer with three flags (and a greyed, inert toggle) on every screen
that switches all resource-based UI text between English, Russian, and Bulgarian
on-demand. Card text stays English at this stage.

**Blocked by:** 01.

**Status:** done

- [x] Language setting persisted and mirrored to process-global state; defaults to English
- [x] Layout/menu strings externalized to per-language resources (translations harvested from the RU/BG builds)
- [x] Global locale override applied on language change and on the current screen
- [x] Footer present on all five screens (pinned below the card pager on the gallery)
- [x] Toggle shown greyed/disabled while English is selected
- [x] Tapping a flag switches all resource UI (menus, buttons, Setup labels, region buttons, deck display labels) in place
