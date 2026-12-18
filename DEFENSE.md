# Пакет защиты проекта Brace (`DEFENSE.md`, `v2.0.1`)

## За 60 секунд

**Brace** — дизайн-система и плагин из четырёх скиллов (`product-brainstorming` → `grilling` → `idea-to-flow` → `brace-ds`) для школы программирования (`375×812` / `1440×1024`, тёмная тема, `EN`), собранные в **одном файле Figma** (`X5s743ne0xaIgKKMMCRaTz`).

- **Ядро продукта:** **«Закрепление после ошибки»** — `Quiz (Б3)` → разбор ошибки (`Б3.1`) → `Result (Б4)` → `Save to Practice (П3.0 / П3)` → `Practice Active (П4)` → `Start Practice` → возврат в `Lesson (Б2)` / `Quiz (Б3)`.
- **Метрика ядра `[гипотеза, требует одобрения человека]`:** рост доли студентов, которые после ошибки в квизе сохраняют слабый урок в `Practice` и возвращаются к повторному прохождению урока/квиза (`П4 → Б2/Б3`).
- **Сквозные данные:** курс `Python Fundamentals` (`Module 1 of 4`, `75% complete`), урок `Lesson 4: Functions` (`functions.py`), концепт на повторение `return Statements`.

Внутри единого файла `Brace Mobile` (`X5s743ne0xaIgKKMMCRaTz`):
- **29** публичных компонентов (**57** вариантов, включая веб-компоненты `WebHeader`, `PageContainer`, `WebSidebar` и `DataTable`) + **19** иконок Lucide ([keys.md](plugins/brace/skills/brace-ds/references/keys.md), [icons.md](plugins/brace/skills/brace-ds/references/icons.md)),
- **81** переменная (`Theme`, `Spacing & Sizing`, скрытые `Primitives`) и **8** текстовых стилей ([tokens.md](plugins/brace/skills/brace-ds/references/tokens.md)),
- **24** уникальных продуктовых экрана на **`Templates` (`1:37`)** (включая `Дорожка Д · Закрепление (ядро)`: `П3.0`, `П3`, `П3.1`, `П4`, `0` дублей: `Г1` = `Practice Empty`, `Б1` = единый каталог вместо `П2`; **`64`** реакции, **`0`** битых ссылок, **`12`** стрелок `STRAIGHT` с `0` пересечений) + **34** тест-фрейма (`Tests` `14:2`, включая `Test 34 / Check 320px & Long Text` `176:862`),
- **Единый сквозной прототип на `Templates` (`1:37` → Present → `Core Flow (E2E)`):** `11:15` (`А1`) + `3` альтернативных старта (`Alt · Quiz Success`, `Alt · Save Error`, `Alt · Checkout Error`), `20` экранов достижимы по основному потоку (`23/24` из всех стартов, `Г2` — состояние загрузки),
- **`Flow Map` (`178:47`):** статичная обзорная карта без прототипа (`0` реакций, `flowStartingPoints: []`), все `24` экрана миниатюрами (`0.5×`), `32` стрелки (`7` стрелок ядра `accent/primary`, `25` вспомогательных `border/strong`, `0` пересечений через экраны),
- **Матрицы, обоснование и WCAG 2.2:** [states-matrix.md](plugins/brace/skills/brace-ds/references/states-matrix.md) (`24 × 8` состояний), [components-matrix.md](plugins/brace/skills/brace-ds/references/components-matrix.md) (`29` компонентов), [accessibility.md](plugins/brace/skills/brace-ds/references/accessibility.md) (WCAG 2.2 AA), [rationale.md](plugins/brace/skills/brace-ds/references/rationale.md) (правила `SKILL.md` ↔ UX-законы ↔ WCAG 2.2).

## Сюжет защиты (как делалась работа)

1. **Единый источник правды и инвентаризация:** стартовали с 45 экранов веб-исходника (`S1yLTTLnRo0xlNJjWY6hxq`) и 54 экранов конкурентов (`Mimo`, `Codecademy Go`) на `References` (`109:648`), свели библиотеку строго к 25 публичным компонентам и 81 переменной.
2. **Связка четырёх скиллов от идеи к макету:** `product-brainstorming` и `grilling` исследуют задачу и согласуют решения по дереву вопросов, `idea-to-flow` формирует `brief.md` и схему FigJam (с овалами старт/конец и ромбами решений системы), а `brace-ds` строго по брифу и опубликованным ключам собирает экраны с проверкой `320 px`.
3. **Ответ на замечания преподавателя (`v1.10.0`):**
   - перенесли `П3.0`, `П3`, `П3.1`, `П4` с сохранением Node ID на `Templates` (`1:37`, дорожка `Д · Закрепление (ядро)`), удалив отдельную страницу `Feature · Practice` и дубли `П1=Г1`, `П2=Б1` (`Г3` перенесён в `Tests` `Test 34`); старый файл `ONxeQLa5r1EXiN5gSDHU6g` помечен `[Архив]`;
   - собрали сквозной кликабельный прототип **`Core Flow (E2E)`** и `3` старта **`Alt · *`** прямо на полноразмерных `1×` экранах `Templates`, оставив `Flow Map` (`178:47`) чистой статичной картой (`0` реакций);
   - закрыли состояния ядра и оплаты (`П3.0`, `П3.1`, `Б3.3`, `В4.1`, `В4.2`), привязали `Г2 Skeleton` к `Б1` и зафиксировали полную матрицу `24 × 8` в [states-matrix.md](plugins/brace/skills/brace-ds/references/states-matrix.md).
4. **Замок управления ([AGENTS.md](AGENTS.md) + [.githooks/pre-commit](.githooks/pre-commit)):** агент не может закоммитить изменения, пока человек не проверит новые пункты в [test-log.md](plugins/brace/skills/brace-ds/references/test-log.md) и не подтвердит релиз словом «подтверждаю».

## Демо за 3 минуты (сценарий защиты из 4 скиллов + мобайл/веб)

0. **Сквозной сценарий экзамена (4 скилла → mobile + web → UX-закон / WCAG 2.2):**
   - **Задание 1 (`/plugin` → `product-brainstorming` → `grilling`):** показываем `brace` `v2.0.1` (4 скилла: 2 чужих без правок `Apache-2.0`/`MIT` и 2 своих), дивергенцию `5+` идей → выбор направления → раунды `grilling` до закрытия ролей, лимитов и всех состояний (`empty`, `loading`, `error`).
   - **Задание 2 (`idea-to-flow`):** показываем `features/<feature>/brief.md` (`Решения`, `Платформы`, таблица латинских кодов `A1, A2, B1…`) и FigJam (`create_new_file` + `generate_diagram`: овалы, ромбы без кода, подписанные стрелки, сверка 1-в-1 через `validate.md`).
   - **Задание 3 (`brace-ds` + защита решения):** две `SECTION` — **`<Feature> — mobile`** (`375×812`, `320 px`) и **`<Feature> — web`** (`1440×1024`, `WebHeader` + `PageContainer` 12 колонок, `1280 px`), подписи `Heading` (`<код> · <название>`, `When:` на английском), заметки `Card` и клонированные `CONNECTOR` (`0` пересечений). Ответ по [rationale.md](plugins/brace/skills/brace-ds/references/rationale.md): **Rule 4** (`Button`/`WebHeader` `44–52 px` → **закон Фиттса** + **WCAG 2.2 SC 2.5.8** `>= 24 px`), **Rule 8** (`1` Primary CTA → **закон Хика** + **эффект фон Ресторфф**), **Rule 18** (`Card` + `ProgressBar` `4 px` → **закон близости**).

1. **`Cover` (`0:1`), `Flow Map` (`178:47`) и `Templates` (`1:37` → Present `Core Flow (E2E)`):** показываем формулировку ядра и обзорную статичную карту `Flow Map`, затем переходим в `Templates` и прокликиваем сквозной путь `А1 · 01 Login` → `А2 · Sign Up` / `А3 · Onboarding` → `Б1 · Course List` (`Python Fundamentals`, `75%`) → `Б2 · Lesson` (`Lesson 4: Functions`) → `Б3 · Quiz` → `Б3.1 · Quiz Feedback` → `Б4 · Quiz Result` (`return Statements [Review]`) → `Save to Practice` → `П3.0` → `П3` → `П4 · Practice Active` → `Start Practice` → возврат в `Б2 · 03 Lesson` (плюс старты `Alt · *` для `Б3.3`, `П3.1`, `В4.2`).
2. **`Templates` (`1:37`, дорожки `А`–`Г` + `Д · Закрепление`):** показываем новые экраны состояний (`П3.0`, `П3.1`, `Б3.3`, `В4.1`, `В4.2`), отсутствие дублей и единые сквозные данные.
3. **FigJam ([FSnmPb83JJXK1OjSTTprmu](https://www.figma.com/board/FSnmPb83JJXK1OjSTTprmu), [zCJLKUXPAL8o1H6w0iG8Ms](https://www.figma.com/board/zCJLKUXPAL8o1H6w0iG8Ms)) и матрицы ([states-matrix.md](plugins/brace/skills/brace-ds/references/states-matrix.md)):** показываем ромбы решений, овалы входа/выхода и правила `brace-ds`.

## Ограничения, о которых говорим честно

- **Figma Plugin API (`NAVIGATE` и `createConnector`):** `NAVIGATE` в Figma работает только внутри одной страницы — поэтому все `24` полноразмерных экрана собраны на **`Templates` (`1:37`)**, где работает единый `Core Flow (E2E)` и 3 старта `Alt · *`, а `Flow Map` (`178:47`) оставлена статичной картой без реакций. Коннекторы создаются только клонированием образцов `102:495`/`102:496`/`127:148`.
- **`0.5×` миниатюры на `Flow Map`:** метод `rescale(0.5)` масштабирует шрифты в миниатюрах (что в Figma отвязывает `textStyleId` на миниатюрах при `0` сырых заливках); на всех рабочих экранах `1×` (`Components`, `Templates`, `Feature · Practice`, `Tests`) `unstyledTexts = 0`.
- **Известный отступ `TopAppBar`:** `paddingTop/Bottom = 6 px` в базовом компоненте (`Components` без изменений по правилу не создавать новые токены); во всех новых слоях `0` сырых значений.
- **Тексты новых ошибок (`П3.1`, `В4.2`) и бизнес-лимиты:** помечены в брифах в разделе «Открытые вопросы» (не выдумывались как финальные продакт-правила).
- **Проверка людьми (`usability-notes.md`):** шаблон и 3 задачи готовы в [usability-notes.md](usability-notes.md), живые интервью не подделывались и ожидают проведения с участниками.

## 10 вероятных вопросов и ответы

1. **В чём суть продукта в одном предложении?** «Закрепление после ошибки»: студент разбирает ошибку в квизе (`Б3.1`/`Б4`), сохраняет проблемный урок в `Practice` (`П3.0` → `П3`) и запускает повторную практику (`П4` → `Б2`/`Б3`).
2. **Почему всё в одном файле `X5s743ne0xaIgKKMMCRaTz` и на одной странице `Templates`?** По замечанию о едином источнике правды и работе сквозного прототипа: `П3.0`–`П4` перенесены с сохранением ID на `Templates` (`Дорожка Д`), страница `Feature · Practice` удалена, а `ONxeQLa5r1EXiN5gSDHU6g` помечен архивом.
3. **Как убрали дубли `П1`/`Г1` и `П2`/`Б1`?** Оставили единственные `Г1 · 06 / Empty State` (`Practice Empty`) и `Б1 · 02 / Course List` (`Python Fundamentals`, `75%`), к которому также привязан `Г2 · 14 / Skeleton`.
4. **Зачем статичная страница `Flow Map` (`178:47`), если прототип на `Templates`?** На `Flow Map` все `24` экрана собраны в масштабе `0.5×` с `32` стрелками (`0` пересечений через экраны) и цветом ядра `accent/primary` для мгновенного обзора архитектуры, а кликабельное демо (`Core Flow (E2E)`) живёт на полноразмерных `1×` экранах `Templates`.
5. **Почему раньше прямые переходы прятались в «Далее:», а теперь нарисованы?** Правило `arrows.md` обновлено: `«Далее:»` допустим только как текстовый дубль в карточке `Templates`, но не как замена стрелки на `Flow Map`.
6. **Почему `Г3 Check 320px` убран с карты флоу?** Это регрессионный технический тест ширины, а не экран пользовательского сценария; он перенесён на страницу `Tests` (`Test 34 / Check 320px & Long Text`, `176:862`).
7. **Почему сделаны только 5 новых полных экранов, а не все 24 × 8 комбинаций?** По приоритету ядра: полными экранами закрыты критические состояния пути ядра и оплаты (`П3.0`, `П3.1`, `Б3.3`, `В4.1`, `В4.2`), а остальные клетки в [states-matrix.md](plugins/brace/skills/brace-ds/references/states-matrix.md) честно закрыты ссылками, `N/A` с причиной или открытыми вопросами.
8. **Не придумывали ли вы новые компоненты или токены под ошибки `П3.1` и `В4.2`?** Нет: использованы исключительно существующий `Feedback Banner (Tone=Error)` и `Input (State=Error)` из `25` публичных компонентов библиотеки.
9. **Где зафиксированы неизвестные лимиты, тексты ошибок и число автоповторов?** В таблицах «Открытые вопросы» брифов [features/empty-practice/brief.md](features/empty-practice/brief.md) и [features/quiz-feedback/brief.md](features/quiz-feedback/brief.md), а также в [states-matrix.md](plugins/brace/skills/brace-ds/references/states-matrix.md).
10. **Как гарантируется, что ИИ не закоммитит непроверенную работу?** Через [AGENTS.md](AGENTS.md) и `.githooks/pre-commit`: коммит технически блокируется до заполнения таблицы `## Проверка человеком` в [test-log.md](plugins/brace/skills/brace-ds/references/test-log.md) и команды `«подтверждаю»`.
