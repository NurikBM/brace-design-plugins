# Brace — Prototype Flows (Verified v1.5.0)

> **Статус: проверено на `Templates` (`1:37`) в `X5s743ne0xaIgKKMMCRaTz` — 33 реакции, 0 битых ссылок.**

## Карта переходов между 16 шаблонами (`Templates` `1:37`)

```text
А1 · 01 / Login (11:15)
  ├── [New here? Create account] ──▶ А2 · 10 / Sign Up (46:348) ──▶ А3 · 08 / Onboarding (18:351)
  └── [Sign In / OAuth] ──────────▶ Б1 · 02 / Course List (11:32)
                                        ├── [Card: Python] ──▶ Б2 · 03 / Lesson (11:78)
                                        │                        ├── [AI Chip] ──▶ Б2.1 · 15 / Lesson AI (46:521)
                                        │                        ├── [TopAppBar] ▶ Б2.2 · 13 / Exit Modal (46:466)
                                        │                        └── [Start Quiz] ▶ Б3 · 04 / Quiz (11:97) ──▶ Б4 · 05 / Quiz Result (11:129)
                                        ├── [Tab: Practice] ▶ Г1 · 06 / Empty State (11:151) ──▶ В1 · 07 / Profile (11:180) ──▶ В2 · 12 / Settings (46:428)
                                        └── [Loading]       ▶ Г2 · 14 / Skeleton (46:484)
В3 · 09 / Plans (18:382) ──▶ В4 · 11 / Checkout (46:396)
```

## Правила реакций Figma Prototype

- **Формат Plugin API:** `await node.setReactionsAsync([{ trigger: { type: "ON_CLICK" }, actions: [...] }])` — обязательно массив `actions` (множественное число), а не `action`.
- **Стандартные переходы:** `type: "NODE"`, `navigation: "NAVIGATE"`, `transition: { type: "SMART_ANIMATE", easing: { type: "EASE_OUT" }, duration: 0.25 }`, `preserveScrollPosition: false`.
- **Возврат назад (`TopAppBar`):** `{ type: "BACK" }`.
- **Модалки (`13 / Exit Modal` `46:466`):** в Figma Plugin API `overlayPositionType` у фреймов только для чтения, поэтому программно `OVERLAY` с `overlayRelativePosition` отклоняется без ручного выставления `overlayPosition = "MANUAL"` в UI. Так как `13 / Exit Modal` строится поверх копии реального экрана + `bg/overlay`, переход `TopAppBar` → `13 / Exit Modal` выполнен через `NAVIGATE` (`SMART_ANIMATE`, `EASE_OUT`, `0.25s`), а закрытие `ModalDialog` — через `CLOSE`.

## Проверенная таблица 33 реакций (`Templates` `1:37`)

| # | Код источника | Source Screen | Trigger Node | Action / Nav | Код цели | Target Screen | Подпись стрелки |
|---|---|---|---|---|---|---|---|
| 1 | `А1` | `01 / Login` (`11:15`) | `Button` (`23:512`) | `NAVIGATE` | `Б1` | `02 / Course List` (`11:32`) | Нажал «Войти через GitHub» |
| 2 | `А1` | `01 / Login` (`11:15`) | `Button` (`23:518`) | `NAVIGATE` | `Б1` | `02 / Course List` (`11:32`) | Нажал «Войти через Google» |
| 3 | `А1` | `01 / Login` (`11:15`) | `Button` (`23:532`) | `NAVIGATE` | `Б1` | `02 / Course List` (`11:32`) | Нажал «Sign In» |
| 4 | `А1` | `01 / Login` (`11:15`) | `CreateAccountBtn` (`46:250`) | `NAVIGATE` | `А2` | `10 / Sign Up` (`46:348`) | Нажал «New here? Create account» |
| 5 | `Б1` | `02 / Course List` (`11:32`) | `Card` (`11:42`) | `NAVIGATE` | `Б2` | `03 / Lesson` (`11:78`) | Выбрал курс Python |
| 6 | `Б1` | `02 / Course List` (`11:32`) | `BottomTabBar` (`11:54`) | `NAVIGATE` | `Г1` | `06 / Empty State` (`11:151`) | Нажал вкладку «Practice» |
| 7 | `Б2` | `03 / Lesson` (`11:78`) | `TopAppBar` (`11:79`) | `NAVIGATE` | `Б2.2` | `13 / Exit Modal` (`46:466`) | Нажал «Назад» в уроке |
| 8 | `Б2` | `03 / Lesson` (`11:78`) | `AI Prompt Chip` (`18:335`) | `NAVIGATE` | `Б2.1` | `15 / Lesson AI` (`46:521`) | Нажал на чип вопроса ИИ |
| 9 | `Б2` | `03 / Lesson` (`11:78`) | `Button` (`11:93`) | `NAVIGATE` | `Б3` | `04 / Quiz` (`11:97`) | Нажал «Start Quiz» |
| 10 | `Б3` | `04 / Quiz` (`11:97`) | `TopAppBar` (`23:537`) | `NAVIGATE` | `Б2.2` | `13 / Exit Modal` (`46:466`) | Нажал «Назад» в квизе |
| 11 | `Б3` | `04 / Quiz` (`11:97`) | `Button` (`23:560`) | `NAVIGATE` | `Б4` | `05 / Quiz Result` (`11:129`) | Нажал «Submit Answer» |
| 12 | `Б4` | `05 / Quiz Result` (`11:129`) | `TopAppBar` (`11:130`) | `BACK` | `Б3` | Previous (`04 / Quiz`) | Нажал «Назад» к вопросу |
| 13 | `Б4` | `05 / Quiz Result` (`11:129`) | `Button` (`11:142`) | `NAVIGATE` | `Б1` | `02 / Course List` (`11:32`) | Нажал «Back to Courses» |
| 14 | `Г1` | `06 / Empty State` (`11:151`) | `BottomTabBar` (`11:167`) | `NAVIGATE` | `В1` | `07 / Profile` (`11:180`) | Нажал вкладку «Profile» |
| 15 | `В1` | `07 / Profile` (`11:180`) | `Button` (`11:195`) | `NAVIGATE` | `А1` | `01 / Login` (`11:15`) | Нажал «Выйти» из профиля |
| 16 | `В1` | `07 / Profile` (`11:180`) | `BottomTabBar` (`11:199`) | `NAVIGATE` | `Б1` | `02 / Course List` (`11:32`) | Нажал вкладку «Courses» |
| 17 | `Г3` | `Check / 320px & Long Text` (`11:212`) | `TopAppBar` (`11:213`) | `BACK` | `Б1` | Previous (`02 / Course List`) | Нажал «Назад» со 320 px |
| 18 | `Г3` | `Check / 320px & Long Text` (`11:212`) | `BottomTabBar` (`11:227`) | `NAVIGATE` | `Б1` | `02 / Course List` (`11:32`) | Нажал вкладку «Courses» |
| 19 | `А3` | `08 / Onboarding` (`18:351`) | `TopAppBar` (`18:352`) | `BACK` | `А2` | Previous (`10 / Sign Up`) | Нажал «Назад» к регистрации |
| 20 | `А3` | `08 / Onboarding` (`18:351`) | `Button` (`18:372`) | `NAVIGATE` | `Б1` | `02 / Course List` (`11:32`) | Нажал «Continue» после цели |
| 21 | `А3` | `08 / Onboarding` (`18:351`) | `Button` (`18:377`) | `NAVIGATE` | `Б1` | `02 / Course List` (`11:32`) | Нажал «Skip for now» |
| 22 | `В3` | `09 / Plans` (`18:382`) | `TopAppBar` (`18:383`) | `BACK` | `Б1` | Previous (`02 / Course List`) | Нажал «Назад» с тарифов |
| 23 | `В3` | `09 / Plans` (`18:382`) | `Button` (`18:395`) | `NAVIGATE` | `В4` | `11 / Checkout` (`46:396`) | Нажал «Choose Pro» |
| 24 | `А2` | `10 / Sign Up` (`46:348`) | `TopAppBar` (`46:355`) | `BACK` | `А1` | Previous (`01 / Login`) | Нажал «Назад» ко входу |
| 25 | `А2` | `10 / Sign Up` (`46:348`) | `Button` (`46:389`) | `NAVIGATE` | `А3` | `08 / Onboarding` (`18:351`) | Нажал «Create Account» |
| 26 | `В4` | `11 / Checkout` (`46:396`) | `TopAppBar` (`46:403`) | `BACK` | `В3` | Previous (`09 / Plans`) | Нажал «Назад» к тарифам |
| 27 | `В4` | `11 / Checkout` (`46:396`) | `Button` (`46:420`) | `NAVIGATE` | `Б1` | `02 / Course List` (`11:32`) | Нажал «Pay & Unlock Pro» |
| 28 | `В2` | `12 / Settings` (`46:428`) | `TopAppBar` (`46:435`) | `BACK` | `В1` | Previous (`07 / Profile`) | Нажал «Назад» в профиль |
| 29 | `В2` | `12 / Settings` (`46:428`) | `SignOutBtn` (`69:504`) | `NAVIGATE` | `А1` | `01 / Login` (`11:15`) | Нажал «Sign Out» в настройках |
| 30 | `Б2.2` | `13 / Exit Modal` (`46:466`) | `ModalDialog` (`69:464`) | `CLOSE` | `Б2` | Close modal (`03 / Lesson`) | Нажал кнопку в модалке выхода |
| 31 | `Г2` | `14 / Skeleton` (`46:484`) | `Content` (`46:496`) | `NAVIGATE` | `Б1` | `02 / Course List` (`11:32`) | Загрузка курсов завершилась |
| 32 | `Г2` | `14 / Skeleton` (`46:484`) | `BottomTabBar` (`46:506`) | `NAVIGATE` | `Б1` | `02 / Course List` (`11:32`) | Нажал вкладку «Courses» при загрузке |
| 33 | `Б2.1` | `15 / Lesson AI` (`46:521`) | `TopAppBar` (`46:528`) | `BACK` | `Б2` | Previous (`03 / Lesson`) | Нажал «Назад» в урок |
