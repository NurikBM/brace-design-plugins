# Brace — Prototype Flows (`v1.10.0`)

> **Статус (`X5s743ne0xaIgKKMMCRaTz`):**
> - **`Flow Map` (`178:47`):** `24` уникальных экрана миниатюрами (`0.5×`), **`32`** `STRAIGHT`-стрелки (`10` стрелок ядра `accent/primary`, `22` нейтральные `border/strong`, `0` пересечений), единый сквозной кликабельный прототип **`End-to-End Core Flow`** (старт `А1 · 01 Login`, `28` переходов внутри страницы, `0` битых ссылок, `0` тупиков).
> - **`Templates` (`1:37`):** `20` экранов (`А1–А3`, `Б1–Б4` + `Б2.1`, `Б2.2`, `Б3.1`, `Б3.2`, `Б3.3`, `В1–В4.2`, `Г1–Г2`; `Г3 Check 320px` перенесён в `Tests`), `48` реакций (`0` битых ссылок, `Flow 1` + `Flow 2`), `9` `STRAIGHT`-стрелок (`0` пересечений).
> - **`Feature · Practice` (`176:35`):** `4` уникальных экрана (`П3.0`, `П3`, `П3.1`, `П4`; без дублей `Г1`/`Б1`), `Practice Core Flow` (`7` реакций, `0` битых ссылок, `3` `STRAIGHT`-стрелки, `0` пересечений).
> - **FigJam:** общая карта [FSnmPb83JJXK1OjSTTprmu](https://www.figma.com/board/FSnmPb83JJXK1OjSTTprmu) (`5` секций, `29` фигур включая `2` овала и `3` ромба решений, `35` стрелок) и фича [zCJLKUXPAL8o1H6w0iG8Ms](https://www.figma.com/board/zCJLKUXPAL8o1H6w0iG8Ms) (`10` фигур, `10` стрелок).

## Сквозной путь ядра («Закрепление после ошибки»)

```text
А1 · 01 Login ──▶ (А2 · Sign Up ──▶ А3 · Onboarding) ──▶ Б1 · 02 Course List
  ──▶ Б2 · 03 Lesson (Lesson 4: Functions)
  ──▶ Б3 · 04 Quiz
        ├── [неверный ответ] ─▶ Б3.1 · 16 Quiz Feedback ──▶ Б4 · 05 Quiz Result (return Statements: Review)
        └── [верный ответ]   ─▶ Б3.3 · 18 Quiz Success  ──▶ Б4 · 05 Quiz Result
                                                              │
                                                     [Save to Practice]
                                                              ▼
  Б2 · 03 Lesson ◀── [Start Practice] ── П4 · Practice Active ◀── П3 · Lesson Saved ◀── П3.0 · Lesson Save (Default)
                                                                      ▲                         │
                                                                 [Retry Save]            [сбой сохранения]
                                                                      └───── П3.1 · Lesson Save (Error) ◀┘
```

## Правила реакций Figma Prototype

- **Ограничение Figma API (межстраничный `NAVIGATE`):** в Figma действие `NAVIGATE` работает только между фреймами на одной странице. Поэтому:
  - Полный 24-экранный сквозной прототип (`Login → Onboarding → Courses → Lesson → Quiz → Feedback → Result → П3.0 → П3 → П4 → Lesson/Quiz`) целиком прокликивается на странице **`Flow Map` (`178:47`)**.
  - На `Templates` (`1:37`) `Flow 1` / `Flow 2` замыкают экраны внутри `Templates` (кнопка `Save to Practice` на `Б4` ведёт на `03 / Lesson`, `Г1` `Browse Courses` → `Б1`, `Г2` `Skeleton` → `Б1`, `В4` → `В4.1`/`В4.2`).
  - На `Feature · Practice` (`176:35`) `Practice Core Flow` замыкает `П3.0 → П3 → П4 → П3.0` и `П3.0 → П3.1 → П3`.
- **Формат Plugin API:** `await node.setReactionsAsync([{ trigger: { type: "ON_CLICK" }, actions: [...] }])`.
- **Модалки (`13 / Exit Modal` и `17 / Cheat Sheet`):** открываются через `NAVIGATE` поверх `BackgroundScreen` + `bg/overlay`, возврат через `BACK` (на `13 / Exit Modal` `Stay in Quiz` → `BACK`, `Exit Anyway` → `Б1`).

## Список стрелок `Flow Map` (`32` переходов, `0` пересечений)

| # | Источник | Цель | Подпись действия пользователя | Слой |
|---|---|---|---|---|
| 1 | `А1` | `А2` | Нажал «Create account» | Вспомогательный (`border/strong`) |
| 2 | `А2` | `А3` | Нажал «Create Account» | Вспомогательный (`border/strong`) |
| 3 | `А1` | `Б1` | Войти: GitHub / Google / Sign In | Ядро (`accent/primary`) |
| 4 | `А3` | `Б1` | Завершил / пропустил онбординг | Ядро (`accent/primary`) |
| 5 | `Г2` | `Б1` | Загрузка каталога завершена | Вспомогательный (`border/strong`) |
| 6 | `Б1` | `Б2` | Выбрал Python Fundamentals | Ядро (`accent/primary`) |
| 7 | `Б2` | `Б3` | Нажал «Start Quiz» | Ядро (`accent/primary`) |
| 8 | `Б2` | `Б2.1` | Нажал на чип ИИ | Вспомогательный (`border/strong`) |
| 9 | `Б2` | `Б2.2` | Нажал «Назад» в уроке | Вспомогательный (`border/strong`) |
| 10 | `Б3` | `Б3.1` | Submit (неверный ответ) | Ядро (`accent/primary`) |
| 11 | `Б3` | `Б3.3` | Submit (верный ответ) | Вспомогательный (`border/strong`) |
| 12 | `Б3` | `Б3.2` | Нажал «Шпаргалка» | Вспомогательный (`border/strong`) |
| 13 | `Б3` | `Б2.2` | Нажал «Назад» в квизе | Вспомогательный (`border/strong`) |
| 14 | `Б3.1` | `Б4` | Нажал «Continue» после разбора | Ядро (`accent/primary`) |
| 15 | `Б3.1` | `Б3.2` | Нажал «Шпаргалка» (разбор) | Вспомогательный (`border/strong`) |
| 16 | `Б3.1` | `Б2.2` | Нажал «Назад» (разбор) | Вспомогательный (`border/strong`) |
| 17 | `Б3.3` | `Б4` | Нажал «Continue» (успех) | Вспомогательный (`border/strong`) |
| 18 | `Б4` | `П3.0` | Нажал «Save to Practice» | Ядро (`accent/primary`) |
| 19 | `П3.0` | `П3` | Нажал «Save to Practice» | Ядро (`accent/primary`) |
| 20 | `П3` | `П4` | Нажал «Open Practice» | Ядро (`accent/primary`) |
| 21 | `П4` | `Б2` | Нажал «Start Practice» (возврат) | Ядро (`accent/primary`) |
| 22 | `П3.0` | `П3.1` | Сбой сохранения (Error) | Вспомогательный (`border/strong`) |
| 23 | `П3.1` | `П3` | Нажал «Retry Save» | Вспомогательный (`border/strong`) |
| 24 | `Б1` | `Г1` | Таб Practice / Browse Courses | Вспомогательный (`border/strong`) |
| 25 | `Г1` | `В1` | Нажал вкладку «Profile» | Вспомогательный (`border/strong`) |
| 26 | `В1` | `Б1` | Нажал вкладку «Courses» | Вспомогательный (`border/strong`) |
| 27 | `В1` | `В2` | Нажал «Settings» | Вспомогательный (`border/strong`) |
| 28 | `В2` | `А1` | Нажал «Sign Out» / Выйти | Вспомогательный (`border/strong`) |
| 29 | `В3` | `В4` | Нажал «Choose Pro» | Вспомогательный (`border/strong`) |
| 30 | `В4` | `В4.1` | Оплата прошла (Success) | Вспомогательный (`border/strong`) |
| 31 | `В4` | `В4.2` | Ошибка карты (Error) | Вспомогательный (`border/strong`) |
| 32 | `В4.1` | `Б1` | Нажал «Start Learning» | Вспомогательный (`border/strong`) |
