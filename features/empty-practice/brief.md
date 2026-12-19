# Пустое состояние вкладки Practice и закрепление после ошибки (`empty-practice`)

Версия 3 · 2026-12-12 · Brace Product & Design

## Ядро продукта

- **Формулировка ядра:** «Закрепление после ошибки»: `Quiz (B3)` → разбор ошибки (`B3.1`) → `Result (B4)` → `Save to Practice (C1 / C2)` → `Practice Active (C3)` → `Start Practice` → возврат в `Lesson (B2)` / `Quiz (B3)`.
- **Продуктовая метрика `[гипотеза, требует одобрения человека]`:** рост доли студентов, сохраняющих слабый урок после ошибки в квизе и возвращающихся к повторному прохождению из вкладки `Practice` (`C3 → B2/B3`).

## Проблема

Студент либо открывает пустую вкладку `Practice` (`E1 · 06 / Empty State`) и не понимает, как наполнить её уроками, либо допускает ошибку в квизе (`B3.1 / B4` по теме `return Statements`) и не имеет прямого замкнутого маршрута сохранения урока `Lesson 4: Functions` (`Python Fundamentals`) в практику и возврата к закреплению.

## Цель и метрика

- Убрать дубли экранов (`E1` объединён с `E1 · 06 / Empty State`, `B1` объединён с `B1 · 02 / Course List`) и замкнуть сквозной кликабельный цикл сохранения урока на одной странице `Templates` (`1:37`, дорожка `C · Закрепление (ядро)` в `X5s743ne0xaIgKKMMCRaTz`), включая состояния до сохранения (`C1`) и ошибки сохранения (`C2.1`). Статичная карта переходов — на `Flow Map` (`178:47`).
- **Гипотеза метрики `[гипотеза, требует одобрения человека]`:** рост доли студентов, переходящих с пустого состояния `E1` или итогов квиза `B4` к сохранению урока (`C1 → C2`) и повторному запуску практики (`C3 → B2/B3`).

## Платформы и темы

- Платформа: Mobile `375×812` (обязательная проверка узкой ширины `320 px`)
- Тема: только тёмная (`Dark`)
- Язык интерфейса: `EN`

## Сценарии

### C · Практика (ядро «Закрепление после ошибки»)

1. **Вход с пустой вкладки (`E1` → `B1`):** на `E1 · 06 / Empty State` (`Practice Empty`) студент нажимает `Browse Courses` и попадает в единый каталог `B1 · 02 / Course List` (`Python Fundamentals`, `Module 1 of 4`, `75% complete`).
2. **Вход с итога квиза (`B4`):** после ошибки в `B3.1 · 16 / Quiz Feedback` на `B4 · 05 / Quiz Result` студент нажимает `Save to Practice` и открывает `C1 · Lesson Save (Default)` по уроку `Lesson 4: Functions`.
3. **Сохранение (`C1` → решение системы):** при нажатии `Save to Practice`:
   - **Успех (`C2`):** кнопка сменяется на `Saved to Practice` (`Action / Check`), появляется `Toast` `Saved to Practice` и единственная Primary CTA `Open Practice`.
   - **Сбой (`C2.1`):** отображается `Feedback Banner (Error)` и кнопка `Retry Save` (+ `Back to Courses`).
4. **Возврат к практике (`C3` → `B2`/`B3`):** на `C3 · Practice Active` отображается `Badge (Accent)` `1 Saved`, карточка `Lesson 4: Functions` (`Python Fundamentals`, `75% complete`) и `Primary CTA` `Start Practice`, возвращающая студента в `B2 · 03 / Lesson` (и далее в `B3 · 04 / Quiz`).

## Экраны

| Код | Экран | Страница / Node ID (`X5s743ne0xaIgKKMMCRaTz`) | Когда показываем | Что на экране | Состояния |
|---|---|---|---|---|---|
| `E1` | `06 / Empty State` *(единственный `Practice Empty`)* | `Templates` (`11:151`) | Нажал вкладку `Practice` до сохранения уроков | `StatusBar`, `TopAppBar (Practice)`, `EmptyState` (`Nothing saved yet`, `Browse Courses`), `BottomTabBar (Practice)`, `HomeIndicator` | empty (`0` сохранённых) |
| `B1` | `02 / Course List` *(единый каталог вместо дубля `B1`)* | `Templates` (`11:32`) | Нажал `Browse Courses` или вкладку `Courses` | `StatusBar`, `TopAppBar (My Courses)`, `Badge (Active Track)`, `CourseGroup` (`Python Fundamentals`, `75% complete`), `BottomTabBar`, `HomeIndicator` | default (каталог) |
| `C1` | `Lesson Save (Default)` | `Templates` / `Дорожка C` (`176:43`) | Нажал `Save to Practice` на `B4` или выбрал урок из `B1` | `TopAppBar (Python Fundamentals)`, `Heading (Lesson 4: Functions)`, `Code Window (functions.py)`, `Button Primary (Save to Practice)`, `Button Ghost` | default (до сохранения) |
| `C2` | `Lesson Save (Saved)` | `Templates` / `Дорожка C` (`176:90`) | Нажал `Save to Practice` и система сохранила урок | `Heading`, `Code Window`, `Button Secondary (Saved to Practice)`, `Toast (Saved to Practice)`, `Button Primary (Open Practice)` | success (урок сохранён) |
| `C2.1` | `Lesson Save (Error)` | `Templates` / `Дорожка C` (`176:205`) | Сбой сети/сервера при сохранении урока | `Heading`, `Code Window`, `Feedback Banner (Error)`, `Button Primary (Retry Save)`, `Button Ghost (Back to Courses)` | error (ошибка сохранения; старт `Alt · Save Error`) |
| `C3` | `Practice Active` | `Templates` / `Дорожка C` (`176:136`) | Нажал `Open Practice` после сохранения урока | `TopAppBar (Practice)`, `Badge (1 Saved)`, `CourseGroup (Lesson 4: Functions, Review return statements, 75%)`, `Button Primary (Start Practice)`, `BottomTabBar (Practice)` | active (`1` сохранённый) |

## Правила и ограничения

- Использовать только существующие 25 публичных компонентов и 19 иконок Lucide (`X5s743ne0xaIgKKMMCRaTz`): в системе нет отдельной иконки `Bookmark`, поэтому состояние сохранения передаётся через `Button Secondary` (`Action / Check`) и `Toast`.
- Все данные сквозные: `Python Fundamentals`, `Lesson 4: Functions`, `functions.py`, `def greet(name: str) -> str:`, `Module 1 of 4`, `75% complete`.
- Старый отдельный файл продукта `ONxeQLa5r1EXiN5gSDHU6g` помечен как архив; экраны `C1`–`C3` перенесены с сохранением Node ID на `Templates` (`1:37`, дорожка `C`) в `X5s743ne0xaIgKKMMCRaTz` для работы сквозного прототипа `Core Flow (E2E)`.

## Открытые вопросы

| № | Вопрос | Кто решает |
|---|---|---|
| 1 | Какой целевой % переходов `B4 → C1 → C3 → B2` и `E1 → B1 → C1 → C3` за сессию считаем успехом? | Продакт |
| 2 | Ограничено ли максимальное число уроков в списке `Practice` на бесплатном тарифе? | Продакт / Бэкенд |
| 3 | Сколько автоматических повторов перед показом `C2.1 (Error)` и какой финальный текст ошибки утвердить? *(Текущий текст ошибки в `C2.1` помечен как гипотеза)* | Продакт / Бэкенд / Контент |
| 4 | Нужна ли отдельная иконка закладки (`Bookmark`) в будущей версии библиотеки `Icons`? | Дизайн |

## Схема

- FigJam (`empty-practice` + входы `E1`/`B4` и ромб сохранения): [Brace Empty Practice Flow](https://www.figma.com/board/zCJLKUXPAL8o1H6w0iG8Ms)
- Локальный Mermaid: [flow.mmd](flow.mmd)
