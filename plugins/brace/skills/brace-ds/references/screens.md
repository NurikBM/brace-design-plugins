# Brace — Reference Screens (`Templates` `1:37`)

Rule: **Always assemble a new screen by cloning or following the nearest reference template below.**
For exact copy, spacing, and layout structure, **open the matching reference template by its `Node ID`** in `X5s743ne0xaIgKKMMCRaTz` (`Templates` `1:37`).
All screens (except modal overlays) include `StatusBar` (`47 px`) at the top and `HomeIndicator` (`34 px`) at the bottom, within a `375 × 812` Dark frame.
Cross-screen data is unified across every template: course **`Python Fundamentals`** (`Module 1 of 4`, `75% complete`), lesson **`Lesson 4: Functions`** (`functions.py`), weak quiz concept **`return Statements`** (`Review return statements`).

> **Консолидация на `Templates` (`v1.10.1`):**
> - Экраны `П3.0`, `П3`, `П3.1`, `П4` перенесены (с сохранением Node ID) на `Templates` (`1:37`) в новую дорожку **`Д · Закрепление (ядро)`** под дорожкой `Б`, чтобы сквозной кликабельный прототип `Core Flow (E2E)` целиком работал на одной странице `Templates`. Страница `Feature · Practice` удалена.
> - `Г1 · 06 / Empty State` (`11:151`) — единственный `Practice Empty` (без дубля `П1`).
> - `Б1 · 02 / Course List` (`11:32`) — единственный каталог курсов (без дубля `П2`; `Г2 · 14 / Skeleton` ведёт в `Б1`).
> - `Check / 320px & Long Text` перенесён на страницу `Tests` (`14:2`, `Test 34 / Check 320px & Long Text` `176:862`).
> - Полная матрица «экран × состояние» — в [states-matrix.md](states-matrix.md).

## Tracks & Screen Codes (24 уникальных экрана на `Templates` `1:37`)

- **А · Вход:** `А1`–`А3` (`01 / Login` → `10 / Sign Up` → `08 / Onboarding`)
- **Б · Обучение и квиз:** `Б1`–`Б4` + ветки `Б2.1`, `Б2.2`, `Б3.1`, `Б3.2`, `Б3.3`
- **Д · Закрепление (ядро):** `П3.0`, `П3`, `П3.1`, `П4` (общие `Г1` и `Б1` на `Templates`)
- **В · Аккаунт и оплата:** `В1`–`В4` + ветки `В4.1`, `В4.2`
- **Г · Состояния:** `Г1`, `Г2`

| Код | Screen | Node ID (`Templates` `1:37`) | Когда показываем (действие пользователя) | Key Components Used |
|---|---|---|---|---|
| `А1` | `01 / Login` | `11:15` | Открыл приложение без авторизации или вышел из аккаунта | `StatusBar`, `TopAppBar`, `Heading (H2)`, `Button` (OAuth + Primary + Ghost), `Divider`, `Input`, `HomeIndicator` |
| `А2` | `10 / Sign Up` | `46:348` | Нажал «New here? Create account» на экране входа | `StatusBar`, `TopAppBar`, `Button`, `Divider`, `Input` (Error+Helper), `Checkbox`, `Button`, `HomeIndicator` |
| `А3` | `08 / Onboarding` | `18:351` | Создал аккаунт и выбирает цель обучения перед стартом | `StatusBar`, `TopAppBar`, `ProgressBar`, `Heading (H1)`, `Option Card` x3, `Button (Primary + Ghost)`, `HomeIndicator` |
| `Б1` | `02 / Course List` | `11:32` | Вошёл, завершил онбординг, нажал «Courses» или «Browse Courses» | `StatusBar`, `TopAppBar`, `Badge`, `CourseGroup` (`Card` + `ProgressBar`), `BottomTabBar (Courses)`, `HomeIndicator` |
| `Б2` | `03 / Lesson` | `11:78` | Нажал на `Python Fundamentals` или `Start Practice` в `П4` | `StatusBar`, `TopAppBar`, `ProgressBar`, `Heading (H1)`, `Code Window`, `AI Prompt Chip`, `Button (Primary lg)`, `HomeIndicator` |
| `Б2.1` | `15 / Lesson AI` | `46:521` | Нажал в уроке чип вопроса к ИИ-наставнику | `StatusBar`, `TopAppBar`, `Code Window`, `AI Prompt Chip (FILL)`, `Card`, `HomeIndicator` |
| `Б2.2` | `13 / Exit Modal` | `46:466` | Нажал назад в уроке или квизе и подтверждает выход | `BackgroundScreen` (`03 / Lesson`), `bg/overlay`, `ModalDialog` (`Stay in Quiz` `BACK`, `Exit Anyway` `Б1`) |
| `Б3` | `04 / Quiz` | `11:97` | Нажал «Start Quiz» в конце урока (до выбора ответа) | `StatusBar`, `TopAppBar` (`BookOpen`), `ProgressBar`, `Card`, `Option Card` x3, `Button (Disabled)`, `HomeIndicator` |
| `Б3.1` | `16 / Quiz Feedback` | `144:589` | Нажал «Submit Answer» в квизе при неверном ответе | `StatusBar`, `TopAppBar` (`BookOpen`), `ProgressBar`, `Card`, `Option Card` (`Success`/`Error`), `Feedback Banner (Error)`, `Button`, `HomeIndicator` |
| `Б3.2` | `17 / Cheat Sheet` | `144:642` | Нажал иконку шпаргалки в шапке квиза | `BackgroundScreen` (`04 / Quiz`), `bg/overlay`, `CheatSheetDialog` (`Heading H2` + `List item` x3 + `Button Close` `BACK`) |
| `Б3.3` | `18 / Quiz Success` | `177:723` | Нажал «Submit Answer» в квизе при верном ответе | `StatusBar`, `TopAppBar` (`BookOpen`), `ProgressBar`, `Card`, `Option Card (Success)`, `Feedback Banner (Success)`, `Button`, `HomeIndicator` |
| `Б4` | `05 / Quiz Result` | `11:129` | Нажал «Continue» после разбора и смотрит итог | `StatusBar`, `TopAppBar`, `Badge (Success)`, `Card`, `MetricsRow`, `ConceptSummaryList`, `Button` (`Next Lesson` + `Save to Practice`), `HomeIndicator` |
| `П3.0` | `Lesson Save (Default)` | `176:43` | Нажал «Save to Practice» на `Б4` или выбрал урок в `Б1` | `StatusBar`, `TopAppBar`, `Heading (H1)`, `Code Window`, `Button Primary (Save to Practice)`, `Button Ghost`, `HomeIndicator` |
| `П3` | `Lesson Save (Saved)` | `176:90` | Нажал «Save to Practice» и система сохранила урок | `StatusBar`, `TopAppBar`, `Heading (H1)`, `Code Window`, `Button Secondary (Saved)`, `Toast`, `Button Primary (Open Practice)`, `HomeIndicator` |
| `П3.1` | `Lesson Save (Error)` | `176:205` | Сбой сети при сохранении урока в `Practice` | `StatusBar`, `TopAppBar`, `Heading (H1)`, `Code Window`, `Feedback Banner (Error)`, `Button Primary (Retry Save)`, `Button Ghost`, `HomeIndicator` |
| `П4` | `Practice Active` | `176:136` | Нажал «Open Practice» после сохранения урока | `StatusBar`, `TopAppBar`, `Badge (1 Saved)`, `CourseGroup` (`Lesson 4: Functions`, `Review return statements`, `75%`), `Button Primary (Start Practice)`, `BottomTabBar (Practice)`, `HomeIndicator` |
| `В1` | `07 / Profile` | `11:180` | Нажал вкладку «Profile» в нижней навигации | `StatusBar`, `TopAppBar` (`Settings`), `ProfileHeader`, `WeeklyActivity`, `Switch`, `Input`, `Button`, `BottomTabBar (Profile)`, `HomeIndicator` |
| `В2` | `12 / Settings` | `46:428` | Нажал иконку шестерёнки в шапке профиля | `StatusBar`, `TopAppBar`, `List item` x6 (`Subscription` → `В3`), `Switch`, `Button` (`Sign Out` + `Delete Account`), `Caption`, `HomeIndicator` |
| `В3` | `09 / Plans` | `18:382` | Нажал `Subscription` в настройках или открыл выбор тарифа | `StatusBar`, `TopAppBar`, `Tabs/Toggle`, `Badge`, `Card`, `ProBenefitsList`, `Button`, `Caption`, `HomeIndicator` |
| `В4` | `11 / Checkout` | `46:396` | Выбрал тариф на экране «Plans» и перешёл к оплате | `StatusBar`, `TopAppBar`, `Card`, `Input` (Card + Expiry/CVC), `Toast`, `Button`, `Caption`, `HomeIndicator` |
| `В4.1` | `19 / Checkout Success` | `177:785` | Оплата прошла успешно | `StatusBar`, `TopAppBar`, `Badge (Success)`, `Heading (H1)`, `Card`, `Button Primary (Start Learning)`, `HomeIndicator` |
| `В4.2` | `20 / Checkout Error` | `177:832` | Ошибка авторизации карты при оплате | `StatusBar`, `TopAppBar`, `Card`, `Input (Error)`, `Feedback Banner (Error)`, `Button Primary (Retry Payment)`, `Button Ghost`, `HomeIndicator` |
| `Г1` | `06 / Empty State` | `11:151` | Нажал вкладку «Practice», когда список практики пуст | `StatusBar`, `TopAppBar (Practice)`, `EmptyState (Browse Courses)`, `BottomTabBar (Practice)`, `HomeIndicator` |
| `Г2` | `14 / Skeleton` | `46:484` | Переход к каталогу `Б1` (`П2`) в момент загрузки | `StatusBar`, `TopAppBar`, `SkeletonBlock (120/80)`, `BottomTabBar (Courses)`, `HomeIndicator` |

## Web Layout Rules (`1440×1024`, Dark, EN)

When generating `web` screens from `features/<feature>/brief.md` + FigJam, adapt the nearest mobile reference in `Templates` (`1:37`) using `WebHeader` (`218:264`), `PageContainer` (`218:265`), `WebSidebar` (`225:234`), and `DataTable` (`225:235`) with `0` detaches:

| Aspect | Mobile (`375×812`) | Web (`1440×1024`) |
|---|---|---|
| Chrome / Shell | `StatusBar` (`47 px`) + `TopAppBar` (`56 px`) + `BottomTabBar` (`64 px`) + `HomeIndicator` (`34 px`) | `WebHeader` (`1440×72`, `Active=Courses\|Practice\|Profile\|None`) + `PageContainer` (`1440×952`, `ABSOLUTE` background shell at `x=0, y=72`) + optional `WebSidebar` (`280 px` = `3` cols) |
| Content Grid | Single column (`343 px` inner width, `space/lg` = `16 px` outer padding, `space/md` = `12 px` gap) | `12`-column stretch grid (`80 px` margins, `24 px` gutter, `1280 px` max-width `Content` frame centered at `y=72..1024`, `padding = space/2xl`, `gap = space/xl`) |
| Lists, Tables & Density | Vertical stack (`Card`, `List item`, `CourseGroup`) | **`2`–`3` columns** (`WebSidebar` `280 px` + `976 px` main or `DataTable` + summary `Card`s) filling the canvas cleanly without an empty lower half |
| Data & Status Clarity | `Heatmap` + status `Badge` | `Heatmap` MUST pair with explicit day labels (`Mon–Sun`) and a text status line (never color alone); `DataTable` rows carry text status `Badge`s |
| Auth / Modal / Focus Flows | Full-width form (`343 px`) or `ModalDialog` over `BackgroundScreen` + `bg/overlay` | Centered `480 px`–`560 px` `Card` / form column inside `1280 px` `Content`, or `ModalDialog` centered over `1440×1024` `BackgroundScreen` + `bg/overlay` |
| Feature Section Grid | `SECTION` «`<Feature> — mobile`», col step `1100`, row step `maxHeight + 600`, caption width `375`–`480` | `SECTION` «`<Feature> — web`», col step `3400`, row step `1700`, caption width `480`–`720`, note `Card` (`320 px`, `Meta` `Label 14 px`) right-top (`+32`) |
| Frame Naming | `<Раздел> / <код> · <название> · mobile` | `<Раздел> / <код> · <название> · web` |
