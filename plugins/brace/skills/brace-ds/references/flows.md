# Brace — Prototype Flows (`v1.10.1`)

> **Статус (`X5s743ne0xaIgKKMMCRaTz`):**
> - **Кликабельный сквозной прототип — на странице `Templates` (`1:37`, полноразмерные экраны `1×`):** `24` уникальных экрана (`А1–А3`, `Б1–Б4.2`, `Д: П3.0/П3/П3.1/П4`, `В1–В4.2`, `Г1–Г2`; `Г3` в `Tests`), **`64`** реакции (`0` битых ссылок, `13` `BACK`), `12` `STRAIGHT`-стрелок (`0` пересечений), стартовые точки **`Core Flow (E2E)`** (`11:15`), **`Alt · Quiz Success`** (`177:723`), **`Alt · Save Error`** (`176:205`), **`Alt · Checkout Error`** (`177:832`).
> - **`Flow Map` (`178:47`) — статичная обзорная карта (`0` реакций, `flowStartingPoints: []`):** `24` миниатюры (`0.5×`), `32` `STRAIGHT`-стрелки (`7` стрелок ядра `accent/primary`, `25` нейтральных `border/strong`, `0` пересечений через экраны) + примечание `Карта без прототипа. Кликабельный путь: Templates → Present → Core Flow (E2E)`.
> - **Страница `Feature · Practice` удалена** после переноса экранов `П3.0`, `П3`, `П3.1`, `П4` (с сохранением Node ID) на `Templates` новой дорожкой **`Д · Закрепление (ядро)`** под дорожкой `Б`.
> - **FigJam:** общая карта [FSnmPb83JJXK1OjSTTprmu](https://www.figma.com/board/FSnmPb83JJXK1OjSTTprmu) (`29` фигур, `35` стрелок) и фича [zCJLKUXPAL8o1H6w0iG8Ms](https://www.figma.com/board/zCJLKUXPAL8o1H6w0iG8Ms) (`10` фигур, `10` стрелок).

## Сквозной путь ядра (`Templates` → `Present` → `Core Flow (E2E)`)

```text
А1 · 01 Login (11:15)
  ├── [Create account] ──▶ А2 · 10 Sign Up (46:348) ──▶ А3 · 08 Onboarding (18:351) ──▶ Б1 · 02 Course List (11:32)
  └── [GitHub / Google / Sign In] ────────────────────────────────────────────────────▶ Б1 · 02 Course List (11:32)
        ├── [Card: Python Fundamentals] ─▶ Б2 · 03 Lesson (11:78)
        │                                    ├── [Start Quiz] ─▶ Б3 · 04 Quiz (11:97)
        │                                    │                     └── [Submit Answer] ─▶ Б3.1 · 16 Quiz Feedback (144:589)
        │                                    │                                               └── [Continue] ─▶ Б4 · 05 Quiz Result (11:129)
        │                                    │                                                                 ├── [Next Lesson] ─────▶ Б1 (11:32)
        │                                    │                                                                 └── [Save to Practice] ─▶ П3.0 (176:43)
        │                                    │                                                                                           │
        │                                    ◀── [Start Practice] ── П4 · Practice Active (176:136) ◀── [Open Practice] ── П3 · Saved (176:90) ◀┘
        ├── [Tab: Practice] ──▶ Г1 · 06 Empty State (11:151) ──[Browse Courses]──▶ Б1 (11:32)
        └── [Tab: Profile]  ──▶ В1 · 07 Profile (11:180) ──▶ В2 · 12 Settings (46:428) ──[Subscription]──▶ В3 · 09 Plans (18:382) ──▶ В4 (46:396) ──▶ В4.1 (177:785) ──▶ Б1
```

## Альтернативные старты на `Templates` (`1:37`)

| Старт (`flowStartingPoints`) | Стартовый экран (`Node ID`) | Выход вперёд | Достижимо экранов (BFS) |
|---|---|---|---|
| `Core Flow (E2E)` | `А1 · 01 / Login` (`11:15`) | Вход → Каталог → Урок → Квиз → Разбор → Итог → `П3.0` → `П3` → `П4` → `Б2` (+ `В1–В4.1`, `Г1`) | `20` |
| `Alt · Quiz Success` | `Б3.3 · 18 / Quiz Success` (`177:723`) | `Continue` → `Б4 · 05 / Quiz Result` (`11:129`) | `21` |
| `Alt · Save Error` | `П3.1 · Lesson Save (Error)` (`176:205`) | `Retry Save` → `П3` (`176:90`), `Back to Courses` → `Б1` (`11:32`) | `21` |
| `Alt · Checkout Error` | `В4.2 · 20 / Checkout Error` (`177:832`) | `Retry Payment` → `В4` (`46:396`), `Back to Plans` → `В3` (`18:382`) | `21` |

- **Недостижимый экран из любого старта (`1` из `24`):** `Г2 · 14 / Skeleton` (`46:484`, переходное состояние загрузки сети; выход по клику `Content` / `Tab/Courses` → `Б1` `11:32`).

## Сводка реакций на `Templates` (`64` реакции, `0` битых ссылок)

- **Навигация `BottomTabBar` (везде с табами: `Б1`, `Г1`, `В1`, `Г2`, `П4`):** `Tab/Courses → Б1 (11:32)`, `Tab/Practice → Г1 (11:151)`, `Tab/Profile → В1 (11:180)`.
- **Дорожка А (`5` реакций):** `А1` (`23:512`, `23:518`, `23:532` → `Б1`; `46:250` → `А2`), `А2` (`46:389` → `А3`; `46:355` `BACK`), `А3` (`18:372`, `18:377` → `Б1`; `18:352` `BACK`).
- **Дорожка Б (`20` реакций):** `Б1` (`11:42` → `Б2` + `2` таба), `Б2` (`11:93` → `Б3`, `18:335` → `Б2.1`, `11:79` → `Б2.2`), `Б2.1` (`46:528` `BACK`), `Б2.2` (`Stay in Quiz` `BACK`, `Exit Anyway` → `Б1`), `Б3` (`23:560` → `Б3.1`, `TrailingButton` → `Б3.2`, `23:537` → `Б2.2`), `Б3.1` (`144:598` → `Б4`, `TrailingButton` → `Б3.2`, `144:591` → `Б2.2`), `Б3.2` (`144:703` `BACK`), `Б3.3` (`Continue` → `Б4`, `TopAppBar` → `Б2.2`, `TrailingButton` → `Б3.2`), `Б4` (`11:146` `Save to Practice` → `П3.0` `176:43`, `11:142` `Next Lesson` → `Б1`, `11:130` `BACK`).
- **Дорожка Д (`11` реакций):** `П3.0` (`SaveToPracticeBtn` → `П3`, `BackToResultBtn` → `Б4`, `TopAppBar` `BACK`), `П3` (`OpenPracticeBtn` → `П4`, `TopAppBar` `BACK`), `П3.1` (`RetrySaveBtn` → `П3`, `BackToCoursesBtn` → `Б1`, `TopAppBar` `BACK`), `П4` (`StartPracticeBtn` → `Б2` `11:78` + `2` таба).
- **Дорожка В (`14` реакций):** `В1` (`TrailingButton` → `В2`, `11:195` → `А1` + `2` таба), `В2` (`46:435` `BACK`, `46:448 Subscription` → `В3`, `69:504` → `А1`), `В3` (`18:383` `BACK`, `18:395` → `В4`), `В4` (`46:403` `BACK`, `46:420` → `В4.1`), `В4.1` (`Start Learning` → `Б1`), `В4.2` (`Retry Payment` → `В4`, `Back to Plans` → `В3`, `TopAppBar` `BACK`).
- **Дорожка Г (`6` реакций):** `Г1` (`I46:313;45:70` → `Б1` + `2` таба), `Г2` (`46:496` → `Б1` + `2` таба).
