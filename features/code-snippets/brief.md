# Code Snippets Library (`code-snippets`)

Версия 1 · 2026-12-19 · Brace Exam Simulation (`v2.0.2`)

## Проблема

Студенты, проходящие `Python Fundamentals` (`Lesson 4: Functions`, концепт `return Statements`), часто хотят сохранить рабочие фрагменты кода из уроков и квизов, чтобы быстро просматривать и копировать их при повторении. Сейчас сохранённый урок виден только целиком в `Practice` (`C3`), а отдельной библиотеки коротких переиспользуемых сниппетов нет — приходится листать весь урок заново.

## Цель и метрика

Дать студенту быстрый доступ к сохранённым Python-сниппетам прямо из раздела `Practice`: сохранять из урока, искать/смотреть список, открывать код, копировать в один тап и безопасно удалять с подтверждением.

- **Метрика успеха:** рост доли повторных обращений к сохранённым сниппетам (`Copy Code` на `B1`) и завершение повторения `return Statements` в течение 7 дней после урока `[ИИ-предположение, нужен апрув человека]`.

## Решения

Итог симуляции **`product-brainstorming`** (дивергенция 6 подходов: авто-архив всех примеров, общие сниппеты с комьюнити, AI-рефакторинг в сниппетах, встроенный IDE-песочница, теговые закладки с заметками, **облегчённая личная библиотека сниппетов с копированием и удалением**) → выбрано последнее направление как быстрый MVP без раздувания навигации.

Итог симуляции **`grilling`** (все ветки дерева решений закрыты):

- **Роли и кто пользуется:** авторизованные студенты Brace внутри вкладки `Practice` (без отдельного пункта в `BottomTabBar`).
- **Что делает фича:** просмотр списка сниппетов (на вебе `DataTable` + поиск), просмотр кода в `Code Window`, копирование в буфер обмена (`Copy Code`), удаление через модалку подтверждения (`Delete Snippet Confirm`).
- **Лимиты и тарифы:** `Free` — до `50` сниппетов, `Pro` — без ограничений `[ИИ-предположение, нужен апрув человека]`; длина сниппета до `120` строк (подтвердить с бэкендом в открытых вопросах).
- **Все состояния закрыты отдельными экранами:** `loading` (`A1`), `empty` (`A2`), `default` (`A3`), `error` (`A4`), `detail` (`B1`), `modal confirm` (`B2`), `delete error` (`B3`).
- **Платформы:** полный паритет `mobile` (`375×812`, проверка `320 px`) и `web` (`1440×1024`, `WebHeader` + `PageContainer` 12 колонок + `WebSidebar` + `DataTable`).
- **Сквозные данные:** курс `Python Fundamentals` (`Module 1 of 4`, `75% complete`), урок `Lesson 4: Functions` (`functions.py`), концепт `return Statements` (плюс примеры `loops.py`, `dicts.py` для веб-таблицы).

## Платформы и темы

- Мобайл: `375×812` (проверка узкого экрана `320 px`)
- Веб: `1440×1024`
- Тема: только тёмная (`Dark`)
- Язык интерфейса: `EN`

## Флоу

### A · Browse Snippets

1. Пользователь открывает `Saved Snippets` внутри `Practice` → видит скелетон загрузки (`A1`).
2. Если сеть недоступна → видит ошибку загрузки (`A4`) с кнопкой `Retry`.
3. Если сниппетов ещё нет → видит пустое состояние (`A2`) с кнопкой `Save from Lesson`.
4. Если сниппеты есть → видит список (`A3`) со сниппетом `return Statements` (`functions.py`).

### B · Inspect and Manage

1. Пользователь нажимает на сниппет `return Statements` в списке → открывается карточка кода (`B1`) с `Copy Code` и `Delete`.
2. Пользователь нажимает `Delete` → открывается модальное подтверждение (`B2`) поверх размытого `B1` (`Cancel` / `Confirm Delete`).
3. Если удаление не удалось (оффлайн) → экран ошибки удаления (`B3`) с `Retry Delete` и `Back to Detail`.
4. При успешном удалении пользователь возвращается к обновлённому списку (`A3`).

## Экраны

| Код | Экран | Платформы | Когда показываем | Что на экране | Состояния |
|---|---|---|---|---|---|
| `A1` | `Snippets Loading` | mobile + web | tapped Saved Snippets in Practice | `TopAppBar`/`WebHeader`, `WebSidebar` (web), `SkeletonBlock` карточки списка и сводки | `loading` |
| `A2` | `Snippets Empty` | mobile + web | opened Saved Snippets with no saved items | `EmptyState` (`Save from Lesson`), `Card` с советами (web) | `empty` |
| `A3` | `Snippets List` | mobile + web | saved a snippet or opened Saved Snippets | `Input` поиск, `Badge` счётчик, список карточек (mobile) / `DataTable` `1280 px` (web) | `default` |
| `A4` | `Snippets Error` | mobile + web | tapped Saved Snippets while offline | `Feedback Banner (Error)`, `Retry` (`Primary`), `Back to Practice` (`Ghost`), советы (web) | `error` |
| `B1` | `Snippet Detail` | mobile + web | tapped return Statements snippet in list | `Code Window` (`functions.py`), `Badge`, метаданные, `Copy Code` (`Primary`), `Delete` (`Ghost`) | `default` |
| `B2` | `Delete Snippet Confirm` | mobile + web | tapped Delete in Snippet Detail | `BackgroundScreen` (`B1` clone) + `bg/overlay` + `ModalDialog` (`Cancel` / `Confirm Delete`) | `modal` |
| `B3` | `Delete Error` | mobile + web | tapped Confirm Delete while offline | `Feedback Banner (Error)`, краткая карточка сниппета, `Retry Delete` (`Primary`), `Back to Detail` (`Ghost`) | `error` |

## Правила и ограничения

- Строго латинские коды `A1–A4`, `B1–B3` без дыр; порядок по пути пользователя слева направо.
- Все экраны собираются только из опубликованных компонентов библиотеки `X5s743ne0xaIgKKMMCRaTz` (`keys.md`) и токенов `Theme` / `Spacing & Sizing` (`tokens.md`).
- Лимит `50` сниппетов на тарифе `Free` и неограниченное хранилище на `Pro` — гипотеза, требует подтверждения продакта.
- `Copy Code` показывает визуальное подтверждение (`Toast`) без перезагрузки экрана; удаление всегда требует явного шага `B2`.

## Открытые вопросы

| № | Вопрос | Кто решает |
|---|---|---|
| 1 | Финальный лимит количества сниппетов на `Free` (`50` vs `25`) и макс. число строк кода (`120` vs `200`) | Продакт / Разработка |
| 2 | Нужен ли оффлайн-кэш ранее открытых сниппетов (`read-only`) при потере сети | Разработка / Дизайн |
| 3 | Точный UX-текст ошибки удаления при таймауте (`B3`) | Продакт / UX-редактор |

## Схема

- FigJam: [Brace — Code Snippets Flow](https://www.figma.com/board/C48OiZiEXfR2yAk67lcKLM)
- Локальный Mermaid: [flow.mmd](flow.mmd)
