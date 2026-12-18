# Study Reminders (Напоминания о серии занятий)

Версия 2 · 2026-12-18 · NurikBM (репетиция v2.0.1)

## Проблема

Студенты Brace прерывают учебную серию (streak) на курсе `Python Fundamentals` (`Lesson 4: Functions`, `75%`), потому что забывают вернуться к следующему уроку в течение дня и не имеют встроенного расписания напоминаний.

## Цель и метрика

Дать студенту возможность настроить персональное расписание напоминаний о занятиях на mobile и web, чтобы увеличить долю возвратов к уроку на следующий день (`ИИ-предположение, нужен апрув человека`).

## Решения

- **Кто пользуется и зачем:** авторизованный студент Brace (`Aliya Nurgalieva`), чтобы выбрать удобное время и дни занятий и не терять стрик.
- **Что делает фича:** пустое состояние до первого включения, настройка частоты (`Every day` / `Weekdays`) и времени (`19:00`), таблица/сводка сохранённых расписаний, загрузка при обновлении и экран ошибки сохранения.
- **Лимиты:** максимум `1` активное расписание на аккаунт; время в локальном часовом поясе пользователя (`ИИ-предположение, нужен апрув человека`).
- **Выбранное направление (`product-brainstorming` + `grilling`):** опциональное расписание напоминаний из `Profile` / `Settings` (mobile push + web email/browser alerts) вместо агрессивных ночных уведомлений или платных «щитов заморозки».

## Платформы и темы

- Мобайл: `375×812` (проверка узкого экрана `320 px`)
- Веб: `1440×1024` (`WebHeader` + `WebSidebar` + 12-колоночный `PageContainer` + `DataTable`)
- Тема: только тёмная (`Dark`)
- Язык интерфейса: `EN`

## Флоу

### A · Study Reminders

1. Пользователь открывает `Study Reminders` из `Settings` и видит `A1 · Reminders Empty` (`EmptyState`).
2. Пользователь нажимает «Enable Reminders» и переходит на `A2 · Schedule Setup` (`Switch`, `Option Card`, `Input` времени).
3. Пользователь нажимает «Save Schedule»; система проверяет сохранение (`Schedule saved?`): при успехе открывается `A3 · Schedule Saved` (на вебе со сводной таблицей `DataTable` и `WebSidebar`), при ошибке сети — `A5 · Save Error`.
4. На `A3 · Schedule Saved` пользователь может нажать «Refresh Schedule» (`A4 · Reminders Loading`, `SkeletonBlock`) или «Back to Lesson».

## Экраны

| Код | Экран | Платформы | Когда показываем | Что на экране | Состояния |
|---|---|---|---|---|---|
| `A1` | `Reminders Empty` | mobile + web | opened Study Reminders in Settings | `EmptyState` («No study reminders yet»), на вебе `WebSidebar` + `2`-col пояснение стрика, CTA `Enable Reminders` | `empty` |
| `A2` | `Schedule Setup` | mobile + web | tapped Enable Reminders | `Switch` (`Daily reminders`), `Option Card` (`Every day` / `Weekdays`), `Input` (`Reminder time 19:00`), на вебе `WebSidebar` + правая сводка курса с `Heatmap`, `Button Primary` (`Save Schedule`) | `default` |
| `A3` | `Schedule Saved` | mobile + web | tapped Save Schedule | `Badge` (`Active`), `Card` (`Daily at 19:00`), `Toast` (`Reminder saved`), на вебе `DataTable` расписаний со статусами, `Button Primary` (`Back to Lesson`) | `success` |
| `A4` | `Reminders Loading` | mobile + web | tapped Refresh Schedule | `Heading`, на вебе `WebSidebar` + 3-колоночный ряд `SkeletonBlock` (`120`, `120`, `80`) | `loading` |
| `A5` | `Save Error` | mobile + web | tapped Retry or failed Save Schedule | `Feedback Banner` (`Tone=Error`), `Input` (`Reminder time`), на вебе `WebSidebar` + карточка статуса шлюза, `Button Primary` (`Retry Save`), `Button Ghost` (`Cancel`) | `error` |

## Правила и ограничения

- По умолчанию напоминания выключены (`opt-in`), без автоматической подписки на ночные пуши.
- На каждом экране максимум `1` Primary CTA (`Rule 8`); все интерактивные цели `>= 44 px` (`Rule 4`, `WCAG 2.2 SC 2.5.8`).
- Точные частоты, лимит уведомлений в сутки и формулировка ошибки сервера (`A5`) вынесены в «Открытые вопросы».

## Открытые вопросы

| № | Вопрос | Кто решает |
|---|---|---|
| 1 | Допускается ли больше одного напоминания в день (утро + вечер)? | Продакт |
| 2 | Какой точный текст ошибки показывать на `A5` при недоступности push/email-шлюза? | Дизайн / Разработка |

## Схема

- FigJam: [Brace — Study Reminders Flow (Rehearsal)](https://www.figma.com/board/zkKnOTUNHkdoF5ZlCfbuNK)
- Локальный Mermaid: [flow.mmd](flow.mmd)
