# Changelog

## [1.4.2] - 2026-11-28

### Fixed
- **`X5s743ne0xaIgKKMMCRaTz` (`15 / Lesson AI` `46:521` & `Test 11 / Lesson AI Open` `20:185`):** set `layoutSizingHorizontal = "FILL"` (`343 px`) on `AI Prompt Chip` (`46:539`, `20:197`) to eliminate text overflow (`"Why does range(3) stop at 2?"`).
- **Main File Overflow Scan:** scanned all 16 `Templates` (`1:37`) and all 28 `Tests` (`14:2`) frames in `X5s743ne0xaIgKKMMCRaTz` (`0` remaining overflows) and re-exported `docs/preview/15-lesson-ai.png`.
- **Version Sync:** bumped version to `1.4.2` across `README.md`, `SUBMISSION.md`, `plugin.json`, `marketplace.json`, `SKILL.md`, `recipes.md`, `flows.md`, and `changelog.md`.

## [1.4.1] - 2026-11-28

### Added
- **Rule 23 (`SKILL.md`):** set `layoutSizingHorizontal = "FILL"` on `AI Prompt Chip` (`18:318` defaults to fixed `180 px`) and keep chip prompts to one concise line.
- **Recipe 12 (`references/recipes.md`):** added text-overflow check (`n.width > parent.width` / `maxInner`) to the screen audit script.
- **`USAGE.md`:** 1-page designer guide covering installation, `/brace-ds`, 3 ready prompts, capabilities/limitations, and prototype wiring.
- **Requirements & Node ID Guidance:** documented access requirement for `X5s743ne0xaIgKKMMCRaTz` in `README.md` and `SUBMISSION.md`, and node-ID lookup note in `references/screens.md`.
- **`docs/preview/` & `README.md` Preview Section:** exported 16 template PNGs and 6 blind run PNGs directly from Figma.

### Fixed
- **`03 / Lesson AI` (`1:307` in `bFnesb69aNT1RpI2kXj55c`):** fixed `AI Prompt Chip` (`1:325`) text overflow by setting `layoutSizingHorizontal = "FILL"` (`343 px`).
- **`README.md`:** removed `"not tested by author"` under Claude Code and removed the `"Кратко на русском"` section.

## [1.4.0] - 2026-11-28

### Added
- **Rules 19–22 (`SKILL.md`):** modal-over-real-background (`BackgroundScreen` + `bg/overlay`), `TopAppBar` title / `BottomTabBar` tab consistency, `Checkout` promo `Toast` above CTA + `Expiry`/`CVC` fields, and `setReactionsAsync` prototype wiring for multi-screen flows.
- **Recipes 10–11 (`references/recipes.md`):** self-contained `BackgroundScreen` modal overlay and `setReactionsAsync` (`actions: [...]`) snippets.
- **`SUBMISSION.md`** and rewritten **`README.md`** (EN primary + short RU block, verified `agy plugin install`).
- **6-screen blind run (`Brace v1.4.0 Blind Run`, `bFnesb69aNT1RpI2kXj55c`):** `Plans`, `Quiz Result`, `Lesson AI`, `Skeleton`, `Dashboard`, `Certificate` with `0` audit defects and screenshot verification.
- **Clean install verification:** isolated `.agents/skills/brace-ds/` workspace test (`HLo5UGGt1xr4hHHYdbg0RG`) + `agy plugin install` verification.

### Fixed
- **Templates (`X5s743ne0xaIgKKMMCRaTz` `1:37`):** rebuilt `13 / Exit Modal` (`46:466`) over cloned `BackgroundScreen` + `bg/overlay`, aligned `06 / Empty State` (`11:151`) `TopAppBar` title to `Practice`, moved `Toast` above CTA and added `Expiry`/`CVC` inputs on `11 / Checkout` (`46:396`), and added `Language` row + `Sign Out` button on `12 / Settings` (`46:428`).
- **Prototype Flows (`references/flows.md`):** wired and verified `33` reactions across all 16 templates in `X5s743ne0xaIgKKMMCRaTz` (`0` broken links).

## [1.3.0] - 2026-11-28

### Added
- `references/flows.md`: draft prototype navigation map across all 16 templates (marked planned, unverified).
- Antigravity installation section in `README.md` (`.agents/skills/brace-ds/`, `~/.gemini/config/skills/brace-ds/`, `agy plugin install`), plus reserved tokens list and note that Claude Code CLI was not tested by the author.
- New 6-screen blind run in `Brace v1.3.0 Blind Run` (`jzINbRSxiH3oHDsoNyicWd`) with zero audit defects.

### Fixed
- Wrapped `Card` + `ProgressBar` in `CourseGroup` (`space/xs`) on `02 / Course List` (`11:32`) and verified `02 / Course Catalog` (`1:332` in `zEKTDW52GxOIzrHZxxJyTO`).
- Stretched `Heatmap` (`23:462`) with `SPACE_BETWEEN` across full `WeeklyActivity` width on `07 / Profile` (`11:180`).
- Fixed nested instance labels on `10 / Delete Account Modal` (`2:629` -> `2:631`) and `EmptyState` (`2:506`, `2:537`) in `ONxeQLa5r1EXiN5gSDHU6g`; updated Rule 15 (`SKILL.md`) and `recipes.md` to use `findAll` + `await getMainComponentAsync()` instead of sync `mainComponent`.
- Made all 9 snippets in `references/recipes.md` fully self-contained and executed them in `ONxeQLa5r1EXiN5gSDHU6g`.

## [1.2.3] - 2026-11-28

### Added
- Ran full 5-screen designer walkthrough in fresh Figma file `Brace Designer Walkthrough` (`zEKTDW52GxOIzrHZxxJyTO`) using only the installed `brace-ds` plugin.
- Added Rules 17 (`ProfileHeader` & `WeeklyActivity`) and 18 (`CourseGroup` with `space/xs` for `Card` + `ProgressBar`) to `SKILL.md`.
- Added Recipe 9 (`CourseGroup`) to `references/recipes.md` and walkthrough notes to `references/test-log.md`.

## [1.2.2] - 2026-11-28

### Fixed
- Exposed nested instances (`Badge`, `PrimaryButton`, `SecondaryButton` on `ModalDialog` `45:42`; `ActionButton` on `EmptyState` `45:64`) via `isExposedInstance = true` and updated `Doc / ModalDialog` and `Doc / EmptyState`.
- Removed duplicate `"75% complete"` from `02 / Course List` (`11:32`) first card `Meta`; aligned `"This week"` and `Heatmap` inside `WeeklyActivity` on `07 / Profile` (`11:180`).
- Deleted unused `height/button-sm` (`VariableID:8:65`) and `size/button-sm` (`VariableID:8:34`); updated `tokens.md` and `keys.md`.
- Rewrote `references/recipes.md` with self-contained screen skeleton and verified `exposedInstances`, `Input` Helper/Trailing, and `Heading`/`ProgressBar` snippets in `ONxeQLa5r1EXiN5gSDHU6g`.
- Added Rule 16 (never build from raw frames or detach when component/variant is missing) and updated Rule 15 in `SKILL.md`; added `Test 27` (`58:797`), `Test 28` (`58:812`), and node ID `4:284` to `test-log.md`.

## [1.2.1] - 2026-11-28

### Fixed
- Removed 3 unreferenced properties (`Badge Label`, `Primary Label`, `Secondary Label`) from `ModalDialog` (`45:42`) so all 24 public components publish cleanly (`CURRENT`), and synced `references/keys.md`.
- Verified **69 / 69** live library imports in empty sandbox file `Brace Test Sandbox` (`ONxeQLa5r1EXiN5gSDHU6g`) with 0 errors.
- Ran 10 blind screen tests + `320 px` check in `ONxeQLa5r1EXiN5gSDHU6g` (9/10 zero-edit pass); added Rule 15 to `SKILL.md` for overriding nested `ModalDialog` instances.

## [1.2.0] - 2026-11-28

### Added
- **New components:** `Heading` (`45:41`), `ModalDialog` (`45:42`), `SkeletonBlock` (`45:63`), `EmptyState` (`45:64`), `Avatar` (`45:78`), `StatusBar` (`45:79`), `HomeIndicator` (`45:85`) + individual `Doc / ...` cards.
- **New references:** `references/screens.md` (16 template screens) and `references/recipes.md` (verified Plugin API snippets).
- **Regression tests:** `Test 21`–`Test 26` (`46:868`–`46:926`) on `Tests` page (`14:2`).
- **Foundations:** full 32-token `Colors` grid, `Typography` (8 styles), and `Spacing & Radius` visual samples on `Foundations` (`8:2`).

### Fixed
- **Critical `keys.md` fix:** corrected `BottomTabBar` `COMPONENT_SET` key from `c2dd36271cefe7dd66fb044467a42158727d905d` (which was the `Active=Courses` variant key) to `99b5ea9fb8532b27c726c10831804fc3fcdb7df3`.
- **Legacy cleanup:** prefixed `Controls/Button/Primary` (`1:33`) and `Controls/Button/Secondary` (`1:35`) in `Archive/sandbox` as `.legacy/Button/*` and renamed `Tab` (`9:146`) to `.Tab` so internal/legacy components are excluded from publishing.
- **Component refinements:** removed 9 unused `Button Size=sm` variants; added `State=Disabled`, `Helper`, `Show Helper`, `Trailing Icon`, `Show Trailing Icon` to `Input`; added `Complete` (`status/success`) to `ProgressBar` (default `accent/primary`); bound `Switch` padding to `space/xs`; switched `Practice` tab icon to `Code / Terminal`.
- **Templates:** added `StatusBar`/`HomeIndicator` to all `Templates`, updated `01 / Login` (Forgot password, Create account, Heading, Password Eye), `02 / Course List` (attached ProgressBar), `06 / Empty State` (`EmptyState`), `07 / Profile` (`Avatar` + `This week` label), and promoted `10 / Sign Up`–`15 / Lesson AI` from `Tests`.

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
