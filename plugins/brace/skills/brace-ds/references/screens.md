# Brace — Reference Screens (`Templates` `1:37` + `Feature · Practice` `176:35`)

Rule: **Always assemble a new screen by cloning or following the nearest reference template below.**
For exact copy, spacing, and layout structure, **open the matching reference template by its `Node ID`** in `X5s743ne0xaIgKKMMCRaTz`.
All screens (except modal overlays) include `StatusBar` (`47 px`) at the top and `HomeIndicator` (`34 px`) at the bottom, within a `375 × 812` Dark frame.
Cross-screen data is unified across every template: course **`Python Fundamentals`** (`Module 1 of 4`, `75% complete`), lesson **`Lesson 4: Functions`** (`functions.py`), weak quiz concept **`return Statements`**.

> **Дедупликация и перенос `Г3` (`v1.10.0`):**
> - `Г1 · 06 / Empty State` (`11:151`) — единственный `Practice Empty` (бывший дубль `П1` убран).
> - `Б1 · 02 / Course List` (`11:32`) — единственный каталог курсов (бывший дубль `П2` убран; `Г2 · 14 / Skeleton` ведёт в `Б1`).
> - `Check / 320px & Long Text` перенесён с карты флоу на страницу `Tests` (`14:2`, `Test 34 / Check 320px & Long Text` `176:862`).
> - Полная матрица «экран × состояние» — в [states-matrix.md](states-matrix.md).

## Tracks & Screen Codes (24 уникальных экрана)

- **А · Вход (`Templates`):** `А1`–`А3` (`01 / Login` → `10 / Sign Up` → `08 / Onboarding`)
- **Б · Обучение и квиз (`Templates`):** `Б1`–`Б4` + ветки `Б2.1`, `Б2.2`, `Б3.1`, `Б3.2`, `Б3.3`
- **П · Практика — ядро (`Feature · Practice`):** `П3.0`, `П3`, `П3.1`, `П4` (общие `Г1` и `Б1` на `Templates`)
- **В · Аккаунт и оплата (`Templates`):** `В1`–`В4` + ветки `В4.1`, `В4.2`
- **Г · Состояния (`Templates`):** `Г1`, `Г2`

| Код | Screen | Страница / Node ID | Когда показываем (действие пользователя) | Key Components Used |
|---|---|---|---|---|
| `А1` | `01 / Login` | `Templates` `11:15` | Открыл приложение без авторизации или вышел из аккаунта | `StatusBar`, `TopAppBar`, `Heading (H2)`, `Button` (OAuth + Primary + Ghost), `Divider`, `Input`, `HomeIndicator` |
| `А2` | `10 / Sign Up` | `Templates` `46:348` | Нажал «New here? Create account» на экране входа | `StatusBar`, `TopAppBar`, `Button`, `Divider`, `Input` (Error+Helper), `Checkbox`, `Button`, `HomeIndicator` |
| `А3` | `08 / Onboarding` | `Templates` `18:351` | Создал аккаунт и выбирает цель обучения перед стартом | `StatusBar`, `TopAppBar`, `ProgressBar`, `Heading (H1)`, `Option Card` x3, `Button (Primary + Ghost)`, `HomeIndicator` |
| `Б1` | `02 / Course List` | `Templates` `11:32` | Вошёл, завершил онбординг, нажал «Courses» или «Browse Courses» | `StatusBar`, `TopAppBar`, `Badge`, `CourseGroup` (`Card` + `ProgressBar`), `BottomTabBar (Courses)`, `HomeIndicator` |
| `Б2` | `03 / Lesson` | `Templates` `11:78` | Нажал на `Python Fundamentals` или `Start Practice` в `П4` | `StatusBar`, `TopAppBar`, `ProgressBar`, `Heading (H1)`, `Code Window`, `AI Prompt Chip`, `Button (Primary lg)`, `HomeIndicator` |
| `Б2.1` | `15 / Lesson AI` | `Templates` `46:521` | Нажал в уроке чип вопроса к ИИ-наставнику | `StatusBar`, `TopAppBar`, `Code Window`, `AI Prompt Chip (FILL)`, `Card`, `HomeIndicator` |
| `Б2.2` | `13 / Exit Modal` | `Templates` `46:466` | Нажал назад в уроке или квизе и подтверждает выход | `BackgroundScreen` (`03 / Lesson`), `bg/overlay`, `ModalDialog` (`Stay in Quiz` `BACK`, `Exit Anyway` `Б1`) |
| `Б3` | `04 / Quiz` | `Templates` `11:97` | Нажал «Start Quiz» в конце урока (до выбора ответа) | `StatusBar`, `TopAppBar` (`BookOpen`), `ProgressBar`, `Card`, `Option Card` x3, `Button (Disabled)`, `HomeIndicator` |
| `Б3.1` | `16 / Quiz Feedback` | `Templates` `144:589` | Нажал «Submit Answer» в квизе при неверном ответе | `StatusBar`, `TopAppBar` (`BookOpen`), `ProgressBar`, `Card`, `Option Card` (`Success`/`Error`), `Feedback Banner (Error)`, `Button`, `HomeIndicator` |
| `Б3.2` | `17 / Cheat Sheet` | `Templates` `144:642` | Нажал иконку шпаргалки в шапке квиза | `BackgroundScreen` (`04 / Quiz`), `bg/overlay`, `CheatSheetDialog` (`Heading H2` + `List item` x3 + `Button Close` `BACK`) |
| `Б3.3` | `18 / Quiz Success` | `Templates` `177:723` | Нажал «Submit Answer» в квизе при верном ответе | `StatusBar`, `TopAppBar` (`BookOpen`), `ProgressBar`, `Card`, `Option Card (Success)`, `Feedback Banner (Success)`, `Button`, `HomeIndicator` |
| `Б4` | `05 / Quiz Result` | `Templates` `11:129` | Нажал «Continue» после разбора и смотрит итог | `StatusBar`, `TopAppBar`, `Badge (Success)`, `Card`, `MetricsRow`, `ConceptSummaryList`, `Button` (`Next Lesson` + `Save to Practice`), `HomeIndicator` |
| `П3.0` | `Lesson Save (Default)` | `Feature · Practice` `176:43` | Нажал «Save to Practice» на `Б4` или выбрал урок в `Б1` | `StatusBar`, `TopAppBar`, `Heading (H1)`, `Code Window`, `Button Primary (Save to Practice)`, `Button Ghost`, `HomeIndicator` |
| `П3` | `Lesson Save (Saved)` | `Feature · Practice` `176:90` | Нажал «Save to Practice» и система сохранила урок | `StatusBar`, `TopAppBar`, `Heading (H1)`, `Code Window`, `Button Secondary (Saved)`, `Toast`, `Button Primary (Open Practice)`, `HomeIndicator` |
| `П3.1` | `Lesson Save (Error)` | `Feature · Practice` `176:205` | Сбой сети при сохранении урока в `Practice` | `StatusBar`, `TopAppBar`, `Heading (H1)`, `Code Window`, `Feedback Banner (Error)`, `Button Primary (Retry Save)`, `Button Ghost`, `HomeIndicator` |
| `П4` | `Practice Active` | `Feature · Practice` `176:136` | Нажал «Open Practice» после сохранения урока | `StatusBar`, `TopAppBar`, `Badge (1 Saved)`, `CourseGroup` (`Lesson 4: Functions`, `75%`), `Button Primary (Start Practice)`, `BottomTabBar (Practice)`, `HomeIndicator` |
| `В1` | `07 / Profile` | `Templates` `11:180` | Нажал вкладку «Profile» в нижней навигации | `StatusBar`, `TopAppBar` (`Settings`), `ProfileHeader`, `WeeklyActivity`, `Switch`, `Input`, `Button`, `BottomTabBar`, `HomeIndicator` |
| `В2` | `12 / Settings` | `Templates` `46:428` | Нажал иконку шестерёнки в шапке профиля | `StatusBar`, `TopAppBar`, `List item` x6, `Switch`, `Button` (`Sign Out` + `Delete Account`), `Caption`, `HomeIndicator` |
| `В3` | `09 / Plans` | `Templates` `18:382` | Открыл экран выбора тарифа подписки | `StatusBar`, `TopAppBar`, `Tabs/Toggle`, `Badge`, `Card`, `ProBenefitsList`, `Button`, `Caption`, `HomeIndicator` |
| `В4` | `11 / Checkout` | `Templates` `46:396` | Выбрал тариф на экране «Plans» и перешёл к оплате | `StatusBar`, `TopAppBar`, `Card`, `Input` (Card + Expiry/CVC), `Toast`, `Button`, `Caption`, `HomeIndicator` |
| `В4.1` | `19 / Checkout Success` | `Templates` `177:785` | Оплата прошла успешно | `StatusBar`, `TopAppBar`, `Badge (Success)`, `Heading (H1)`, `Card`, `Button Primary (Start Learning)`, `HomeIndicator` |
| `В4.2` | `20 / Checkout Error` | `Templates` `177:832` | Ошибка авторизации карты при оплате | `StatusBar`, `TopAppBar`, `Card`, `Input (Error)`, `Feedback Banner (Error)`, `Button Primary (Retry Payment)`, `Button Ghost`, `HomeIndicator` |
| `Г1` | `06 / Empty State` | `Templates` `11:151` | Нажал вкладку «Practice», когда список практики пуст | `StatusBar`, `TopAppBar (Practice)`, `EmptyState (Browse Courses)`, `BottomTabBar (Practice)`, `HomeIndicator` |
| `Г2` | `14 / Skeleton` | `Templates` `46:484` | Переход к каталогу `Б1` (`П2`) в момент загрузки | `StatusBar`, `TopAppBar`, `SkeletonBlock (120/80)`, `BottomTabBar (Courses)`, `HomeIndicator` |
