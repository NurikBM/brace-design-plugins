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
| 20 | `Test 20 / Modal Backdrop Overlay` | `32:561` | Modal backdrop bound to `bg/overlay` (`#0A0D11B8`, 72% alpha). | Железное правило 11 (`bg/overlay` для модалок) |
