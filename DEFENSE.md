# Пакет защиты проекта Brace (`DEFENSE.md`, `v1.10.0`)

## За 60 секунд

**Brace** — дизайн-система и набор из двух скиллов плагина (`brace-brainstorm` + `brace-ds`) для мобильной школы программирования (`375×812`, тёмная тема, `EN`), собранные в **одном файле Figma** (`X5s743ne0xaIgKKMMCRaTz`).

- **Ядро продукта:** **«Закрепление после ошибки»** — `Quiz (Б3)` → разбор ошибки (`Б3.1`) → `Result (Б4)` → `Save to Practice (П3.0 / П3)` → `Practice Active (П4)` → `Start Practice` → возврат в `Lesson (Б2)` / `Quiz (Б3)`.
- **Метрика ядра `[гипотеза, требует одобрения человека]`:** рост доли студентов, которые после ошибки в квизе сохраняют слабый урок в `Practice` и возвращаются к повторному прохождению урока/квиза (`П4 → Б2/Б3`).
- **Сквозные данные:** курс `Python Fundamentals` (`Module 1 of 4`, `75% complete`), урок `Lesson 4: Functions` (`functions.py`), концепт на повторение `return Statements`.

Внутри единого файла `Brace Mobile` (`X5s743ne0xaIgKKMMCRaTz`):
- **25** публичных компонентов (**49** вариантов) + **19** иконок Lucide ([keys.md](plugins/brace/skills/brace-ds/references/keys.md), [icons.md](plugins/brace/skills/brace-ds/references/icons.md)),
- **81** переменная (`Theme`, `Spacing & Sizing`, скрытые `Primitives`) и **8** текстовых стилей ([tokens.md](plugins/brace/skills/brace-ds/references/tokens.md)),
- **24** уникальных продуктовых экрана (`20` на `Templates` `1:37` + `4` на `Feature · Practice` `176:35`, `0` дублей: `Г1` = `Practice Empty`, `Б1` = единый каталог вместо `П2`) + **34** тест-фрейма (`Tests` `14:2`, включая `Test 34 / Check 320px & Long Text` `176:862`),
- **`Flow Map` (`178:47`):** все `24` экрана миниатюрами (`0.5×`), `32` стрелки (`7` стрелок ядра `accent/primary`, `25` вспомогательных `border/strong`, `0` пересечений через экраны) и единый сквозной кликабельный прототип **`End-to-End Core Flow`**,
- **Матрицы и аудиты:** [states-matrix.md](plugins/brace/skills/brace-ds/references/states-matrix.md) (`24 × 8` состояний), [components-matrix.md](plugins/brace/skills/brace-ds/references/components-matrix.md), [accessibility.md](plugins/brace/skills/brace-ds/references/accessibility.md).

## Сюжет защиты (как делалась работа)

1. **Единый источник правды и инвентаризация:** стартовали с 45 экранов веб-исходника (`S1yLTTLnRo0xlNJjWY6hxq`) и 54 экранов конкурентов (`Mimo`, `Codecademy Go`) на `References` (`109:648`), свели библиотеку строго к 25 публичным компонентам и 81 переменной.
2. **Связка двух скиллов от идеи к макету:** `brace-brainstorm` формирует `brief.md` и схему FigJam (с овалами старт/конец и ромбами решений системы), а `brace-ds` строго по брифу и опубликованным ключам собирает экраны `375×812` с проверкой `320 px`.
3. **Ответ на замечания преподавателя (`v1.10.0`):**
   - перенесли `Feature · Practice` в единый файл `X5s743ne0xaIgKKMMCRaTz`, удалив дубли `П1=Г1`, `П2=Б1` и убрав `Г3` со схемы флоу в `Tests` (`Test 34`); старый файл `ONxeQLa5r1EXiN5gSDHU6g` помечен `[Архив]`;
   - построили страницу `Flow Map` (`178:47`) со всеми `24` миниатюрами, `32` стрелками (ядро `accent/primary`) и сквозным прототипом `End-to-End Core Flow`;
   - закрыли состояния ядра и оплаты (`П3.0`, `П3.1`, `Б3.3`, `В4.1`, `В4.2`), привязали `Г2 Skeleton` к `Б1` и зафиксировали полную матрицу `24 × 8` в [states-matrix.md](plugins/brace/skills/brace-ds/references/states-matrix.md).
4. **Замок управления ([AGENTS.md](AGENTS.md) + [.githooks/pre-commit](.githooks/pre-commit)):** агент не может закоммитить изменения, пока человек не проверит новые пункты в [test-log.md](plugins/brace/skills/brace-ds/references/test-log.md) и не подтвердит релиз словом «подтверждаю».

## Демо за 3 минуты

1. **`Cover` (`0:1`) и `Flow Map` (`178:47` → Present `End-to-End Core Flow`):** показываем формулировку ядра, переходим в кликабельный сквозной путь от `А1 · 01 Login` → `А3 · 08 Onboarding` → `Б1 · 02 Course List` (`Python Fundamentals`, `75%`) → `Б2 · 03 Lesson` (`Lesson 4: Functions`) → `Б3 · 04 Quiz` → `Б3.1 · 16 Quiz Feedback` → `Б4 · 05 Quiz Result` (`return Statements [Review]`) → `Save to Practice` → `П3.0` → `П3` → `П4 · Practice Active` → `Start Practice` → возврат в `Б2 · 03 Lesson`.
2. **`Feature · Practice` (`176:35`) и `Templates` (`1:37`):** показываем новые экраны состояний (`П3.0`, `П3.1`, `Б3.3`, `В4.1`, `В4.2`), отсутствие дублей и единые сквозные данные.
3. **FigJam ([FSnmPb83JJXK1OjSTTprmu](https://www.figma.com/board/FSnmPb83JJXK1OjSTTprmu), [zCJLKUXPAL8o1H6w0iG8Ms](https://www.figma.com/board/zCJLKUXPAL8o1H6w0iG8Ms)) и матрицы ([states-matrix.md](plugins/brace/skills/brace-ds/references/states-matrix.md)):** показываем ромбы решений, овалы входа/выхода и правила `brace-ds`.

## Ограничения, о которых говорим честно

- **Figma Plugin API (`NAVIGATE` и `createConnector`):** `NAVIGATE` в Figma работает только внутри одной страницы — поэтому сквозной 24-экранный прототип `End-to-End Core Flow` собран на `Flow Map`, а `Templates` и `Feature · Practice` держат локальные прототипы своих страниц. Коннекторы создаются только клонированием образцов `102:495`/`102:496`/`127:148`.
- **`0.5×` миниатюры на `Flow Map`:** метод `rescale(0.5)` масштабирует шрифты в миниатюрах (что в Figma отвязывает `textStyleId` на миниатюрах при `0` сырых заливках); на всех рабочих экранах `1×` (`Components`, `Templates`, `Feature · Practice`, `Tests`) `unstyledTexts = 0`.
- **Известный отступ `TopAppBar`:** `paddingTop/Bottom = 6 px` в базовом компоненте (`Components` без изменений по правилу не создавать новые токены); во всех новых слоях `0` сырых значений.
- **Тексты новых ошибок (`П3.1`, `В4.2`) и бизнес-лимиты:** помечены в брифах в разделе «Открытые вопросы» (не выдумывались как финальные продакт-правила).
- **Проверка людьми (`usability-notes.md`):** шаблон и 3 задачи готовы в [usability-notes.md](usability-notes.md), живые интервью не подделывались и ожидают проведения с участниками.

## 10 вероятных вопросов и ответы

1. **В чём суть продукта в одном предложении?** «Закрепление после ошибки»: студент разбирает ошибку в квизе (`Б3.1`/`Б4`), сохраняет проблемный урок в `Practice` (`П3.0` → `П3`) и запускает повторную практику (`П4` → `Б2`/`Б3`).
2. **Почему всё в одном файле `X5s743ne0xaIgKKMMCRaTz`, а не в двух?** По замечанию о едином источнике правды: `Feature · Practice` и `Flow Map` перенесены в основной файл, а `ONxeQLa5r1EXiN5gSDHU6g` помечен архивом.
3. **Как убрали дубли `П1`/`Г1` и `П2`/`Б1`?** Оставили единственные `Г1 · 06 / Empty State` (`Practice Empty`) и `Б1 · 02 / Course List` (`Python Fundamentals`, `75%`), к которому также привязан `Г2 · 14 / Skeleton`.
4. **Зачем отдельная страница `Flow Map`, если есть `Templates`?** На `Flow Map` все `24` экрана собраны в масштабе `0.5×` с `32` стрелками (`0` пересечений через экраны), цветом ядра `accent/primary` и единым прототипом без межстраничных разрывов.
5. **Почему раньше прямые переходы прятались в «Далее:», а теперь нарисованы?** Правило `arrows.md` обновлено: `«Далее:»` допустим только как текстовый дубль в карточке `Templates`, но не как замена стрелки на `Flow Map`.
6. **Почему `Г3 Check 320px` убран с карты флоу?** Это регрессионный технический тест ширины, а не экран пользовательского сценария; он перенесён на страницу `Tests` (`Test 34 / Check 320px & Long Text`, `176:862`).
7. **Почему сделаны только 5 новых полных экранов, а не все 24 × 8 комбинаций?** По приоритету ядра: полными экранами закрыты критические состояния пути ядра и оплаты (`П3.0`, `П3.1`, `Б3.3`, `В4.1`, `В4.2`), а остальные клетки в [states-matrix.md](plugins/brace/skills/brace-ds/references/states-matrix.md) честно закрыты ссылками, `N/A` с причиной или открытыми вопросами.
8. **Не придумывали ли вы новые компоненты или токены под ошибки `П3.1` и `В4.2`?** Нет: использованы исключительно существующий `Feedback Banner (Tone=Error)` и `Input (State=Error)` из `25` публичных компонентов библиотеки.
9. **Где зафиксированы неизвестные лимиты, тексты ошибок и число автоповторов?** В таблицах «Открытые вопросы» брифов [features/empty-practice/brief.md](features/empty-practice/brief.md) и [features/quiz-feedback/brief.md](features/quiz-feedback/brief.md), а также в [states-matrix.md](plugins/brace/skills/brace-ds/references/states-matrix.md).
10. **Как гарантируется, что ИИ не закоммитит непроверенную работу?** Через [AGENTS.md](AGENTS.md) и `.githooks/pre-commit`: коммит технически блокируется до заполнения таблицы `## Проверка человеком` в [test-log.md](plugins/brace/skills/brace-ds/references/test-log.md) и команды `«подтверждаю»`.
