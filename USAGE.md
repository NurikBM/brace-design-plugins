# Brace Design System — Designer Guide (`USAGE.md`, `v1.9.1`)

## 1. Установка

- **Antigravity CLI:**
  ```bash
  agy plugin install https://github.com/NurikBM/brace-design-plugins
  ```
- **Вручную (текущий воркспейс):** скопируйте `plugins/brace/skills/` (`brace-brainstorm/` и `brace-ds/`) в `.agents/skills/`.
- **Требование:** у вашего Figma-аккаунта должен быть доступ к опубликованной библиотеке **Brace Mobile** и файлу шаблонов (`X5s743ne0xaIgKKMMCRaTz`).

## 2. Как вызвать (связка двух скиллов по очереди)

В плагине живут два скилла: сперва продукт (`brace-brainstorm`), затем макеты (`brace-ds`):

1. **Шаг 1 — Брейншторм, бриф и схема FigJam (`/brace-brainstorm`):**
   > `/brace-brainstorm` Давай продумаем новую фичу `empty-practice` для мобильного Brace: пустое состояние вкладки Practice и сохранение первого урока. Задавай вопросы по одному, согласуй список экранов и запиши `features/empty-practice/brief.md` + схему FigJam.
   *(Агент проведёт рамку, предложит 5+ вариантов, дождётся вашего «ок» на коды экранов, создаст `brief.md` и доску FigJam.)*
2. **Шаг 2 — Секция и экраны в Figma (`/brace-ds`):**
   > `/brace-ds` Собери секцию с экранами и стрелками в файле `<fileKey>` строго по `features/empty-practice/brief.md` и схеме FigJam из раздела «Схема».

## 3. Три готовых промпта (для точечных задач `brace-ds`)

1. **Новый экран:**
   > `/brace-ds` Собери экран «Lesson Complete» (`375×812`) в новом Figma-файле: поздравление, заработанные XP, `ProgressBar` 100%, кнопка `Next Lesson` (`Primary lg`) и `Back to Courses` (`Ghost`). Ориентируйся на эталон `05 / Quiz Result` (`11:129`) и проверь на `320 px`.
2. **Правка экрана:**
   > `/brace-ds` В файле `<fileKey>` на экране `<nodeId>` выровняй ширину `AI Prompt Chip` по контенту (`FILL`), убери дублирующий текст прогресса и проверь переполнение текста.
3. **Проверка экрана на соответствие:**
   > `/brace-ds` Проверь экран `<nodeId>` в файле `<fileKey>` по правилам Brace: 0 сырых HEX/чисел, 0 текстовых слоёв без стиля, нет обрезания/выхода текста за контейнер, порядок `StatusBar` → `TopAppBar` → `Content` → `HomeIndicator`.

## 4. Что скилл умеет и чего не умеет

**Умеет:**
- Собирать мобильные экраны `375×812` (Dark theme) строго из 25 публичных компонентов и 19 иконок Lucide (`X5s743ne0xaIgKKMMCRaTz`), с привязкой к переменным `Theme` / `Spacing & Sizing` и текстовым стилям, по 28 железным правилам (включая чтение `brief.md` + FigJam и раскладку стрелок из `arrows.md`).
- Переопределять вложенные инстансы (`ModalDialog`, `EmptyState`, `Input` с `Helper` и иконкой), оборачивать `Card + ProgressBar` в `CourseGroup`, строить модалки поверх `BackgroundScreen` + `bg/overlay` и проводить аудит на `320 px` / overflow текста.

**Чего в системе нет (не делает):**
- Таблиц данных (`Data Table`) — заменяются `Card` или строками Auto Layout.
- Светлой темы (`Light`) и десктопных сайдбаров (`Header/App` 1440 px).
- Локальных одиночных блоков вроде `Card/Completion` (не вынесены в библиотеку).
- Создания новых вариантов/компонентов «с нуля» из сырых фреймов или детача инстансов (если компонента нет — агент сообщает, чего не хватает).

## 5. Как собрать переходы (Prototype)

Попросите агента связать экраны по карте [references/flows.md](plugins/brace/skills/brace-ds/references/flows.md) через `setReactionsAsync`:
- Переходы между экранами используют `actions: [{ type: "NODE", destinationId, navigation: "NAVIGATE", transition: { type: "SMART_ANIMATE", easing: { type: "EASE_OUT" }, duration: 0.25 } }]`.
- Кнопка назад в `TopAppBar` использует `{ type: "BACK" }`.
- Модалка строится поверх `BackgroundScreen` + `bg/overlay` и закрывается через `CLOSE` (или `BACK` при `NAVIGATE`).

## 6. Защита от преждевременного коммита

Включите локальный замок одной командой:

```powershell
git config core.hooksPath .githooks
```

Хук [.githooks/pre-commit](.githooks/pre-commit) (можно также подключить через `scripts/install-hooks.ps1` / `scripts/install-hooks.sh`) проверяет раздел `## Проверка человеком` в `plugins/brace/skills/brace-ds/references/test-log.md` и блокирует `git commit`, если осталась хотя бы одна строка с пустой колонкой `Проверено (да/нет)`. Для служебного коммита без проверки предусмотрено исключение `BRACE_ALLOW_UNCHECKED=1`.
