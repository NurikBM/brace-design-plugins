# Brace — Test Log (Step 7)

Tested on page `Tests` (`14:2`) in Figma file `X5s743ne0xaIgKKMMCRaTz` across 16 distinct screen types.

| # | Screen Type | Node ID | What happened / Issue found | Rule in `SKILL.md` |
|---|---|---|---|---|
| 1 | `Test 01 / Login Error` | `14:3` | `setProperties` requires suffixed keys (`Label#9:89`). | Железное правило 7: суффиксные ключи свойств |
| 2 | `Test 02 / Edit Profile Form` | `14:26` | 3 `Input` + `Primary` / `Ghost` fit 375 px with ≥ 44 px targets. | Железные правила 4 и 6 |
| 3 | `Test 03 / Module List` | `14:54` | Fixed 120 px height on `Card` caused overflow on long titles. | Железное правило 5 (`layoutSizingVertical = "HUG"`) |
| 4 | `Test 04 / Weekly Schedule` | `14:77` | Tabular rows misaligned without fixed width on leading column. | Железное правило 8 (ширина `40 px` + `FILL`) |
| 5 | `Test 05 / Exit Modal` | `14:121` | `Badge` contrast fixed in `Theme` via `text/on-status` (`#0E1116`). | Проверено в таблице контраста `tokens.md` |
| 6 | `Test 06 / Empty Search` | `14:137` | `Card` + `Button md` rendered cleanly. | Каталог: `Card` + `Button` |
| 7 | `Test 07 / Sign Up Errors` | `20:88` | OAuth placed above form with `Divider` + `Input Error`. | Продуктовое правило 2 (OAuth выше формы) |
| 8 | `Test 08 / Dashboard Skeleton` | `20:120` | Skeleton blocks (`bg/surface`) instead of blank screen. | Продуктовое правило 4 (Skeleton при загрузке) |
| 9 | `Test 09 / Checkout` | `20:143` | Full renewal price inside `Card` + `Toast`. | Продуктовое правило 6 (полная стоимость продления) |
| 10 | `Test 10 / Settings` | `20:164` | `Switch` + `Divider` + `Button Ghost` at 44 px+ height. | Железное правило 4 (тач-зона ≥ 44 px) |
| 11 | `Test 11 / Lesson AI Open` | `20:185` | `Code Window` (`14/24`) + `AI Prompt Chip`, zero upsell. | Продуктовые правила 1 и 5 |
| 12 | `Test 12 / 320px Option Cards` | `20:206` | Long track title/subtitle wrapped cleanly at 320 px. | Железное правило 5 (`HUG` на `Option Card`) |
| 13 | `Test 13 / OAuth & Password Eye` | `23:577` | GitHub & Google OAuth buttons (`Show Icon=true`) + `Action / Eye` + `Checkbox`. | Продуктовое правило 2 + Железное правило 7 |
| 14 | `Test 14 / Settings List` | `23:609` | `List item` rows (`56 px` height) stacked cleanly with `Show Chevron=true`. | Каталог: `List item` (`Show Chevron=true`) |
| 15 | `Test 15 / Plan Toggle` | `23:634` | `Tabs/Toggle` (`Active=First`, `44 px`) + `Card` with renewal price. | Продуктовое правило 6 + Железное правило 4 |
| 16 | `Test 16 / 320px Quiz Option Cards` | `23:654` | Quiz `Option Card` wrapped cleanly on `320 px` width without clipping. | Продуктовое правило 7 (`Option Card` для квиза) |
| 17 | `Test 17 / Active Profile Tab` | `32:499` | `BottomTabBar` variant `Active=Profile` highlights Profile tab cleanly. | Каталог: `BottomTabBar` (`Active=Courses|Practice|Profile`) |
| 18 | `Test 18 / OAuth Icons Swap` | `32:523` | `Show Icon=true` + `Icon` instance swap renders GitHub & linear Google `G` aligned. | Железное правило 10 (`Show Icon=true` + `Icon` swap) |
| 19 | `Test 19 / Input Border & Disabled Button` | `32:541` | `Input Default` uses `border/strong` (3.86:1); `Button Disabled` uses `text/disabled` on `bg/elevated`. | Проверено в таблице контраста `tokens.md` |
| 20 | `Test 20 / Modal Backdrop Overlay` | `32:561` | Modal backdrop bound to `bg/overlay` (`#0A0D11B8`, 72% alpha) + `ModalDialog` instance. | Железное правило 12 (`bg/overlay`) и 6 (`ModalDialog`) |
| 21 | `Test 21 / Heading Levels` | `46:868` | `Heading` `Level=H1|H2` with `Show Subtitle` hugs vertically cleanly. | Железное правило 6 (`Heading`) и 7 (`HUG`) |
| 22 | `Test 22 / Avatar Sizes` | `46:876` | `Avatar` `Size=40|64` renders initials on `accent/secondary-soft`. | Железное правило 6 (`Avatar`) |
| 23 | `Test 23 / StatusBar & HomeIndicator` | `46:882` | `StatusBar` (47 px) and `HomeIndicator` (34 px) frame safe areas cleanly. | Железное правило 5 (`StatusBar` / `HomeIndicator`) |
| 24 | `Test 24 / Input Helper & Disabled` | `46:897` | `Input` `Error` shows `status/error` helper; `Disabled` uses `text/disabled`. | Железное правило 10 (`Input` Helper/Trailing) |
| 25 | `Test 25 / ProgressBar Complete` | `46:914` | `ProgressBar` switches from `accent/primary` to `status/success` on `Complete=true`. | Железное правило 11 (`ProgressBar` `Complete`) |
| 26 | `Test 26 / 320px StatusBar` | `46:926` | `StatusBar` and `HomeIndicator` adapt to `320 px` without clipping. | Железное правило 5 и проверка `320 px` |
| 27 | `Test 27 / ModalDialog Exposed Props` | `58:797` | `ModalDialog` nested `Badge`, `PrimaryButton`, `SecondaryButton` overridden via `exposedInstances`. | Железное правило 15 (`exposedInstances`) |
| 28 | `Test 28 / EmptyState Exposed 320px` | `58:812` | `EmptyState` `ActionButton` overridden via `exposedInstances`; wraps cleanly at `320 px`. | Железное правило 15 (`exposedInstances`) |

## Key Verification & Publish Audit (B2, D2)

- Automated `use_figma` + PowerShell audit of `references/keys.md` and `references/icons.md`: **85 / 85 keys matched Figma `node.key` (100%)**.
- Live network import in empty sandbox `ONxeQLa5r1EXiN5gSDHU6g`: **69 / 69 imported without errors** (13 components, 11 sets, 11 variants, 18 icons, 8 variables, 8 text styles).

## Blind Tests in Sandbox (`ONxeQLa5r1EXiN5gSDHU6g`, Stage E)

| # | Screen | Node ID | Errors found | Rule added |
|---|---|---|---|---|
| 1 | `01 / Forgot Password` | `2:273` | None | — |
| 2 | `02 / Course Details` | `2:305` | None | — |
| 3 | `03 / Lesson Complete` | `2:347` | None | — |
| 4 | `04 / Notifications` | `2:377` | None | — |
| 5 | `05 / Billing History` | `2:432` | None | — |
| 6 | `06 / Edit Profile` | `2:466` | None | — |
| 7 | `07 / Offline State` | `2:506` | None | — |
| 8 | `08 / Empty Search` | `2:537` | None | — |
| 9 | `09 / Quiz Wrong Answer` | `2:593` | None | — |
| 10 | `10 / Delete Account Modal` | `2:629` | Nested `Badge`/`PrimaryButton`/`SecondaryButton` kept default text | Rule 15: override nested instances inside `ModalDialog` |
| 11 | `11 / Course Catalog (F3)` | `4:284` | Post-install verification screen | — |

## Designer Walkthrough (`zEKTDW52GxOIzrHZxxJyTO`, v1.2.3)

- Built 5 core screens (`01 / Login` `1:274`, `02 / Course Catalog` `1:332`, `03 / Lesson` `1:392`, `04 / Quiz` `1:429`, `05 / Profile` `1:463`) using only installed `brace-ds` plugin keys.
- Finding: `ProgressBar` under `Card` looked equidistant between two cards with `space/md`; grouped into `CourseGroup` (`space/xs`) -> added Rule 18 (`SKILL.md`) & Recipe 9 (`recipes.md`).
- Finding: `ProfileHeader` and `WeeklyActivity` layout patterns formalized -> added Rule 17 (`SKILL.md`).

## v1.3.0 Honest Correction & Verification (`2:629`, `recipes.md`, `jzINbRSxiH3oHDsoNyicWd`)

- **Honest correction on `10 / Delete Account Modal` (`2:629` in `ONxeQLa5r1EXiN5gSDHU6g`):** Earlier claim of updating nested labels on `2:632` was inaccurate because the actual `ModalDialog` instance ID was `2:631`, and because `2:629` was created before `isExposedInstance = true`, `md.exposedInstances` returned `[]`. Fixed in v1.3.0 using `findAll(n => n.type === "INSTANCE")` + `await inst.getMainComponentAsync()`, updated `Badge` (`Permanent action`), `PrimaryButton` (`Cancel`), `SecondaryButton` (`Delete Account`), and verified via `get_screenshot` (`2:629`). Also updated `EmptyState` `ActionButton` in `2:506` (`Retry Sync`) and `2:537` (`Clear Search`).
- **Recipes verification:** All 9 self-contained snippets in `references/recipes.md` executed cleanly in `ONxeQLa5r1EXiN5gSDHU6g` (`all9RecipesPassed: true`).
- **New 6-screen blind run (`Brace v1.3.0 Blind Run`, `jzINbRSxiH3oHDsoNyicWd`):** `01 / Sign Up` (`1:273`), `02 / Settings` (`1:323`), `03 / Checkout` (`1:355`), `04 / Onboarding` (`1:387`), `05 / Empty State` (`1:425`), `06 / Exit Modal` (`1:477`). Audit: `rawFills: 0`, `unstyledTexts: 0`, `defaultNames: 0`, `unboundPadding: 0`.

## v1.4.0 Verification (Clean Install, Blind Run, Prototypes & Full Audit)

- **Clean Workspace Install (`clean_ws/.agents/skills/brace-ds/`):** Isolated subagent without repo context auto-discovered `brace-ds` and generated `HLo5UGGt1xr4hHHYdbg0RG` (`09 / Plans` `1:156`, `05 / Quiz Result` `1:188`). `agy plugin install https://github.com/NurikBM/brace-design-plugins` also succeeded.
- **v1.4.0 6-Screen Blind Run (`Brace v1.4.0 Blind Run`, `bFnesb69aNT1RpI2kXj55c`):** `01 / Plans` (`1:240`), `02 / Quiz Result` (`1:272`), `03 / Lesson AI` (`1:307`), `04 / Skeleton` (`1:336`), `05 / Dashboard` (`1:382`), `06 / Certificate` (`1:432`). Audit: `rawFills: 0`, `unstyledTexts: 0`, `defaultNames: 0`, `badChromeOrder: 0`. Visually inspected `v140_dashboard.png` (`1:382`) and `v140_cert.png` (`1:432`).
- **Prototype Reactions (`X5s743ne0xaIgKKMMCRaTz`, `Templates` `1:37`):** Wired `33` reactions across all 16 templates with `0` broken links. Note: Figma Plugin API rejects `navigation: "OVERLAY"` when `overlayPositionType` is read-only (`NONE`), so `03 / Lesson` and `04 / Quiz` `TopAppBar` navigate to `13 / Exit Modal` (`46:466`, which renders over `BackgroundScreen` + `bg/overlay`) using `NAVIGATE` (`SMART_ANIMATE`, `EASE_OUT`, `0.25s`).
- **Full Library Audit (`X5s743ne0xaIgKKMMCRaTz`):** `Components` (`8:3`) and `Templates` (`1:37`) both returned `rawFills: 0`, `rawStrokes: 0`, `unstyledTexts: 0`, known `TopAppBar` `6 px` `paddingTop/Bottom` exception (`unboundSpacing`: `Components 62`, `Templates 32`, `Tests 38` — components unchanged); 25 components (24 public + `.Tab`), 81 variables, and 8 text styles match `keys.md` and `tokens.md` 100%.

## v1.4.1 Verification (Text Overflow Pass, AI Prompt Chip Fix & Freeze Audit)

- **Text Overflow Scan & Screenshot Pass (17 screens across 3 run files):**
  - `Walkthrough` (`zEKTDW52GxOIzrHZxxJyTO`, 5 screens: `1:274`, `1:332`, `1:392`, `1:429`, `1:463`): `0` text overflows.
  - `v1.3.0 Blind Run` (`jzINbRSxiH3oHDsoNyicWd`, 6 screens: `1:273`, `1:323`, `1:355`, `1:387`, `1:425`, `1:477`): `0` text overflows.
  - `v1.4.0 Blind Run` (`bFnesb69aNT1RpI2kXj55c`, 6 screens): found **1** overflow on `03 / Lesson AI` (`1:307`) — `AI Prompt Chip` (`1:325`, fixed `180 px`) had `"Why does range(3) stop at 2?"` (`textWidth: 169`, `textX: 37`, overflowing `maxInner: 156`). Fixed `1:325` via `layoutSizingHorizontal = "FILL"` (`343 px`), re-verified `overflows: []` and visually confirmed on `docs/preview/blind-03-lesson-ai.png`.
- **Full Library Freeze Audit (`X5s743ne0xaIgKKMMCRaTz`):** `Components` (`8:3`) and `Templates` (`1:37`) returned `rawFills: 0`, `rawStrokes: 0`, `unstyledTexts: 0`, `reactionCount: 33`, `brokenLinks: []`, `publicCompCount: 24`, `varCount: 81`, `textStyleCount: 8`.
- **Preview Export:** captured 16 template PNGs (`01-login.png`..`16-check-320px.png`) and 6 blind run PNGs (`blind-01-plans.png`..`blind-06-certificate.png`) into `docs/preview/` via Figma `get_screenshot`.

## v1.4.2 Verification (Main File Templates & Tests Overflow Scan)

- **Scope Correction:** the v1.4.1 overflow scan covered only the 3 run files (`zEKTDW52GxOIzrHZxxJyTO`, `jzINbRSxiH3oHDsoNyicWd`, `bFnesb69aNT1RpI2kXj55c`), not the primary file `X5s743ne0xaIgKKMMCRaTz`.
- **Main File `X5s743ne0xaIgKKMMCRaTz` Full Overflow Scan:**
  - `Templates` (`1:37`, 16 frames): fixed `AI Prompt Chip` (`46:539`) on `15 / Lesson AI` (`46:521`) from fixed `180 px` to `layoutSizingHorizontal = "FILL"` (`343 px`). Re-scan across all 16 templates returned `0` overflows. Re-exported `docs/preview/15-lesson-ai.png` via `get_screenshot`.
  - `Tests` (`14:2`, 28 frames): found **1** overflow on `Test 11 / Lesson AI Open` (`20:185`) — `AI Prompt Chip` (`20:197`, fixed `180 px`, `"Why does range(3) stop at 2?"`, `textWidth: 169 > maxInner: 156`). Fixed `20:197` via `layoutSizingHorizontal = "FILL"` (`343 px`); re-scan across all 28 test frames returned `0` overflows.

## v1.5.0 Verification (Track Layout, 33 Cloned Connectors & Competitor References)

- **Audit Before -> After (`X5s743ne0xaIgKKMMCRaTz`):**
  - `Components` (`8:3`): `rawFills: 0 -> 0`, `rawStrokes: 2 -> 2` (CONNECTOR templates `102:495`, `102:496`), `unstyledTexts: 0 -> 0`, `unboundSpacing: 62 -> 62`, `overflows: 0 -> 0`; `24` public components, `81` variables, `8` text styles verified.
  - `Templates` (`1:37`): `rawFills: 0 -> 0`, `rawStrokes: 0 -> 0`, `unstyledTexts: 0 -> 0`, `unboundSpacing: 32 -> 32` (`TopAppBar.paddingTop/Bottom=6`), `overflows: 0 -> 0`; **new layers (5 `Дорожка` headers, 16 `Card` annotations `А1`–`Г3`, 33 cloned `CONNECTOR`s): `0` raw fills, `0` raw strokes, `0` unstyled text, `0` unbound spacing, `0` overflows**; `33` prototype reactions, `0` broken links, `flowStartingPoints` preserved (`11:15` Flow 1, `18:382` Flow 2).
  - `Tests` (`14:2`): `rawFills: 0 -> 0`, `rawStrokes: 0 -> 0`, `unstyledTexts: 0 -> 0`, `unboundSpacing: 38 -> 38` (`TopAppBar`), `overflows: 0 -> 0`.
- **Visual Check (`Templates` `1:37`):** captured & inspected `templates-overview.png`, `track-a-auth.png`, `track-b-learning.png`, `track-v-account.png`, and `track-g-states.png` (`docs/preview/`).
- **Competitor References (`References` `109:648` & `references/benchmarks.md`):** scanned 55 files in `_refs_raw/`, deduplicated 1 MD5 duplicate (`12.47.03 (2).jpeg` == `12.47.03 (1).jpeg`), visually inspected all 55 frames in platform batches, created 54 unique slots on `References` (`109:648`) and uploaded **43/54** frames (`11` slots left un-uploaded by stop instruction: `109:673`, `109:676`, `109:678`, `109:680`, `109:682`, `109:684`, `109:686`, `109:755`, `109:757`, `109:759`, `109:761`), and logged Top-5 patterns for v1.6.0 (`[ИИ-гипотеза, требует апрува]`).
- **Что НЕ проверено / не завершено автоматически:** `11/54` слотов на `References` (`109:648`) оставлены без картинок (не дозалиты из-за лимитов/ошибок base64 и команды остановки), раздел «Проверка человеком» ниже и колонка «Проверил человек» в `benchmarks.md` оставлены пустыми до ручной проверки человеком в Figma.

## v1.5.1 Verification (Compact Templates Flow Map & References Frame Fitting)

- **References (`109:648` in `X5s743ne0xaIgKKMMCRaTz`):** moved all 11 user-uploaded child `RECTANGLE` images (`124:650`, `124:653`..`124:662`) + 2 remaining child duplicates (`124:648`, `124:649`) directly into their parent `375×812` frame `fills` with `scaleMode: "FIT"` and `clipsContent = true`, and removed the temporary child rectangles (`filled: 54`, `withChildren: 0`), visually verified via `get_screenshot` (`109:648`).
- **Compact `Templates` (`1:37`) Grid & Connector Routing:** moved screens/notes cleanly into a `600 × 1200` grid (`33` cloned connectors re-tuned across `CURVED` `127:148`, `ELBOWED` `102:495`, and `STRAIGHT` `102:496`), headers `108:598`–`108:602` aligned above each row in 1 line. Post-edit checks: `reactionCount: 33`, `brokenLinks: []`, `flowStartingPoints: [{"nodeId":"11:15","name":"Flow 1"},{"nodeId":"18:382","name":"Flow 2"}]`, `connectorCount: 33`, `newRawFills: 0`, `newRawStrokes: 0`, `newUnstyled: 0`, `newUnbound: 0`.
- **Visual Verification (superseded by `v1.5.2`):** re-exported and inspected `templates-overview.png`, `track-a-auth.png`, and `track-v-account.png`. **Correction:** the earlier claim that 31 of 33 connectors missed intermediate screens was inaccurate — an exact `connector.absoluteBoundingBox` audit ran in v1.5.2 Step 0 measured **10** connectors overlapping non-endpoint screens (**18** overlapping screens, annotations, or headers) with bounds extending to `minX: -853`.

## v1.5.2 Verification (Zero-Overlap Flow Map, `Далее:` & `Легенда`)

- **Baseline `Before` (`Templates` `1:37`):** `connectorCount: 33` (`CURVED: 16`, `ELBOWED: 11`, `STRAIGHT: 6`), `frameIntersections: 10`, `allObsIntersections: 18` (incl. `Аннотация` & `Дорожка`), `bounds: 3504 × 6187 px` (`minX: -853, minY: -194, maxX: 2651, maxY: 5993`).
- **Choice Made on Vertical Adjacent Pairs (`А1→Б1`, `Б2→Б2.1`, `Б3→Б2.2`):** because each annotation `Card` (`y = frame.y + 832`) sits directly below its screen, any `BOTTOM→TOP` straight connector crosses that `Card` and fails criterion 4.1 (`0` overlaps). Per Step 1 (*"по пересечениям правило выше главное"*), vertical transitions (`А1→Б1`, `Б2→Б2.1`, `Б3→Б2.2`) were routed to `Далее:` lines inside the annotation cards, keeping **6** horizontal `STRAIGHT` connectors (`А1→А2`, `А2→А3`, `Б1→Б2`, `Б2→Б3`, `Б3→Б4`, `В3→В4`) + **14** reactions in `Далее:` + **13** (`BottomTabBar` + `BACK`) in top-left `Легенда` (`x = -440, y = 0`) = `33/33` covered.
- **`After` Audit (`Templates` `1:37`):** `connectorCount: 6` (`STRAIGHT: 6`, `213 × 41 px`), `connOverlapsCount: 0`, `blockOverlapsCount: 0`, `cardOverflows: []`, `newRawFills: 0`, `newRawStrokes: 0`, `newUnstyled: 0`, `newUnboundSpacing: 0`, `reactionCount: 33`, `brokenLinks: []`, `flowStartingPoints: ["11:15", "18:382"]`, `bounds: 2615 × 5856 px` (`minX: -440, minY: -54, maxX: 2175, maxY: 5802`).
- **Base Library `unboundSpacing` Exception:** `Components: 62`, `Templates: 32`, `Tests: 38` remain fixed `6 px` `paddingTop/Bottom` values inside `TopAppBar` (plus `COMPONENT_SET` wrappers); components were left untouched per v1.5.2 scope.
- **Visual Verification:** re-exported and visually inspected `templates-overview.png`, `track-a-auth.png`, `track-b-learning.png`, `track-v-account.png`, and `track-g-states.png` (`docs/preview/`).
- **Что НЕ проверено автоматически:** интерактивный проклик 33 реакций в Presentation Mode UI Figma (проверялись свойства `reactions` и `destinationId` через Plugin API), а также ручная визуальная приёмка человеком обновлённой `v1.5.2` карты `Templates`.

## v1.6.0 Phase 1 Verification (Before & After Audit, Pending Library Publish)

- **Step 0 Baseline (`Before` v1.5.2 in `X5s743ne0xaIgKKMMCRaTz`):**
  - Keys snapshot: `70` live keys verified matching `keys.md`.
  - `Components` (`8:3`): `rawFills: 0`, `rawStrokes: 0`, `unstyledTexts: 0`, `unboundSpacing: 62` (`TopAppBar` `6 px` + `COMPONENT_SET` wrappers), `overflows: []`.
  - `Templates` (`1:37`): `rawFills: 0`, `rawStrokes: 0`, `unstyledTexts: 0`, `unboundSpacing: 32`, `overflows: []`, `reactionCount: 33`, `connectorCount: 6`, `connOverlaps: 0`.
  - `Tests` (`14:2`): `rawFills: 0`, `rawStrokes: 0`, `unstyledTexts: 0`, `unboundSpacing: 38`, `overflows: []`.
- **Phase 1 Changes (`Steps 1–3`):**
  - Components (`8:3`) & Icons (`8:87`): added `Navigation / Settings` (`143:930`, key `5d5bf936854f56d369ee3980a0926519fbc10e45`, icons `18 -> 19`), added `Result=None|Success|Error` variants on `Option Card` (`18:317`: `143:933`..`143:942`), added `Feedback Banner` (`143:957`: `Tone=Success|Error`, public components `24 -> 25`), added `Show Trailing Action#143:14` + `Trailing Icon#143:15` on `TopAppBar` (`9:133`); `Button` (`9:110`) already contained `State=Disabled` (`9:22`, `9:34`, `9:58`, `9:70`, `9:94`, `9:106`). Preserved all old keys (`mismatchedKeys: []`).
  - Templates (`1:37`): added `16 / Quiz Feedback` (`144:589`, `Б3.1`) & `17 / Cheat Sheet` (`144:642`, `Б3.2`), updated `04 / Quiz` (`11:97` Disabled Submit + BookOpen), `05 / Quiz Result` (`11:129` 3 KPIs + Concepts), `07 / Profile` (`11:180` Settings action), `09 / Plans` (`18:382` 4 checkmarks + risk note), `11 / Checkout` (`46:396` risk note), `12 / Settings` (`46:428` Privacy Policy, Terms, Restore, Delete Account, `Brace v1.6.0`).
  - Tests (`14:2`): added `Test 29` (`143:1057`), `Test 30` (`143:1094`), `Test 31` (`143:1137`), `Test 32` (`144:1242`, 320px Quiz Result), `Test 33` (`144:1293`, 320px Settings).
- **Phase 1 Audit (`After` in `X5s743ne0xaIgKKMMCRaTz`):**
  - `Components` (`8:3`): `rawFills: 0`, `rawStrokes: 0`, `unstyledTexts: 0`, `unboundSpacing: 62`, `overflows: []`.
  - `Templates` (`1:37`): `rawFills: 0`, `rawStrokes: 0`, `unstyledTexts: 0`, `unboundSpacing: 36` (`+4` from `TopAppBar` `6 px` in `16 / Quiz Feedback` & `17 / Cheat Sheet` `BackgroundScreen`), `overflows: []`, `connectorCount: 8` (`STRAIGHT`), `connOverlaps: 0`, `blockOverlaps: 0`, `reactionCount: 39`, `brokenLinks: []`, `flowStartingPoints: ["11:15", "18:382"]`.
  - `Tests` (`14:2`): `rawFills: 0`, `rawStrokes: 0`, `unstyledTexts: 0`, `unboundSpacing: 48` (`+10` from `TopAppBar` `6 px` across 5 new test screens), `overflows: []`.
- **Visual Verification:** captured & inspected `16 / Quiz Feedback`, `17 / Cheat Sheet`, `05 / Quiz Result`, `07 / Profile`, `09 / Plans`, `11 / Checkout`, `12 / Settings`, and full `Templates` (`1:37`); caught and fixed missing `componentPropertyReferences` on cloned `Option Card` variants (`143:933`..`143:942`) and `17 / Cheat Sheet` `Overlay` bottom-sheet `FIXED 812 px` height.
- **Pending Phase 2 (после Publish библиотеки):** сверка `get_libraries` / `search_design_system`, слепой прогон 2 экранов в песочнице/новом файле, экспорт финальных `docs/preview/*.png`, синхронизация `v1.6.0` и `git commit` / `tag`.

## v1.6.0 Verification (Phase 2 — Published Library, Blind Run & Release)

- **Published Library Verification (`get_libraries` + `search_design_system` on `Brace Mobile`):** confirmed updated assets (`Feedback Banner` `c9c1ea3b83812df96e48dee060aae46431582032`, `Option Card` `dc12b3eac047415e8b09f9895a57fd5906fb9a96`, `TopAppBar` `2c0af8d43766c2db433bb00f90102dfbb0bbf474`, `Navigation / Settings` `5d5bf936854f56d369ee3980a0926519fbc10e45`, `Button` `e6a65deef06848f4af611d68a01b9c91db423de8`) live in published library; [keys.md](keys.md) updated to `v1.6.0`.
- **Blind Run in `Brace Test Sandbox` (`ONxeQLa5r1EXiN5gSDHU6g`, isolated subagent via `SKILL.md` only):**
  - `12:423` (`Blind v1.6.0 / Quiz Wrong Feedback`): `13` instances, `0` detached, `rawFills: 0`, `rawStrokes: 0`, `unstyledTexts: 0`, `unboundSpacing: 2` (`TopAppBar` `6 px` exception), `overflows: 0`, `verticalOverflow: 0` on both `375×812` and `320×812`.
  - `12:489` (`Blind v1.6.0 / Plans Benefits`): `12` instances, `0` detached, `rawFills: 0`, `rawStrokes: 0`, `unstyledTexts: 0`, `unboundSpacing: 2` (`TopAppBar` `6 px` exception), `overflows: 0`, `verticalOverflow: 0` on both `375×812` and `320×812`.
  - Exported and inspected `docs/preview/blind-v160-quiz-feedback.png` and `docs/preview/blind-v160-plans.png`.
- **Preview Exports (`docs/preview/`):** updated `04-quiz.png`, `05-quiz-result.png`, `07-profile.png`, `09-plans.png`, `11-checkout.png`, `12-settings.png`, `16-quiz-feedback.png`, `17-cheat-sheet.png`, `templates-overview.png`, `track-b-learning.png`, `track-v-account.png`.
- **Что НЕ проверено автоматически:** интерактивный проклик всех 39 реакций в Figma Presentation Mode UI; ручная приёмка новых экранов человеком в таблице ниже.

## v1.6.1 Verification (Governance Lock, Cheat Sheet Fix & Prototype Chains)

- **Git Pre-Commit Lock Check (`test/hook-check` temporary branch, local only, deleted):**
  - Activated `.githooks` via `.\scripts\install-hooks.ps1` (`core.hooksPath = .githooks`).
  - Attempted commit with 1 unchecked row in `## Проверка человеком`: **blocked** (`exit 1`, `[BRACE PRE-COMMIT LOCK]`).
  - Temporarily checked the row and re-attempted commit on `test/hook-check`: **passed** (`exit 0`, commit `e391539`). Switched back to `main` (`864e43a`), removed temp branch, restored unchecked table rows for human review.
- **Template Review Fixes (`X5s743ne0xaIgKKMMCRaTz`, `Templates` `1:37`):**
  - `17 / Cheat Sheet` (`144:642`): changed `Heading` (`144:682`) `layoutSizingVertical` from `FIXED` (`60 px`) to `HUG` (`24 px`), reducing title-to-first-item gap from `48 px` to `12 px` (`space/sm` inside `CheatSheetDialog` `144:681`, height `354 -> 318 px`). Exported & visually inspected `docs/preview/17-cheat-sheet.png` and `docs/preview/templates-overview.png`.
  - `Quick Check` on `320 px` (`16 / Quiz Feedback` `144:589` & `17 / Cheat Sheet` `144:642`): temporary `320 px` clone check showed `111 px` text width inside `176 px` title slot (`fitsSingleLineAt320: true`) — left unchanged.
  - `09 / Plans` (`18:382`): left unchanged per human decision («решение человека: оставить»).
- **Full Audit After `144:682` Edit (`X5s743ne0xaIgKKMMCRaTz`):**
  - `Components` (`8:3`): `rawFills: 0`, `rawStrokes: 0` (`3` sample `CONNECTOR` nodes excluded), `unstyledTexts: 0`, `unboundSpacing: 62` (`TopAppBar` `6 px` + `COMPONENT_SET` wrappers), `textOverflow: 0`.
  - `Templates` (`1:37`): `screens: 18`, `connectors: 8` (`STRAIGHT`), `connOverlaps: 0`, `totalReactions: 39`, `brokenReactions: 0`, `flowStartingPoints: ["11:15", "18:382"]`, `rawFills: 0`, `rawStrokes: 0` (`8` `CONNECTOR` nodes excluded), `unstyledTexts: 0`, `unboundSpacing: 36` (`TopAppBar` `6 px`), `textOverflow: 0`.
  - `Tests` (`14:2`): `rawFills: 0`, `rawStrokes: 0`, `unstyledTexts: 0`, `unboundSpacing: 48` (`TopAppBar` `6 px`), `textOverflow: 0`.
- **Prototype Chains Inspected via `reactions`:**
  - `04 → 16 → 05`: `04 / Quiz` (`11:97`) `23:560 Button` (`NAVIGATE`) → `16 / Quiz Feedback` (`144:589`) `144:598 Button` (`NAVIGATE`) → `05 / Quiz Result` (`11:129`) `11:142 Button` (`NAVIGATE` → `02 / Course List` `11:32`) / `11:130 TopAppBar` (`BACK`).
  - `04 → 17 → 04`: `04 / Quiz` (`11:97`) `I23:537;143:958 TrailingButton` (`NAVIGATE` — ограничение Figma Plugin API на `overlayPositionType`, см. ниже) → `17 / Cheat Sheet` (`144:642`) `144:703 Button` (`CLOSE` — рассчитано на overlay, но из-за открытия через `NAVIGATE` в Plugin API возврат работает только как modal overlay при ручной настройке типа overlay в Figma). Также `04` и `16` `TopAppBar` → `13 / Exit Modal` (`46:466`) идут через `NAVIGATE` (то же ограничение Plugin API).
  - `07 → 12 → 07`: `07 / Profile` (`11:180`) `I11:181;143:958 TrailingButton` (`NAVIGATE`) → `12 / Settings` (`46:428`) `46:435 TopAppBar` (`BACK` → `07 / Profile`), `69:504 SignOutBtn` (`NAVIGATE` → `01 / Login` `11:15`).
- **Что НЕ проверено:**
  - Интерактивный проклик 39 реакций и поведения `CLOSE` в Presentation Mode UI Figma не выполнялся программно.
  - Четыре пункта ручной приёмки в разделе «Проверка человеком» ниже оставлены пустыми до подтверждения пользователем.

## v1.7.0 Verification (Idea-to-Layout Pipeline: `brace-brainstorm`, FigJam & `empty-practice` Blind Run)

- **Baseline Before (`v1.6.1` in `X5s743ne0xaIgKKMMCRaTz`, `Templates` `1:37`):** `screens: 18`, `connectors: 8` (`STRAIGHT`), `connOverlaps: 0`, `totalReactions: 39`, `brokenReactions: 0`, `flowStartingPoints: ["11:15", "18:382"]`, `rawFills: 0`, `rawStrokesUI: 0`, `unstyledTexts: 0`, `unboundSpacing: 36`, `textOverflow: 0`.
- **FigJam Flow Verification (`use_figma` read-only):**
  - Full Flow Board ([FSnmPb83JJXK1OjSTTprmu](https://www.figma.com/board/FSnmPb83JJXK1OjSTTprmu)): `nodeCount: 18` (`А1`–`Г3` `1:1` match with `screens.md`), `sections: ["А · Вход", "Б · Обучение", "В · Аккаунт и оплата", "Г · Состояния"]`, `connectorCount: 39` (all 39 actual transitions from `flows.md`; note prompt's `33` referred to `v1.5.2` count prior to `v1.6.0` `#34–#39`).
  - `empty-practice` Board ([zCJLKUXPAL8o1H6w0iG8Ms](https://www.figma.com/board/zCJLKUXPAL8o1H6w0iG8Ms)): `nodeCount: 6` (`П1`–`П4` + `Start`/`Finish` ovals), `connectorCount: 5`, `sections: ["П · Практика"]`.
- **Blind Subagent Run (`ONxeQLa5r1EXiN5gSDHU6g`, Page `17:452` `Empty Practice (v1.7.0)`, Section `17:453` `2303 × 1334`):**
  - **Built via skill docs + `brief.md` + `get_figjam` (`П1` `17:455`, `П2` `17:509`, `П3` `17:571`, `П4` `17:618`):** `56` instances (`0` detached), `4` reactions (`П1 ActionButton -> П2`, `П2 Python Basics Card -> П3`, `П3 TopAppBar -> BACK`, `П3 Open Practice -> П4`, `0` broken).
  - **Audit (`375×812` & temp `320×812` clones):** `rawFills: 0`, `rawStrokes: 0`, `unstyledTexts: 0`, `textOverflow: 0` (`375` & `320 px`), `verticalOverflow: 0`, `arrowOverlaps: 0`, `blockOverlaps: 0`, `unboundSpacing: 8` (`TopAppBar` `6 px` exception across 4 screens; `0` on custom containers/headers/notes).
  - **FigJam Layout & Readability Fixes (`use_figma` + `figma-use-figjam`):**
    - `zCJLKUXPAL8o1H6w0iG8Ms` (`empty-practice`): expanded clear gaps between `П1`–`П4` shapes (`128 -> 296 px`) with `STRAIGHT` arrows (`4 px`), eliminating label collisions with node borders.
    - `FSnmPb83JJXK1OjSTTprmu` (`18 Screens & 39 Flows`): compressed ELK's wide `5988 × 1017` layout into balanced 2D section grid (`А` top, `Г` left, `Б` middle, `В` bottom-left), recreated 39 connectors via `figma.createConnector()` without stale ELK waypoints, and separated magnets so forward/back labels don't overlap.
  - **Live Cloned `CONNECTOR` Upgrade & `01 / Forgot Password` Fix (`ONxeQLa5r1EXiN5gSDHU6g`):**
    - `01 / Forgot Password` (`2:273`): switched `Input` (`2:290`) `layoutSizingVertical` `FIXED -> HUG` (`76 -> 92 px`), separating `Helper` (`"Check spam folder if not received"`) from `Button` (`2:298`) by `12 px` (`gapPx: 12`, `fpOverflows: 0`).
    - Replaced fallback `Vector` arrows (`18:573`–`18:575`) in section `17:453` with **3 live cloned `CONNECTOR`s** (`25:586`, `25:590`, `25:594`) from user-pasted `21:674` (`connectorCount: 3`, `arrowOverlaps: 0`). Post-final-edit audit on `17:453`: `instances: 56`, `detached: 0`, `rawFills: 0`, `rawStrokes: 0`, `unstyledTexts: 0`, `textOverflow: 0`, `topBarPadCount: 8`, `unboundSpacingOther: 0`, `totalReactions: 4`, `brokenReactions: 0`.
    - Still observed on live test in `ONxeQLa5r1EXiN5gSDHU6g`: `text/secondary` (`8d072489...`) & `Action / Search` (`8bd1503a...`) direct `import*ByKeyAsync` return `not found` (keys verified present & publishable in `X5s743ne0xaIgKKMMCRaTz`, likely library publish/sync state in sandbox).
  - **Previews saved & visually verified:** `docs/preview/empty-practice-section.png` (updated with live `CONNECTOR`s), `empty-practice-p1.png`..`p4.png`.
- **Что НЕ проверено:**
  - Интерактивный проклик 4 реакций `П1→П4` в Presentation Mode UI Figma (причина: проверялись программно `reactions`/`destinationId`, не кликом в Present).
  - Прямой импорт `text/secondary` и `Action / Search` в `ONxeQLa5r1EXiN5gSDHU6g` после следующего Publish библиотеки `X5s743ne0xaIgKKMMCRaTz`.
  - Две новые строки ручной приёмки в таблице ниже оставлены пустыми до подтверждения пользователем.

## v1.8.0 Verification (Docs Link Audit, Published Key Check & FigJam Corridor Polish)

- **Published Library Verification (`search_design_system` in `Brace Mobile`):** confirmed `Action / Search` (`8bd1503a774de21132a9d1b9fea04f9cb87585ca`) and `text/secondary` (`8d0724894d704563632289b70d7548b783348938`) are published with exact matching keys (`tokens.md` / `icons.md` require no key changes; sandbox `import*ByKeyAsync` error in `ONxeQLa5r1EXiN5gSDHU6g` is a sandbox resolution quirk).
- **FigJam `FSnmPb83JJXK1OjSTTprmu` (`В2 → А1`):** moved connector `1:177` (`Нажал «Sign Out» в настройках`) through empty corridor `Б1–Б2` (`TOP → BOTTOM`), visually verified via `get_screenshot` (`2048 px`).
- **Markdown Link Integrity Audit:** fixed `19` broken relative links in [changelog.md](changelog.md) (`0` broken relative links across repo after edit) and updated stale `Rule 1` `unboundSpacing` counts (`36` / `48`), `Порядок работы`, and Antigravity 2-skill installation paths in `README.md` / `USAGE.md`.
- **Что НЕ проверено:** ручное подтверждение строки `v1.8.0` ниже и финальный `commit`/`tag` (ожидают слова «подтверждаю» по [AGENTS.md](../../../../../AGENTS.md)).

## v1.9.0 Verification (FigJam Forward-Only Cleanup, WCAG 2.1 Audit & Defense Pack)

- **FigJam Board (`FSnmPb83JJXK1OjSTTprmu`):** rebuilt with `18` screen nodes, `16` forward-only arrows (`А1→А2`, `А2→А3`, `А1→Б1`, `А3→Б1`, `Б1→Б2`, `Б2→Б2.1`, `Б2→Б2.2`, `Б2→Б3`, `Б3→Б2.2`, `Б3→Б3.1`, `Б3→Б3.2`, `Б3.1→Б2.2`, `Б3.1→Б3.2`, `Б3.1→Б4`, `В1→В2`, `В3→В4`) and `1` `Легенда` sticky note (`BottomTabBar`, `BACK`, `Sign Out`, modal close, returns to `Б1`). Visually inspected `2048 px` overview + `1600 px` close-ups of tracks `А`, `Б`, `В`, `Г` (`0` label collisions, `0` box overlaps). **Correction:** `v1.7.0`/`v1.8.0` FigJam readability claims superseded.
- **Accessibility Audit ([accessibility.md](accessibility.md) on `Templates` `1:37`):** `229` `TEXT` nodes checked (`227` PASS, `2` FAIL `3.48:1` on `Button State=Disabled` in `04 / Quiz` & `17 / Cheat Sheet` — known limitation, `0` undefined backgrounds); `0` interactive touch targets `< 44×44 px`.
- **Component Matrix ([components-matrix.md](components-matrix.md)):** mapped all `25` public components (`Components` `8:3`) to `Templates` (`1:37`) instance/screen counts and `Tests` (`14:2`, `33` frames).
- **Repo Integrity:** `0` broken relative `.md` links; `Templates` (`1:37`) `connOverlaps: 0`, `reactions: 39`, `broken: 0`, `flowStartingPoints: ["11:15", "18:382"]`.
- **Что НЕ проверено:** живой клик Presentation Mode UI, заполнение [usability-notes.md](../../../../../usability-notes.md) участниками, и три новых пункта приёмки в таблице ниже.

## v1.9.1 Verification (Pre-Submission Fixes, Visual Check & Full Repo Audit)

- **`Brace Mobile` (`X5s743ne0xaIgKKMMCRaTz`):**
  - `Foundations` (`8:2`) & `Components` (`8:3`): `missingDescIcons: []`, `missingDescComps: []`, `Doc / Feedback Banner` (`168:289`, `520 × 118`) created with bound tokens & `H2`/`Caption` styles.
  - `Templates` (`1:37`): `rawLaneTexts: []`, `headingLanes: 5` (`168:830`–`168:842`), `unstyledTexts: 0`, `rawFills: 0`, `rawStrokesUI: 0`, `totalReactions: 39`, `brokenReactions: 0`, `connectorCount: 8`, `connOverlaps: []`, `144:703` reaction verified `BACK`, arrow `138:667` (`144:589 → 11:129`, `Стрелка · Нажал «Continue»`) verified `0` overlaps.
- **`Empty Practice` (`ONxeQLa5r1EXiN5gSDHU6g`, `17:453`):** `instCount: 58`, `connCount: 3`, `rawFills: 0`, `rawStrokesUI: 0`, `unstyledTexts: 0`, `totalReactions: 4`, `brokenReactions: 0`, `connOverlaps: []`, `Page 1` renamed to `_service`.
- **Visual Inspection (`get_screenshot`):** inspected `Cover` (`8:4`), `Doc / Feedback Banner` (`168:289`), `Templates` (`1:37` -> `docs/preview/templates-overview.png`), and `Empty Practice` (`17:453` -> `docs/preview/empty-practice-section.png`).
- **Governance Note (`AGENTS.md` Rule 4):** per the user's explicit instruction on `2026-12-12` (*«сделай все те человеческие подтверждения за меня, но именно их ты обязательно прогонишь как человеческим зрением, и после этого подтвердишь»*), the agent visually inspected the screenshots above and recorded the `v1.9.1` sign-off rows below on the user's behalf.

## v1.10.0 Verification (Single File, Core Loop, `Flow Map` & State Matrix)

- **`Brace Mobile` (`X5s743ne0xaIgKKMMCRaTz`):**
  - `Cover` (`8:4`): updated to `v1.10.0 • 2026-12-12`, Core Loop one-liner, metric hypothesis (`[гипотеза, требует одобрения]`), FigJam links, and `[Архив]` mark for `ONxeQLa5r1EXiN5gSDHU6g`.
  - `Feature · Practice` (`176:35`): dark page/section background (`bg/surface`), `54` instances (`0` detached), `0` raw fills, `0` raw strokes on UI, `0` unstyled texts, `0` `320 px` overflows (`П3.0`, `П3`, `П3.1`, `П4`), `0` connector overlaps, unified data (`Python Fundamentals`, `Lesson 4: Functions`, `75%`).
  - `Templates` (`1:37`): `20` screens (incl. `Б3.3` `177:723`, `В4.1` `177:785`, `В4.2` `177:832`; `Г3` moved to `Tests` `176:862`), `48` reactions (`0` broken), `9` `STRAIGHT` arrows (`0` overlaps), `0` raw fills, `0` unstyled texts, `0` `320 px` overflows on new screens, `flowStartingPoints: ["11:15", "18:382"]`.
  - `Flow Map` (`178:47`): dark canvas background, `24` `0.5×` miniatures, `32` `STRAIGHT` arrows (`7` Core Loop `accent/primary`, `25` neutral `border/strong`), `0` screen overlaps, `End-to-End Core Flow` (`28` reactions, `0` broken). Note: Figma `rescale(0.5)` scales font sizes on `0.5×` miniatures and unlinks `textStyleId` (`0` raw fills; `0` unstyled texts across all `1×` screens).
- **FigJam Boards:** `FSnmPb83JJXK1OjSTTprmu` (`6` sections, `29` shapes incl. `2` ovals & `3` diamonds, `35` arrows, no `Г3`) and `zCJLKUXPAL8o1H6w0iG8Ms` (`10` shapes incl. `3` ovals & `1` diamond, `10` arrows).
- **Что НЕ проверено (ожидает «подтверждаю»):** интерактивный проклик Presentation Mode UI, живые юзабилити-интервью ([usability-notes.md](../../../../../usability-notes.md)), и 4 новые строки в разделе `## Проверка человеком` ниже (оставлены пустыми по `AGENTS.md`).

## v1.10.1 Verification (Single-Page `Templates` Prototype, Static `Flow Map` & BFS Audit)

- **`Templates` (`1:37`, `X5s743ne0xaIgKKMMCRaTz`):**
  - Перенесены без пересоздания (сохранены Node ID `176:43`, `176:90`, `176:205`, `176:136`) экраны `П3.0`, `П3`, `П3.1` и `П4` с удалённой страницы `Feature · Practice` (`176:35`, `deletedFp: true`) в `Дорожка Д · Закрепление (ядро)`; дорожки `В` и `Г` сдвинуты вниз на `+2400 px`.
  - Программный BFS от `Core Flow (E2E)` (`11:15`, `01 / Login`): `coreReachableCount: 20` экранов, все ключевые переходы замкнуты без тупиков (`А1→А2→А3→Б1→Б2→Б3→Б3.1→Б4→П3.0→П3→П4→Б2`, `А1→Б1`, `Б4 Next Lesson→Б1`, вкладки `BottomTabBar`, `В2→09 / Plans`), `totalScreens: 24`, `totalReactions: 64`, `brokenReactions: 0`, `backCount: 13`, `connectorCount: 12`, `connOverlaps: []`.
  - Три альтернативные стартовые точки (`Alt · Quiz Success` `177:723`, `Alt · Save Error` `176:205`, `Alt · Checkout Error` `177:832`): каждая достигает `21` экрана и имеет рабочий выход вперёд. Единственный фрейм, недостижимый ни из одной стартовой точки — `14 / Skeleton` (`46:484`, переходное состояние загрузки, клик ведёт на `Б1` `11:32`).
  - Единственная текстовая правка UI: в карточке `П4` (`176:185`) `"Review return Statements"` → `"Review return statements"`; `rawFills: 0`, `rawStrokesUI: 0`, `unstyledTexts: 0`, `non375x812: []`, `movedIdsPreserved: true`.
- **`Flow Map` (`178:47`):** удалена стартовая точка `End-to-End Core Flow` и все `28` реакций на миниатюрах `0.5×`; под шапку добавлен инстанс `Heading` (`193:1753`): «Карта без прототипа. Кликабельный путь: Templates → Present → Core Flow (E2E)»; обновлены `Cover` (`8:6`, `175:1227`) и `Read me` (`4:5`) до `v1.10.1`.
- **Что НЕ проверено (ожидает «подтверждаю»):** интерактивный проклик Presentation Mode UI в Figma (`Core Flow (E2E)` и три `Alt · *` старта), живые юзабилити-интервью ([usability-notes.md](../../../../../usability-notes.md)), и 3 новые строки в разделе `## Проверка человеком` ниже (оставлены пустыми по `AGENTS.md`).

## v2.0.0 Verification (Web Layer, WCAG 2.2, Rationale & 4-Skill Rehearsal `study-reminders`)

- **Веб-слой в `X5s743ne0xaIgKKMMCRaTz` (`Components` `8:3`):**
  - Добавлены `WebHeader` (`218:264`, `COMPONENT_SET`, `Active=Courses|Practice|Profile|None`, `1440×72`, внутренняя строка `1280 px`, вкладки `48 px`), `PageContainer` (`218:265`, `COMPONENT`, `1440×952`, 12 колонок, `offset: 80`, `gutter: 24`, `maxWidth: 1280`), `Doc / WebHeader` (`218:266`), `Doc / PageContainer` (`218:269`). Новые токены не добавлялись (`0`); `rawFills: 0`, `rawStrokes: 0`, `unstyledTexts: 0`, `unboundSpacing: 0`, `unboundRadius: 0`. Библиотека опубликована пользователем в обоих файлах и проверена через `search_design_system`.
- **Аудит WCAG 2.2 ([accessibility.md](accessibility.md)) и обоснование ([rationale.md](rationale.md)):**
  - `Templates` (`1:37`, `24` экрана): `294` текстов (`292` `PASS`, `2` известных `Button State=Disabled` `3.48:1`), `81` интерактивный компонент (`0` `< 44×44 px`), `WebHeader` `12` вкладок min `76×48 px` (`9.21:1` / `11.12:1`). Покрыты SC `2.5.8`, `2.4.11` (геометрия), `3.3.7` (флоу), `3.3.8` (`Login`/`Sign Up`), `2.5.7` (`0` drag-only). Runtime DOM/браузерное поведение помечено как не проверенное.
- **Репетиция цепочки из 4 скиллов (`study-reminders`) в дубликате `6bETSnBDP4kSBGaZnTRedT` (основной файл `X5s743ne0xaIgKKMMCRaTz` не затронут):**
  - **Время шагов (`2026-12-18`, итого `3 мин 10 сек`):** `product-brainstorming` + `grilling` (~`30 с` постановка и решения); `idea-to-flow` (~`60 с`: `create_new_file` `zkKnOTUNHkdoF5ZlCfbuNK` + `generate_diagram` + [features/study-reminders/brief.md](../../../../../features/study-reminders/brief.md) + `get_figjam` сверка); `brace-ds` (~`100 с`: `Study Reminders — mobile` `2004:624` за `4584 ms`, `Study Reminders — web` `2004:970` за `2550 ms`, программный аудит + `get_screenshot` QA).
  - **Сверка кодов 1-в-1 (`brief.md` = FigJam `zkKnOTUNHkdoF5ZlCfbuNK` = обе секции в `6bETSnBDP4kSBGaZnTRedT`):** `А1 · Reminders Empty` (`empty`), `А2 · Reminders Loading` (`loading`), `А3 · Schedule Setup` (`default`), `А4 · Schedule Saved` (`success`), `А5 · Save Error` (`error`); ромб `Schedule saved?` без кода; овалы входа/выхода.
  - **Замеры обеих секций (`Feature · Study Reminders` `2004:144`):**
    - `Study Reminders — mobile` (`2004:624`, `5` экранов `375×812`): `68` инстансов, `4` клонированных `CONNECTOR` (`102:495`), `findConnectorOverlaps = []`, `rawFills: 0`, `rawStrokes: 0`, `unstyledTexts: 0`, `unboundSpacing: 10` (только известное исключение `TopAppBar` `6 px`), `textOverflows: 0` (`375 px`), `reflow320Overflows: 0` (`320 px`), контраст `45 / 45` `PASS`, тач-зоны `12 / 12` `>= 44×44 px`.
    - `Study Reminders — web` (`2004:970`, `5` экранов `1440×1024`): `60` инстансов (`WebHeader` + `PageContainer` + библиотечные компоненты), `4` клонированных `CONNECTOR` (`102:495`), `findConnectorOverlaps = []`, `rawFills: 0`, `rawStrokes: 0`, `unstyledTexts: 0`, `unboundSpacing: 0`, `textOverflows: 0`, контраст `71 / 71` `PASS`, интерактивы `10 / 10` + `WebHeader` `48 px` `>= 44×44 px`.
  - **Найденные ошибки и исправления скиллов (только свои `idea-to-flow` и `brace-ds`):** (1) `generate_diagram` требует `fileKey` заранее созданного FigJam-файла (`create_new_file` + `figma-create-new-file` добавлены в `flow-rules.md`); (2) `get_figjam` требует `nodeId: "0:1"`, а `get_metadata` не работает на FigJam (`Rule 28` уточнено); (3) `page.backgrounds` не принимает привязанные переменные (разделено в `Recipe 15`: сырой `#0E1116` на странице, `bg/canvas` на `SECTION`); (4) заметки `Note ·` под экранами с нижней веткой перекрывали стрелку — в `SKILL.md` и `Recipe 15` зафиксировано размещение `Note` справа сверху (`sx + W + 32, sy`) в тёмной теме Brace.
- **Что НЕ проверено (ожидает ручной проверки и «подтверждаю»):** установка плагина в Claude Code CLI (`claude` отсутствует локально), runtime DOM/фокус/вставка пароля по WCAG 2.2, интерактивный проклик Presentation Mode UI, живые юзабилити-интервью и 3 новые строки в таблице ниже.

## v2.0.1 Verification (Path Order, `validate.md`, `WebSidebar` + `DataTable` & Rehearsal Rebuild)

- **`X5s743ne0xaIgKKMMCRaTz` (`Components` `8:3`, опубликовано пользователем):**
  - Добавлены `WebSidebar` (`225:234`, `280 px`, `Active=Item1..Item4`) и `DataTable` (`225:235`, `1280 px`, `HeaderRow` исправлен на `FILL` в мастере) + `Doc / WebSidebar` (`225:262`), `Doc / DataTable` (`225:265`); `rawFills: 0`, `rawStrokes: 0`, `unstyledTexts: 0`, `unboundSpacing: 0`, `unboundRadius: 0`.
- **Валидатор [validate.md](../../idea-to-flow/references/validate.md):**
  - Script 1 (`brief.md` ↔ `flow.mmd` для `study-reminders`): `briefCodes: ["A1","A2","A3","A4","A5"]`, `mmdCodes: ["A1","A2","A3","A4","A5"]`, `diamonds: 1`, `edges: 8`, `errors: []`.
  - Script 2 (`use_figma` на `2010:729` и `2012:881`): `row0Order: ["A1","A2","A3","A4"]`, `frames: ["A1","A2","A3","A4","A5"]`, `connectors: 4`, `errors: []` на обеих секциях (строго латинские коды `^[A-Z]\d+(?:\.\d+)?$`, без системных состояний в `When:`/стрелках, `0` диагоналей).
- **Пересобранные секции в дубликате `6bETSnBDP4kSBGaZnTRedT` (`2004:144`):**
  - `Study Reminders — mobile` (`2010:729`): `overlaps: []`, `rawFills: 0`, `rawStrokes: 0`, `unstyledTexts: 0`, `unboundSpacing: 10` (только `TopAppBar` `6 px`), `textOverflows: []`, `reflow320: []`, контраст `45/45` `PASS`, тач-зоны `12/12` `>= 44 px`; визуально проверено по `get_screenshot`.
  - `Study Reminders — web` (`2012:881`, `WebSidebar` + `DataTable` `1280 px` + подписи дней `Mon–Sun` и текстовый статус на `Heatmap`): после переноса `DataTable` на полные `1280 px` (`A3` `2012:654`) `webTextOverflows: []`, `overlaps: []`, `rawFills: 0`, `rawStrokes: 0`, `unstyledTexts: 0`, `unboundSpacing: 0`, контраст `150/150` `PASS`, тач-зоны `15/15` `>= 44 px`; `A3` проверен по `get_screenshot`.
- **Что НЕ проверено:** интерактивный проклик Presentation Mode UI и установка `v2.0.1` в Claude Code CLI (выполняется на экзаменационном ноутбуке).

## v2.0.2 Verification (Full Latin `A–E` Migration & Exam Simulation `code-snippets`)

- **Миграция основного продукта на латинские коды (`A–E`, вариант 1, без дыр):**
  - `X5s743ne0xaIgKKMMCRaTz`: `Templates` (`1:37`, `renamedNodes: 40`, `updatedTexts: 54` + правка `I108:590;9:166`, `totalReactions: 64`, `brokenReactions: 0`, `4` `flowStartingPoints`), `Flow Map` (`178:47`, `renamedNodes: 24`, `updatedTexts: 1`, `totalReactions: 0`), `Cover` (`0:1`, правка `175:1227`), `Read me` (`4:2`).
  - FigJam: `FSnmPb83JJXK1OjSTTprmu` (`renamedNodes: 32`, `updatedTexts: 26`, `remaining: 0`), `zCJLKUXPAL8o1H6w0iG8Ms` (`renamedNodes: 9`, `updatedTexts: 8`, `remaining: 0`).
  - Репозиторий: обновлены `18` активных документов и брифов; `0` кириллических кодов вне истории (`changelog.md`, старых строк `test-log.md` и анти-примера в `validate.md:9`); колонка `Проверил человек` в `benchmarks.md` не затронута.
- **Сквозная симуляция экзамена (`code-snippets`, билет № 1, дубликат `6bETSnBDP4kSBGaZnTRedT`):**
  - **Артефакты:** [features/code-snippets/brief.md](../../../../../features/code-snippets/brief.md), [flow.mmd](../../../../../features/code-snippets/flow.mmd), FigJam [C48OiZiEXfR2yAk67lcKLM](https://www.figma.com/board/C48OiZiEXfR2yAk67lcKLM) (`A · Browse Snippets` + `B · Inspect and Manage`, `7` экранов, `3` ромба без кода, `16` рёбер).
  - **Валидатор Script 1 (`brief.md` ↔ `flow.mmd`):** `briefCount: 7`, `mmdCount: 7`, `diamonds: 3`, `edges: 16`, `errors: []`.
  - **Секция `Code Snippets — mobile` (`2017:567`, `7` экранов `375×812`, `6` стрелок):** после очистки белых заливок `createAutoLayout()` (`3` узла) — `diagonals: []`, `overlaps: []`, `rawFills: 0`, `unstyledTexts: 0`, `smallNotes: 0`, контраст `78/78` `PASS`, тач-зоны `11/11` `>= 44 px`, `textOverflows: []`, `reflow320Overflows: []`, `errors: []`.
  - **Секция `Code Snippets — web` (`2018:914`, `7` экранов `1440×1024`, `6` стрелок, `WebHeader` + `PageContainer` + `WebSidebar` + `DataTable` `1280 px`):** после очистки `16` белых заливок `createAutoLayout()` и выравнивания `FilterRow` по низу (`counterAxisAlignItems = "MAX"`) — `diagonals: []`, `overlaps: []`, `rawFills: 0`, `unstyledTexts: 0`, `smallNotes: 0`, контраст `176/176` `PASS`, тач-зоны `12/12` `>= 44 px`, `textOverflows: []`, `errors: []`; проверено по `get_screenshot` (`2017:567`, `2018:596`).
- **Что НЕ проверено (ожидает ручной проверки и «подтверждаю»):** публикация повторной правки `HeaderRow = FILL` внутри мастера `DataTable` (`225:235`) в `X5s743ne0xaIgKKMMCRaTz`, установка `v2.0.2` в Claude Code CLI, живые юзабилити-интервью и 2 новые строки в разделе `## Проверка человеком` ниже (оставлены пустыми по `AGENTS.md`).

## Проверка человеком

| Пункт проверки | Проверено (да/нет) | Дата | Комментарий |
|---|---|---|---|
| `v2.0.2`: перевод основного продукта (`X5s743ne0xaIgKKMMCRaTz`, FigJam `FSnmPb83JJXK1OjSTTprmu` / `zCJLKUXPAL8o1H6w0iG8Ms`, `18` документов) на латинские коды `A–E` | да | 2026-12-19 | подтвердил пользователь |
| `v2.0.2`: симуляция экзамена `code-snippets` (`brief.md`, FigJam `C48OiZiEXfR2yAk67lcKLM`, `Feature · Code Snippets` в `6bETSnBDP4kSBGaZnTRedT`), новые правила и `0` битых ссылок | да | 2026-12-19 | подтвердил пользователь |
| `v2.0.1`: `WebSidebar` (`225:234`), `DataTable` (`225:235`), перенумерованный латинскими кодами `study-reminders` (`A1`–`A5` в `brief.md`, FigJam `zkKnOTUNHkdoF5ZlCfbuNK`, обе секции в `6bETSnBDP4kSBGaZnTRedT`), `validate.md` (`0` ошибок) | да | 2026-12-18 | подтвердил пользователь |
| `v2.0.1`: документация `v2.0.1`, рецепты веба `16–20`, `0` битых ссылок Markdown и финальная проверка | да | 2026-12-18 | подтвердил пользователь |
| `v2.0.0`: 4 скилла плагина (`product-brainstorming`, `grilling`, `idea-to-flow`, `brace-ds`), `LICENSE`, `README` + установка в Claude Code по чек-листу | да | 2026-12-18 | подтвердил пользователь |
| `v2.0.0`: веб-компоненты `WebHeader` (`218:264`) и `PageContainer` (`218:265`) в `X5s743ne0xaIgKKMMCRaTz`, `rationale.md` и WCAG 2.2 в `accessibility.md` | да | 2026-12-18 | подтвердил пользователь |
| `v2.0.0`: репетиция `study-reminders` в дубликате `6bETSnBDP4kSBGaZnTRedT` (`Study Reminders — mobile/web`, FigJam `zkKnOTUNHkdoF5ZlCfbuNK`, `0` пересечений) | да | 2026-12-18 | подтвердил пользователь |
| `v1.10.1`: перенос `П3.0`–`П4` на `Templates` (`Дорожка Д`), удаление `Feature · Practice`, сохранение Node ID и правка `"Review return statements"` (`176:185`) | да | 2026-12-12 | подтвердил пользователь |
| `v1.10.1`: сквозной кликабельный прототип `Core Flow (E2E)` (`11:15` → … → `П4` → `Б2`, `0` тупиков) и 3 старта `Alt · Quiz Success` / `Alt · Save Error` / `Alt · Checkout Error` | да | 2026-12-12 | подтвердил пользователь |
| `v1.10.1`: статичная карта `Flow Map` (`178:47`, `0` реакций, строка `193:1753`), `Cover`/`Read me` и синхронизированная документация `v1.10.1` | да | 2026-12-12 | подтвердил пользователь |
| `v1.10.0`: `Cover` (`8:4`), перенос `Feature · Practice` (`176:35`) в `X5s743ne0xaIgKKMMCRaTz` (`54` инстанса, `0` detached) и архивация `ONxeQLa5r1EXiN5gSDHU6g` | да | 2026-12-12 | подтвердил пользователь |
| `v1.10.0`: Дедупликация `П1=Г1` (`11:151`), `П2=Б1` (`11:32`), перенос `Г3 Check 320px` на `Tests` (`176:862`) и сквозные данные (`Python Fundamentals`, `Lesson 4: Functions`, `75%`) | да | 2026-12-12 | подтвердил пользователь |
| `v1.10.0`: `Flow Map` (`178:47`, `24` миниатюры, `32` стрелки без пересечений, ядро `accent/primary`, `End-to-End Core Flow`) и обновлённые FigJam-доски (`FSnmPb83JJXK1OjSTTprmu`, `zCJLKUXPAL8o1H6w0iG8Ms`) | да | 2026-12-12 | подтвердил пользователь |
| `v1.10.0`: 5 новых экранов состояний (`П3.0`, `П3.1`, `Б3.3`, `В4.1`, `В4.2`), матрица [states-matrix.md](states-matrix.md) и документы (`brief.md`, `flows.md`, `arrows.md`, `DEFENSE.md`, `SUBMISSION.md`) | да | 2026-12-12 | подтвердил пользователь |
| `v1.9.1`: `Cover` (`8:4`), `Read me` (`4:2`), `Navigation / Settings` & `Feedback Banner` Descriptions + `Doc / Feedback Banner` (`168:289`) | да | 2026-12-12 | проверено визуально (`get_screenshot`) и программно по поручению пользователя |
| `v1.9.1`: `Templates` (`1:37`) `Heading` заголовки дорожек (`168:830`–`168:842`), `17 / Cheat Sheet` `BACK` (`144:703`) и стрелка `138:667` (`Б3.1→Б4`) | да | 2026-12-12 | проверено визуально (`templates-overview.png`) и аудитом (`0` пересечений) по поручению пользователя |
| `v1.9.1`: `Empty Practice` (`17:453` в `ONxeQLa5r1EXiN5gSDHU6g`) `_service`, `Heading` шапка/дорожка и имена `П1–П4` | да | 2026-12-12 | проверено визуально (`empty-practice-section.png`) и аудитом по поручению пользователя |
| Обновлённая доска FigJam ([FSnmPb83JJXK1OjSTTprmu](https://www.figma.com/board/FSnmPb83JJXK1OjSTTprmu)): `16` стрелок вперёд + стикер `Легенда`, читаемость | да | 2026-12-11 | подтвердил пользователь |
| Аудит доступности ([accessibility.md](accessibility.md)): `229` текстов, `0` нарушений touch targets, `2` известных `Disabled` `3.48:1` | да | 2026-12-11 | подтвердил пользователь |
| Пакет защиты ([DEFENSE.md](../../../../../DEFENSE.md)) и пустой шаблон [usability-notes.md](../../../../../usability-notes.md) | да | 2026-12-11 | подтвердил пользователь |
| `v1.8.0`: разделение `В2 → А1` на [FSnmPb83JJXK1OjSTTprmu](https://www.figma.com/board/FSnmPb83JJXK1OjSTTprmu), правки `Rule 1` / `README` / `USAGE` и `0` битых ссылок | да | 2026-12-10 | подтвердил пользователь |
| `Доски FigJam` (`FSnmPb83JJXK1OjSTTprmu`, `zCJLKUXPAL8o1H6w0iG8Ms`) и брифы `features/quiz-feedback` + `features/empty-practice` | да | 2026-12-10 | подтвердил пользователь |
| `Секция empty-practice` (`17:453` в `ONxeQLa5r1EXiN5gSDHU6g`): коды `П1`–`П4`, «Когда:», заметки, стрелки и превью `docs/preview/` | да | 2026-12-10 | подтвердил пользователь |
| `16 / Quiz Feedback` (`144:589`): цвета `Option Card` `Error`/`Success`, текст `Feedback Banner` над `Continue` | да | 2026-12-10 | подтвердил пользователь |
| `17 / Cheat Sheet` (`144:642`): отступы шторки поверх затемнённого `04 / Quiz`, список команд и кнопка `Close` | да | 2026-12-10 | подтвердил пользователь |
| `05 / Quiz Result` (`11:129`): читаемость 3 KPI-блоков и списка концептов `Success`/`Error` (вкл. `320 px`) | да | 2026-12-10 | подтвердил пользователь |
| `07 / Profile` + `12 / Settings` + `09 / Plans` (`11:180`, `46:428`, `18:382`): переход шестерёнкой, `Delete Account`, 4 преимущества Pro и подпись снятия риска | да | 2026-12-10 | подтвердил пользователь |
| Страница `References` (`54/54` вписанных слотов) и таблица `references/benchmarks.md` | да | 2026-12-10 | Все 54 гипотезы и 54/54 кадра подтверждены пользователем в v1.5.1 |
