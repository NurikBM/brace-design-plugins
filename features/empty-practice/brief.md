# Пустое состояние вкладки Practice и первый сохранённый урок (`empty-practice`)

Версия 1 · 2026-12-10 · Brace Product & Design

## Проблема

Студент открывает вкладку `Practice`, когда ещё не сохранил ни одного урока. Сейчас на шаблоне `06 / Empty State` (`Г1`) кнопка ведёт без детального пути к сохранению урока и возврату в наполненный список `Practice`, из-за чего новый пользователь не понимает, как наполнить вкладку практикой.

## Цель и метрика

- Дать понятный замкнутый сценарий от пустого состояния `Practice` через выбор и сохранение урока обратно в активную вкладку `Practice` с первым сохранённым уроком.
- **Гипотеза метрики:** рост доли новых пользователей, переходящих с пустого экрана `Practice` к сохранению первого урока и старту практики `[ИИ-предположение, нужен апрув человека]`.

## Платформы и темы

- Платформа: Mobile `375×812` (обязательная проверка узкой ширины `320 px`)
- Тема: только тёмная (`Dark`)
- Язык интерфейса: `EN`

## Сценарии

### П · Практика (первый сохранённый урок)

1. Пользователь открывает вкладку `Practice` без сохранённых уроков (`П1 · Practice Empty`) и видит `EmptyState` с кнопкой `Browse Courses`.
2. Пользователь нажимает «Browse Courses» и попадает в каталог (`П2 · Course Catalog`), где выбирает урок Python (`Functions & Return`).
3. На экране урока (`П3 · Lesson Save`) пользователь сохраняет урок в практику (кнопка сохранения + подтверждающий `Toast` «Saved to Practice») и нажимает «Open Practice».
4. Во вкладке `Practice` (`П4 · Practice Active`) отображается `Badge` (`1 Saved`), карточка сохранённого урока и главная кнопка `Start Practice`.

## Экраны

| Код | Экран | Когда показываем | Что на экране | Состояния |
|---|---|---|---|---|
| `П1` | `Practice Empty` | Нажал вкладку `Practice` до сохранения уроков | `StatusBar`, `TopAppBar` (`Practice`), `EmptyState` (`Nothing saved yet`, CTA `Browse Courses`), `BottomTabBar (Practice)`, `HomeIndicator` | пусто (0 сохранённых) |
| `П2` | `Course Catalog` | Нажал «Browse Courses» на пустом экране | `StatusBar`, `TopAppBar` (`Courses`), `Heading (H2)`, список `CourseGroup` (`Card` Python + `ProgressBar`), `BottomTabBar (Courses)`, `HomeIndicator` | список курсов |
| `П3` | `Lesson Save` | Выбрал урок Python для изучения и сохранения | `StatusBar`, `TopAppBar`, `Heading (H1)` (`Functions & Return`), `Code Window`, `Button Secondary` (`Save to Practice`), `Toast` (`Saved to Practice`), `Button Primary` (`Open Practice`), `HomeIndicator` | урок сохранён (`Toast`) |
| `П4` | `Practice Active` | Нажал «Open Practice» после сохранения урока | `StatusBar`, `TopAppBar` (`Practice`), `Badge (Accent)` (`1 Saved`), `CourseGroup` (`Card` сохранённого урока + `ProgressBar`), `Button Primary` (`Start Practice`), `BottomTabBar (Practice)`, `HomeIndicator` | 1 сохранённый урок |

## Правила и ограничения

- Использовать только существующие 25 публичных компонентов и 19 иконок Lucide (`X5s743ne0xaIgKKMMCRaTz`): в системе нет отдельной иконки `Bookmark`, поэтому действие сохранения опирается на `Button Secondary` (`Action / Check` при сохранении) и `Toast`.
- На каждом экране сохраняется ровно одна главная кнопка `Primary`, отступы/цвета/типографика привязаны к переменным и текстовым стилям, макет проверяется на `375×812` и `320 px`.
- Все данные (название урока `Functions & Return`, `Python Basics`, прогресс `40%`) сквозные на экранах `П2`–`П4`.

## Открытые вопросы

| № | Вопрос | Кто решает |
|---|---|---|
| 1 | Какой целевой % переходов `П1 → П3 → П4` за первую сессию считаем успехом? | Продакт |
| 2 | Ограничено ли максимальное число уроков в сохранённом списке `Practice` на бесплатном тарифе? | Продакт / Бэкенд |
| 3 | Нужна ли отдельная иконка закладки (`Bookmark`) в библиотеке `Icons` для будущих версий? | Дизайн |

## Схема

- FigJam: [Brace Empty Practice Flow (П1-П4)](https://www.figma.com/board/zCJLKUXPAL8o1H6w0iG8Ms)
- Локальный Mermaid: [flow.mmd](flow.mmd)
