# Brace — Prototype Flows (`v1.10.1`)

> **Статус (`X5s743ne0xaIgKKMMCRaTz`):**
> - **Кликабельный сквозной прототип — на странице `Templates` (`1:37`, полноразмерные экраны `1×`):** `24` уникальных экрана (`A1–A3`, `B1–B4`, `C: C1/C2/C2.1/C3`, `D1–D4.2`, `E1–E2`; `E3` в `Tests`), **`64`** реакции (`0` битых ссылок, `13` `BACK`), `12` `STRAIGHT`-стрелок (`0` пересечений), стартовые точки **`Core Flow (E2E)`** (`11:15`), **`Alt · Quiz Success`** (`177:723`), **`Alt · Save Error`** (`176:205`), **`Alt · Checkout Error`** (`177:832`).
> - **`Flow Map` (`178:47`) — статичная обзорная карта (`0` реакций, `flowStartingPoints: []`):** `24` миниатюры (`0.5×`), `32` `STRAIGHT`-стрелки (`7` стрелок ядра `accent/primary`, `25` нейтральных `border/strong`, `0` пересечений через экраны) + примечание `Карта без прототипа. Кликабельный путь: Templates → Present → Core Flow (E2E)`.
> - **Страница `Feature · Practice` удалена** после переноса экранов `C1`, `C2`, `C2.1`, `C3` (с сохранением Node ID) на `Templates` новой дорожкой **`C · Закрепление (ядро)`** под дорожкой `B`.
> - **FigJam:** общая карта [FSnmPb83JJXK1OjSTTprmu](https://www.figma.com/board/FSnmPb83JJXK1OjSTTprmu) (`29` фигур, `35` стрелок) и фича [zCJLKUXPAL8o1H6w0iG8Ms](https://www.figma.com/board/zCJLKUXPAL8o1H6w0iG8Ms) (`10` фигур, `10` стрелок).

## Сквозной путь ядра (`Templates` → `Present` → `Core Flow (E2E)`)

```text
A1 · 01 Login (11:15)
  ├── [Create account] ──▶ A2 · 10 Sign Up (46:348) ──▶ A3 · 08 Onboarding (18:351) ──▶ B1 · 02 Course List (11:32)
  └── [GitHub / Google / Sign In] ────────────────────────────────────────────────────▶ B1 · 02 Course List (11:32)
        ├── [Card: Python Fundamentals] ─▶ B2 · 03 Lesson (11:78)
        │                                    ├── [Start Quiz] ─▶ B3 · 04 Quiz (11:97)
        │                                    │                     └── [Submit Answer] ─▶ B3.1 · 16 Quiz Feedback (144:589)
        │                                    │                                               └── [Continue] ─▶ B4 · 05 Quiz Result (11:129)
        │                                    │                                                                 ├── [Next Lesson] ─────▶ B1 (11:32)
        │                                    │                                                                 └── [Save to Practice] ─▶ C1 (176:43)
        │                                    │                                                                                           │
        │                                    ◀── [Start Practice] ── C3 · Practice Active (176:136) ◀── [Open Practice] ── C2 · Saved (176:90) ◀┘
        ├── [Tab: Practice] ──▶ E1 · 06 Empty State (11:151) ──[Browse Courses]──▶ B1 (11:32)
        └── [Tab: Profile]  ──▶ D1 · 07 Profile (11:180) ──▶ D2 · 12 Settings (46:428) ──[Subscription]──▶ D3 · 09 Plans (18:382) ──▶ D4 (46:396) ──▶ D4.1 (177:785) ──▶ B1
```

## Альтернативные старты на `Templates` (`1:37`)

| Старт (`flowStartingPoints`) | Стартовый экран (`Node ID`) | Выход вперёд | Достижимо экранов (BFS) |
|---|---|---|---|
| `Core Flow (E2E)` | `A1 · 01 / Login` (`11:15`) | Вход → Каталог → Урок → Квиз → Разбор → Итог → `C1` → `C2` → `C3` → `B2` (+ `D1–D4.1`, `E1`) | `20` |
| `Alt · Quiz Success` | `B3.3 · 18 / Quiz Success` (`177:723`) | `Continue` → `B4 · 05 / Quiz Result` (`11:129`) | `21` |
| `Alt · Save Error` | `C2.1 · Lesson Save (Error)` (`176:205`) | `Retry Save` → `C2` (`176:90`), `Back to Courses` → `B1` (`11:32`) | `21` |
| `Alt · Checkout Error` | `D4.2 · 20 / Checkout Error` (`177:832`) | `Retry Payment` → `D4` (`46:396`), `Back to Plans` → `D3` (`18:382`) | `21` |

- **Недостижимый экран из любого старта (`1` из `24`):** `E2 · 14 / Skeleton` (`46:484`, переходное состояние загрузки сети; выход по клику `Content` / `Tab/Courses` → `B1` `11:32`).

## Сводка реакций на `Templates` (`64` реакции, `0` битых ссылок)

- **Навигация `BottomTabBar` (везде с табами: `B1`, `E1`, `D1`, `E2`, `C3`):** `Tab/Courses → B1 (11:32)`, `Tab/Practice → E1 (11:151)`, `Tab/Profile → D1 (11:180)`.
- **Дорожка A (`5` реакций):** `A1` (`23:512`, `23:518`, `23:532` → `B1`; `46:250` → `A2`), `A2` (`46:389` → `A3`; `46:355` `BACK`), `A3` (`18:372`, `18:377` → `B1`; `18:352` `BACK`).
- **Дорожка B (`20` реакций):** `B1` (`11:42` → `B2` + `2` таба), `B2` (`11:93` → `B3`, `18:335` → `B2.1`, `11:79` → `B2.2`), `B2.1` (`46:528` `BACK`), `B2.2` (`Stay in Quiz` `BACK`, `Exit Anyway` → `B1`), `B3` (`23:560` → `B3.1`, `TrailingButton` → `B3.2`, `23:537` → `B2.2`), `B3.1` (`144:598` → `B4`, `TrailingButton` → `B3.2`, `144:591` → `B2.2`), `B3.2` (`144:703` `BACK`), `B3.3` (`Continue` → `B4`, `TopAppBar` → `B2.2`, `TrailingButton` → `B3.2`), `B4` (`11:146` `Save to Practice` → `C1` `176:43`, `11:142` `Next Lesson` → `B1`, `11:130` `BACK`).
- **Дорожка C (`11` реакций):** `C1` (`SaveToPracticeBtn` → `C2`, `BackToResultBtn` → `B4`, `TopAppBar` `BACK`), `C2` (`OpenPracticeBtn` → `C3`, `TopAppBar` `BACK`), `C2.1` (`RetrySaveBtn` → `C2`, `BackToCoursesBtn` → `B1`, `TopAppBar` `BACK`), `C3` (`StartPracticeBtn` → `B2` `11:78` + `2` таба).
- **Дорожка D (`14` реакций):** `D1` (`TrailingButton` → `D2`, `11:195` → `A1` + `2` таба), `D2` (`46:435` `BACK`, `46:448 Subscription` → `D3`, `69:504` → `A1`), `D3` (`18:383` `BACK`, `18:395` → `D4`), `D4` (`46:403` `BACK`, `46:420` → `D4.1`), `D4.1` (`Start Learning` → `B1`), `D4.2` (`Retry Payment` → `D4`, `Back to Plans` → `D3`, `TopAppBar` `BACK`).
- **Дорожка E (`6` реакций):** `E1` (`I46:313;45:70` → `B1` + `2` таба), `E2` (`46:496` → `B1` + `2` таба).
