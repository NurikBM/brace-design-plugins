# Study Reminders (Напоминания о серии занятий)

Версия 1 · 2026-12-18 · NurikBM (репетиция Фазы 4)

## Проблема

Студенты Brace прерывают учебную серию (streak) на курсе `Python Fundamentals` (`Lesson 4: Functions`, `75%`), потому что забывают вернуться к следующему уроку в течение дня и не имеют встроенного расписания напоминаний.

## Цель и метрика

Дать студенту возможность настроить персональное расписание напоминаний о занятиях на mobile и web, чтобы увеличить долю возвратов к уроку на следующий день (`ИИ-предположение, нужен апрув человека`).

## Решения

- **Кто пользуется и зачем:** авторизованный студент Brace (`Aliya Nurgalieva`), чтобы выбрать удобное время и дни занятий и не терять стрик.
- **Что делает фича:** показывает загрузку настроек, пустое состояние до первого включения, выбор частоты (`Every day` / `Weekdays`) и времени (`19:00`), подтверждение сохранения и обработку ошибки сохранения.
- **Лимиты:** максимум `1` активное расписание на аккаунт; время в локальном часовом поясе пользователя (`ИИ-предположение, нужен апрув человека`).
- **Выбранное направление (`product-brainstorming` + `grilling`):** опциональное расписание напоминаний из `Profile` / `Settings` (mobile push + web email/browser alerts) вместо агрессивных ночных уведомлений или платных «щитов заморозки».

## Платформы и темы

- Мобайл: `375×812` (проверка узкого экрана `320 px`)
- Веб: `1440×1024` (`WebHeader` + 12-колоночный `PageContainer`)
- Тема: только тёмная (`Dark`)
- Язык интерфейса: `EN`

## Флоу

### А · Study Reminders

1. Пользователь открывает `Study Reminders` из `Settings` (`В2`) или `Profile` (`В1`).
2. Пока загружаются текущие настройки, отображается `А2 · Reminders Loading` (`SkeletonBlock`).
3. Если расписание ещё не задано, система показывает `А1 · Reminders Empty` (`EmptyState`); пользователь нажимает «Enable Reminders».
4. На `А3 · Schedule Setup` пользователь включает тумблер, выбирает частоту (`Every day` / `Weekdays`), указывает время `19:00` и нажимает «Save Schedule».
5. Система проверяет сохранение (`Schedule saved?`): при успехе открывается `А4 · Schedule Saved`, при ошибке сети — `А5 · Save Error` с повторной отправкой.

## Экраны

| Код | Экран | Платформы | Когда показываем | Что на экране | Состояния |
|---|---|---|---|---|---|
| `А1` | `Reminders Empty` | mobile + web | opened Study Reminders before setup | `EmptyState` («No study reminders yet»), CTA `Enable Reminders` | `empty` |
| `А2` | `Reminders Loading` | mobile + web | tapped Study Reminders while loading | `Heading`, 2× `SkeletonBlock` (`120`, `80`) | `loading` |
| `А3` | `Schedule Setup` | mobile + web | tapped Enable Reminders on empty state | `Switch` (`Daily reminders`), `Option Card` (`Every day` / `Weekdays`), `Input` (`Reminder time 19:00`), `Button Primary` (`Save Schedule`) | `default` |
| `А4` | `Schedule Saved` | mobile + web | tapped Save Schedule and save succeeded | `Badge` (`Active`), `Card` (`Python Fundamentals` · `Daily at 19:00`), `Toast` (`Reminder saved`), `Button Primary` (`Back to Lesson`) | `success` |
| `А5` | `Save Error` | mobile + web | tapped Save Schedule and network failed | `Feedback Banner` (`Tone=Error`), `Input` (`Reminder time`), `Button Primary` (`Retry Save`), `Button Ghost` (`Cancel`) | `error` |

## Правила и ограничения

- По умолчанию напоминания выключены (`opt-in`), без автоматической подписки на ночные пуши.
- На каждом экране максимум `1` Primary CTA (`Rule 8`); все интерактивные цели `>= 44 px` (`Rule 4`, `WCAG 2.2 SC 2.5.8`).
- Точные частоты, лимит уведомлений в сутки и формулировка ошибки сервера (`А5`) вынесены в «Открытые вопросы».

## Открытые вопросы

| № | Вопрос | Кто решает |
|---|---|---|
| 1 | Допускается ли больше одного напоминания в день (утро + вечер)? | Продакт |
| 2 | Какой точный текст ошибки показывать на `А5` при недоступности push/email-шлюза? | Дизайн / Разработка |

## Схема

- FigJam: [Brace — Study Reminders Flow (Rehearsal)](https://www.figma.com/board/zkKnOTUNHkdoF5ZlCfbuNK)
- Локальный Mermaid: [flow.mmd](flow.mmd)
