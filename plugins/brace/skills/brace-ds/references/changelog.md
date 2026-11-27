# Changelog

## [1.1.1] - 2026-11-27

### Fixed
- Converted `BottomTabBar` (`32:80`) to `COMPONENT_SET` (`Active=Courses|Practice|Profile`) and updated `02`, `06`, `07`, and `Check/320` screens.
- Redrew `Brand / Google` (`23:410`) as centered linear `G` with `SCALE` constraints; verified on `01 / Login`.
- Updated `Input State=Default` border to `border/strong`, improved `Button State=Disabled` visibility with `text/disabled` on `bg/elevated`, and set `bg/overlay` to `#0A0D11B8` (72% alpha).
- Bound `gap`/`padding` in `23:511` and `23:542` to `space/*`; fixed `Archive` text `1:31` and added inventory counting method in `Read me` (`4:5`).
- Added 4 regression tests (`Test 17`–`Test 20`), expanded `tokens.md` contrast table to 22 pairs, and added rules 10–11 to `SKILL.md`.

## [1.1.0] - 2026-11-27

### Changed
- Standardized product naming across Figma (`Cover`, `Read me`) and plugin repository to **Brace**.
- Switched `Theme` (`Dark` only) to Obsidian (`#0E1116`) / Electric Lime (`#B8F34A`) / Soft Violet (`#A58FFF`) palette and verified all 18 WCAG 2.1 contrast pairs programmatically (`>= 4.5:1` text, `>= 3.0:1` borders).
- Removed legacy variable collections (`1:2`, `1:15`) and 18 unused primitives (`slate/*`, `indigo/*`, etc.).
- Added `Tabs/Toggle`, `List item`, `Heatmap`, 6 Lucide icons (18 total), `Colors`/`Typography`/`Spacing & Radius` sections on `Foundations`, and 12 individual component documentation cards on `Components`.
- Rebuilt `01 / Login` (GitHub/Google OAuth + `TopAppBar`), `04 / Quiz` (`Option Card`), `07 / Profile` (`Heatmap` component), and `09 / Plans` (`Tabs/Toggle`), plus 4 new tests (`Test 13`–`Test 16`).
- Reset git history to a clean single root commit on `main` using `NurikBM@users.noreply.github.com`.

## [1.0.0] - 2026-11-27

### Changed
- Initial mobile design system aligned with `S1yLTTLnRo0xlNJjWY6hxq` inventory.
