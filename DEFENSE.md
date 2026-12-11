# Пакет защиты проекта Brace (`DEFENSE.md`, `v1.9.1`)

## За 60 секунд

**Brace** — дизайн-система и набор из двух скиллов плагина (`brace-brainstorm` + `brace-ds`) для мобильной школы программирования (`375×812`, тёмная тема, `EN`). Система закрывает полный путь **от идеи и брифа фичи через блок-схему FigJam к готовым экранам и секциям в Figma** строго из библиотечных компонентов и токенов.

Внутри библиотеки `Brace Mobile` (`X5s743ne0xaIgKKMMCRaTz`, см. [keys.md](plugins/brace/skills/brace-ds/references/keys.md) и [SUBMISSION.md](SUBMISSION.md)):
- **25** публичных компонентов (**49** вариантов) + **19** иконок Lucide ([icons.md](plugins/brace/skills/brace-ds/references/icons.md)),
- **81** переменная (`Theme`, `Spacing & Sizing`, скрытые `Primitives`) и **8** текстовых стилей ([tokens.md](plugins/brace/skills/brace-ds/references/tokens.md)),
- **18** эталонных экранов (`Templates` `1:37`, **39** реакций прототипа, **8** смежных стрелок `STRAIGHT` с `0` пересечений) и **33** регрессионных фрейма (`Tests` `14:2`),
- **2** скилла (`brace-brainstorm` + `brace-ds`, **28** железных правил и **7** продуктовых правил), **2** фича-брифа (`features/quiz-feedback/`, `features/empty-practice/`) и **2** доски FigJam.

## Как делалась работа

- **Замок управления («агент делает, человек подтверждает»):** правила [AGENTS.md](AGENTS.md) и пре-коммит хук [.githooks/pre-commit](.githooks/pre-commit) технически блокируют любой `git commit`, пока в [test-log.md](plugins/brace/skills/brace-ds/references/test-log.md) остаются незаполненные строки ручной приёмки.
- **Референсы и апрувы:** на странице `References` (`109:648`) вписаны **54/54** экрана конкурентов (`Mimo`, `Codecademy Go`), разобранные в [benchmarks.md](plugins/brace/skills/brace-ds/references/benchmarks.md); топ-5 паттернов утверждены человеком `2026-12-10` и реализованы в `v1.6.0` (`Option Card Result`, `Feedback Banner`, `Cheat Sheet`, `3 KPI` в `Quiz Result`, блок доверия на оплате и навигация в `Settings`).
- **Независимые слепые прогоны и аудиты:** чистые субагенты без подсказок по `SKILL.md` собирали экраны в `ONxeQLa5r1EXiN5gSDHU6g` и `HLo5UGGt1xr4hHHYdbg0RG` (`0` сырых заливок, `0` нестилизованных текстов, `0` переполнений на `375` и `320 px`), включая сквозной прогон `empty-practice` (`17:453`, `58` инстансов, `0` detached).

## Демо за 3 минуты

1. **Прототип `Templates` (`X5s743ne0xaIgKKMMCRaTz`, `1:37` → Present `Flow 1`):** `01 / Login` (`11:15`) → `02 / Course List` (`11:32`) → `03 / Lesson` (`11:78`) → `04 / Quiz` (`11:97`, `Submit` в `Disabled`) → иконка книги → `17 / Cheat Sheet` (`144:642`) → `Close` (`BACK`) → `16 / Quiz Feedback` (`144:589`, `Option Card Error/Success` + `Feedback Banner`) → `05 / Quiz Result` (`11:129`) → `07 / Profile` (`11:180`) → шестерёнка → `12 / Settings` (`46:428`).
2. **Блок-схемы FigJam:** общая карта переходов вперёд + стикер «Легенда» ([FSnmPb83JJXK1OjSTTprmu](https://www.figma.com/board/FSnmPb83JJXK1OjSTTprmu)) и сценарий `empty-practice` ([zCJLKUXPAL8o1H6w0iG8Ms](https://www.figma.com/board/zCJLKUXPAL8o1H6w0iG8Ms)).
3. **Связка «Идея → Макет»:** бриф [features/empty-practice/brief.md](features/empty-practice/brief.md) → секция `П · Практика` в песочнице `ONxeQLa5r1EXiN5gSDHU6g` (`17:453`, [empty-practice-section.png](docs/preview/empty-practice-section.png)).

## Ограничения, о которых говорим сами

- **Figma Plugin API (`createConnector` и `OVERLAY`):** в Design-файлах нельзя программно создать коннектор с нуля (клон из вставленного образца `CONNECTOR`, см. [arrows.md](plugins/brace/skills/brace-ds/references/arrows.md)), а свойство `overlayPositionType` доступно только для чтения — поэтому модалки `13 / Exit Modal` и `17 / Cheat Sheet` открываются через `NAVIGATE` поверх фонового экрана с `bg/overlay` (на `17 / Cheat Sheet` кнопка `Close` использует `BACK`).
- **Известный отступ `TopAppBar`:** `paddingTop/Bottom = 6 px` внутри базового компонента не привязан к сетке `4 px` (`unboundSpacing`: `Components 62`, `Templates 36`, `Tests 48`); во всех новых слоях `0`.
- **Платформы и темы:** только мобильный экран `375×812` (проверка `320 px`) и только тёмная тема `Dark`; установка в Claude Code CLI документально описана, но не тестировалась автором наживую (проверено в Antigravity `agy plugin install`).
- **Доступность (`accessibility.md`):** из `229` текстовых узлов на `Templates` `227` проходят WCAG 2.1, `2` отклонения `3.48:1` — это неактивная кнопка `Button State=Disabled` (`text/disabled` на `bg/elevated`), освобождённая от порога стандартом WCAG 1.4.3; зоны нажатия `< 44×44 px`: `0` ([accessibility.md](plugins/brace/skills/brace-ds/references/accessibility.md)).
- **Проверка людьми (Usability):** в рамках текущей сдачи выполнены программный аудит (`accessibility.md`, `components-matrix.md`) и визуальная проверка всех секций по `get_screenshot`; готовый протокол с 3 заданиями для живых интервью со студентами оформлен в [usability-notes.md](usability-notes.md) для пост-релизной проверки.

## 10 вероятных вопросов и ответы

1. **Почему нельзя детачить компоненты, если не хватает свойства?** Детач рвёт связь с библиотекой `Brace Mobile` и ломает обновления; по `Rule 16` агент сообщает о нехватке и берёт ближайший компонент ([SKILL.md](plugins/brace/skills/brace-ds/SKILL.md)).
2. **Почему на `Templates` только 8 стрелок, если реакций 39?** Чтобы стрелки не шли через экраны (`0` пересечений): в Figma показаны только смежные горизонтальные переходы, остальные вынесены в «Далее:» и `Легенда`, а полные потоки живут в FigJam ([arrows.md](plugins/brace/skills/brace-ds/references/arrows.md), [flows.md](plugins/brace/skills/brace-ds/references/flows.md)).
3. **Зачем два отдельных скилла вместо одного?** `brace-brainstorm` отвечает за продуктовое мышление и схему без макетов, а `brace-ds` строго верстает по готовому брифу и не выдумывает продукт ([brace-brainstorm/SKILL.md](plugins/brace/skills/brace-brainstorm/SKILL.md)).
4. **Как гарантируется, что ИИ не закоммитит непроверенный макет?** Через [AGENTS.md](AGENTS.md) и пре-коммит хук [.githooks/pre-commit](.githooks/pre-commit), который блокирует `git commit` при пустой ячейке в [test-log.md](plugins/brace/skills/brace-ds/references/test-log.md).
5. **Откуда взялись изменения в `v1.6.0` (шпаргалка, разбор, KPI)?** Это топ-5 повторяющихся паттернов из 54 экранов `Mimo` и `Codecademy Go`, проверенных на `References` и подтверждённых человеком ([benchmarks.md](plugins/brace/skills/brace-ds/references/benchmarks.md)).
6. **Почему `Button Disabled` даёт контраст `3.48:1`?** Это пара `text/disabled / bg/elevated`; по WCAG 2.1 SC 1.4.3 неактивные контролы исключены из порога `4.5:1` ([accessibility.md](plugins/brace/skills/brace-ds/references/accessibility.md)).
7. **Как проверяется узкий экран `320 px`?** Через клонирование или ресайз до `320 px` и скан переполнения текста в `Recipe 12` плюс отдельный шаблон `Check / 320px & Long Text` (`11:212`, [recipes.md](plugins/brace/skills/brace-ds/references/recipes.md)).
8. **Почему в библиотеке 25 публичных компонентов, а `.Tab` запрещён?** Вспомогательный `.Tab` скрыт префиксом `.` от публикации, чтобы дизайнеры и агент использовали только `BottomTabBar` (`Rule 3`, [keys.md](plugins/brace/skills/brace-ds/references/keys.md)).
9. **Где хранится состояние компонента `Loading` и почему `Card` без `Disabled`?** `Loading` вынесен в универсальный `SkeletonBlock` (`80|120`), а пробелы состояний зафиксированы в [components-matrix.md](plugins/brace/skills/brace-ds/references/components-matrix.md).
10. **Что делать, если в новой пустой песочнице нет `CONNECTOR` или не импортируется токен?** Вставить 1 стрелку из FigJam на служебную страницу или применить запасной вектор из [arrows.md](plugins/brace/skills/brace-ds/references/arrows.md); по токенам свериться с `search_design_system` ([SKILL.md](plugins/brace/skills/brace-ds/SKILL.md)).
