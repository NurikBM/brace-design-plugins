# Brace — Reference Screens (Templates `1:37`)

Rule: **Always assemble a new screen by cloning or following the nearest reference template below.**
For exact copy, spacing, and layout structure, **open the matching reference template by its `Node ID`** in `X5s743ne0xaIgKKMMCRaTz`.
All screens (except modal overlays) include `StatusBar` (`47 px`) at the top and `HomeIndicator` (`34 px`) at the bottom, within a `375 × 812` Dark frame. Frame names in Figma remain unchanged (`01 / Login`, etc.); screen codes below are derived from `flows.md`.

## Tracks & Screen Codes

- **А · Вход:** `А1`–`А3` (`01 / Login` → `10 / Sign Up` → `08 / Onboarding`)
- **Б · Обучение:** `Б1`–`Б4` + ветки `Б2.1`, `Б2.2`, `Б3.1`, `Б3.2` (`02 / Course List` → `03 / Lesson` → `15 / Lesson AI` / `13 / Exit Modal` / `04 / Quiz` → `16 / Quiz Feedback` / `17 / Cheat Sheet` → `05 / Quiz Result`)
- **В · Аккаунт и оплата:** `В1`–`В4` (`07 / Profile` → `12 / Settings`; `09 / Plans` → `11 / Checkout`)
- **Г · Состояния:** `Г1`–`Г3` (`06 / Empty State`, `14 / Skeleton`, `Check / 320px & Long Text`)

| Код | Screen | Node ID | Когда показываем (действие пользователя) | Key Components Used |
|---|---|---|---|---|
| `А1` | `01 / Login` | `11:15` | Открыл приложение без авторизации или вышел из аккаунта | `StatusBar`, `TopAppBar`, `Heading (H2)`, `Button` (OAuth + Primary + Ghost), `Divider`, `Input` (Focused + Password with Trailing Icon), `HomeIndicator` |
| `А2` | `10 / Sign Up` | `46:348` | Нажал «New here? Create account» на экране входа | `StatusBar`, `TopAppBar`, `Button` (GitHub OAuth), `Divider`, `Input` (Error+Helper & Password), `Checkbox`, `Button`, `HomeIndicator` |
| `А3` | `08 / Onboarding` | `18:351` | Создал аккаунт и выбирает цель обучения перед стартом | `StatusBar`, `TopAppBar`, `ProgressBar`, `Heading (H1)`, `Option Card` x3, `Button (Primary + Ghost)`, `HomeIndicator` |
| `Б1` | `02 / Course List` | `11:32` | Вошёл, завершил онбординг или нажал вкладку «Courses» | `StatusBar`, `TopAppBar`, `Badge`, `CourseGroup` (`Card` + `ProgressBar`), `BottomTabBar (Courses)`, `HomeIndicator` |
| `Б2` | `03 / Lesson` | `11:78` | Нажал на карточку курса Python и изучает урок | `StatusBar`, `TopAppBar`, `ProgressBar`, `Heading (H1)`, `Code Window`, `AI Prompt Chip`, `Button (Primary lg)`, `HomeIndicator` |
| `Б2.1` | `15 / Lesson AI` | `46:521` | Нажал в уроке чип вопроса к ИИ-наставнику | `StatusBar`, `TopAppBar`, `Code Window`, `AI Prompt Chip (FILL)`, `Card`, `HomeIndicator` |
| `Б2.2` | `13 / Exit Modal` | `46:466` | Нажал назад в уроке или квизе и подтверждает выход | `BackgroundScreen` (cloned `03 / Lesson`), `bg/overlay` (`#0A0D11B8`), `ModalDialog` |
| `Б3` | `04 / Quiz` | `11:97` | Нажал «Start Quiz» в конце урока (до выбора ответа) | `StatusBar`, `TopAppBar` (`Show Trailing Action=true`, `BookOpen`), `ProgressBar`, `Card`, `Option Card` x3 (`Selected=False, Result=None`), `Button (Primary lg Disabled)`, `HomeIndicator` |
| `Б3.1` | `16 / Quiz Feedback` | `144:589` | Нажал «Submit Answer» в квизе при неверном ответе | `StatusBar`, `TopAppBar` (`BookOpen`), `ProgressBar`, `Card`, `Option Card` (`Success`/`Error`/`None`), `Feedback Banner (Error)`, `Button (Primary lg Continue)`, `HomeIndicator` |
| `Б3.2` | `17 / Cheat Sheet` | `144:642` | Нажал иконку шпаргалки в шапке квиза | `BackgroundScreen` (`04 / Quiz`), `bg/overlay`, `CheatSheetDialog` (`Heading H2` + `List item` x3 + `Button Secondary Close`) |
| `Б4` | `05 / Quiz Result` | `11:129` | Нажал «Continue» после разбора и смотрит итог | `StatusBar`, `TopAppBar`, `Badge (Success)`, `Card`, `MetricsRow` (3 KPI), `ConceptSummaryList` (`Badge Success/Error`), `Button (Primary + Ghost)`, `HomeIndicator` |
| `В1` | `07 / Profile` | `11:180` | Нажал вкладку «Profile» в нижней панели навигации | `StatusBar`, `TopAppBar` (`Show Trailing Action=true`, `Settings`), `ProfileHeader` (`Avatar (64)` + `Card`), `WeeklyActivity` (`Heatmap`), `Switch`, `Input`, `Button`, `BottomTabBar (Profile)`, `HomeIndicator` |
| `В2` | `12 / Settings` | `46:428` | Нажал иконку шестерёнки в шапке профиля | `StatusBar`, `TopAppBar`, `List item` (Notifications, Subscription, Language, Privacy Policy, Terms of Service, Restore Subscription), `Switch`, `Button` (Sign Out + Delete Account `status/error`), `AppVersion` Caption, `HomeIndicator` |
| `В3` | `09 / Plans` | `18:382` | Открыл экран выбора тарифа подписки | `StatusBar`, `TopAppBar`, `Tabs/Toggle`, `Badge`, `Card`, `ProBenefitsList` (4 check items), `Button`, `RiskReassurance` Caption, `HomeIndicator` |
| `В4` | `11 / Checkout` | `46:396` | Выбрал тариф на экране «Plans» и перешёл к оплате | `StatusBar`, `TopAppBar`, `Card`, `Input` (Card + Expiry/CVC), `Toast` (above CTA), `Button`, `RiskReassurance` Caption, `HomeIndicator` |
| `Г1` | `06 / Empty State` | `11:151` | Нажал вкладку «Practice», когда список практики пуст | `StatusBar`, `TopAppBar (Practice)`, `EmptyState`, `BottomTabBar (Practice)`, `HomeIndicator` |
| `Г2` | `14 / Skeleton` | `46:484` | Переход к каталогу в момент загрузки данных | `StatusBar`, `TopAppBar`, `SkeletonBlock (120/80)`, `BottomTabBar (Courses)`, `HomeIndicator` |
| `Г3` | `Check / 320px & Long Text` | `11:212` | Регрессионная проверка длинного текста и переноса на `320 px` | `StatusBar`, `TopAppBar`, `Card`, `Button`, `BottomTabBar (Courses)`, `HomeIndicator` |
