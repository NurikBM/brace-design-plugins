---
name: brace-ds
description: "v2.0.2 — Design system skill for Brace (coding school mobile 375x812 & web 1440x1024, Dark theme only, EN): flow to design, mobile and web, from brief and flowchart. Use when building, updating, or reviewing mobile or web screens and sections in Figma for Brace: школа программирования, вход, онбординг, дашборд, каталог курсов, урок, квиз, оплата, профиль, модалки, формы, пустые состояния."
---

# Brace — Mobile & Web Design System Skill (Flow to Design)

- **Figma System & Icons File Key:** `X5s743ne0xaIgKKMMCRaTz`
- **Source Web Reference File Key (Read-Only):** `S1yLTTLnRo0xlNJjWY6hxq`

## Железные правила

1. **Никаких сырых HEX и чисел:** всегда привязывай цвета, отступы и радиусы к переменным из `Theme` и `Spacing & Sizing`, потому что иначе ломается сетка 4 px и контраст (известное исключение базы: `TopAppBar` имеет фиксированный `paddingTop/Bottom = 6 px` — `unboundSpacing`: `Components 62`, `Templates 36`, `Tests 48`; компоненты не менять, во всех новых слоях `unboundSpacing = 0`).
2. **Не используй `Primitives` напрямую:** бери только семантические токены `Theme`, потому что `Primitives` скрыты от публикации.
3. **Не детачь компоненты и не используй `.`-компоненты / `Archive/sandbox`:** бери только публичные компоненты (запрещены `.Tab`, `.legacy/*` и всё из `Archive/sandbox`).
4. **Соблюдай тач-зону ≥ 44 px:** используй `Button` (`md` 44 px / `lg` 52 px), `Input` (48 px), `Checkbox`/`Switch`/`Tabs/Toggle` (44 px), `List item` (56 px) и `BottomTabBar` (48 px).
5. **Для mobile `375×812` всегда ставь `StatusBar` (47 px) сверху и `HomeIndicator` (34 px) снизу; для web `1440×1024` — `WebHeader` (72 px) + `PageContainer` (`1440×952`, 12 колонок, `max-width: 1280`) + при необходимости `WebSidebar` (`280 px`) и `DataTable` (`1280 px` / `FILL`):** на mobile исключение — модальные оверлеи (`bg/overlay`), а `BottomTabBar` и `HomeIndicator` не должны перекрываться. На web `StatusBar`, `HomeIndicator` и `BottomTabBar` не используются; контент строится в `2–3` колонки (без пустой нижней половины), `Heatmap` сопровождается подписями дней и текстовым статусом, а весь контент живёт поверх `PageContainer` (`ABSOLUTE` при `0, 72`) без детача.
6. **Используй `Heading`, `ModalDialog`, `EmptyState`, `SkeletonBlock` и `Avatar` вместо сырых конструкций:** не верстай заголовки, модалки, пустые состояния, скелетоны и аватары вручную.
7. **Всегда ставь `layoutSizingVertical = "HUG"` на `Heading`, `Card`, `TopAppBar`, `Code Window`, `Option Card`, `ModalDialog`, `EmptyState`:** длинный текст не должен обрезаться на `320 px`.
8. **Максимум 1 Primary CTA на экран:** для второстепенных действий бери `Secondary` или `Ghost`.
9. **Используй суффиксные ключи свойств и `await inst.getMainComponentAsync()` при вызове `setProperties`:** читай `componentPropertyDefinitions` через асинхронный `getMainComponentAsync()`, иначе API выбросит ошибку.
10. **Передавай иконку в `Button` и `Input` через `Show Icon=true` / `Show Trailing Icon=true` + instance swap:** иначе иконка останется скрытой.
11. **`ProgressBar` по умолчанию `accent/primary`, `Complete=true` → `status/success`:** не привязывай к прогрессу произвольные цвета и не оставляй висящих подписей между карточками.
12. **Для модального оверлея используй `bg/overlay` (`#0A0D11B8`):** не задавай прозрачность чёрного вручную.
13. **Выравнивай табличные строки через фиксированную ширину колонки и `FILL`:** в списках без Data Table задавай короткой левой колонке ширину `40 px`, а основной `FILL`.
14. **Используй нейтральные или вымышленные данные:** `student@brace.edu`, `Aliya Nurgalieva` — без реальных персональных данных.
15. **В `ModalDialog` и `EmptyState` меняй тексты кнопок и бейджа через вложенные инстансы (`findAll(n => n.type === "INSTANCE")` + `await getMainComponentAsync()`):** обращайся по имени слоя (`Badge`, `PrimaryButton`, `SecondaryButton`, `ActionButton`), так как `exposedInstances` может быть пустым на старых инстансах.
16. **Если нужного компонента, варианта или свойства нет (для mobile или web — вкл. `WebHeader`, `WebSidebar`, `PageContainer`, `DataTable`), не собирай его из фреймов и не детачь:** скажи, чего не хватает, и предложи ближайший существующий из `29` публичных компонентов библиотеки, потому что иначе макет расходится с дизайн-системой.
17. **В `Profile` группируй `Avatar (64)` + `Card` в `ProfileHeader` (`HORIZONTAL`, `space/md`), а `Heatmap` с подписью `This week` оборачивай в `WeeklyActivity` (`bg/surface`):** так профиль остаётся выровненным по ширине контента.
18. **Группируй `Card` и связанный `ProgressBar` в вертикальный контейнер с `space/xs`:** иначе при общем отступе `space/md` прогресс-бар визуально «висит» между двумя карточками.
19. **Строй модальный экран поверх реального экрана-фона:** подкладывай копию родительского экрана (`BackgroundScreen`) и слой `bg/overlay` (`#0A0D11B8`), а не пустой `bg/canvas`.
20. **Согласовывай заголовок `TopAppBar` с активной вкладкой `BottomTabBar`:** например, при `Active=Practice` заголовок экрана — `Practice`, а не `Saved`.
21. **На экране `Checkout` ставь промо-`Toast` выше основной CTA-кнопки и включай поля `Expiry` / `CVC`:** пользователь должен видеть скидку и полную форму карты до нажатия оплаты.
22. **При сборке многоэкранных сценариев привязывай переходы через `setReactionsAsync` (`actions: [...]`):** используй `SMART_ANIMATE` (`EASE_OUT`, `0.25s`) и `BACK` на `TopAppBar`.
23. **Задавай `layoutSizingHorizontal = "FILL"` для `AI Prompt Chip` и следи за длиной текста:** компонент имеет фиксированную ширину `180 px` по умолчанию, поэтому длинный текст (больше ~20 символов) выходит за границы; ставь `FILL` на экране и держи подсказку в одну короткую строку (иначе переноси подробный текст в `Card`).
24. **`Templates` (`1:37`) и `Flow Map` (`178:47`) — базовый раздел семестрового продукта, а любая новая фича получает две секции `SECTION` («`<Фича> — mobile`» и «`<Фича> — web`»):** все заголовки шапки (`Heading Level=H1`) и дорожек (`Heading Level=H2`) собираются **только инстансами `Heading`**, подписи экранов — `Heading` (`<код> · <название>` + `When: ...` на английском), заметки — `Card`, переходы — **только клонами `CONNECTOR`** (`102:495`/`102:496`/`127:148`, `findConnectorOverlaps` = `[]`, `«Далее:»` допустим лишь как текстовый дубль). На базовом `Templates` (`1:37`) живёт сквозной прототип `Core Flow (E2E)` и `Alt · *` (`0.5×` карта на `Flow Map` без реакций). Для новых фич используй единые сквозные данные (`Python Fundamentals`, `Lesson 4: Functions`, `75%`, `Aliya Nurgalieva`, `student@brace.edu`) и имена фреймов `<Раздел> / <код> · <название> · mobile|web`.
25. **Подкрепляй новые визуальные решения записью в `references/benchmarks.md` и апрувом человека:** ИИ не меняет шаблоны и не выбирает паттерны «по вкусу» без референса в `benchmarks.md` (`[ИИ-гипотеза, требует апрува]`) и явного «ок» от человека.
26. **В квизах используй `Option Card` (`Result=None|Success|Error`), `Feedback Banner` и `Button State=Disabled` до выбора:** на стартовом `04 / Quiz` кнопка `Submit` неактивна при невыбранном ответе; на `16 / Quiz Feedback` неверный выбор отмечается `Result=Error`, верный — `Result=Success`, а пояснение выводится через `Feedback Banner` над `Continue`.
27. **`Settings` всегда достижим из `Profile`, а рядом с CTA оплаты указывай снятие риска:** в `07 / Profile` включай `Show Trailing Action=true` с `Navigation / Settings` (`NAVIGATE -> 12 / Settings`), а на `Plans`/`Checkout` под кнопкой добавляй спокойную `Caption`-строку снятия риска без выдуманных цен и сроков.
28. **Перед сборкой экранов фичи читай `features/<фича>/brief.md` и схему в FigJam:** бери коды экранов, сценарии, `When:` (на английском) и подписи переходов из брифа и доски (`get_figjam` с `nodeId: "0:1"`, так как `get_metadata` не работает на FigJam). Если брифа или схемы нет — предложи сначала запустить цепочку `product-brainstorming` → `grilling` → `idea-to-flow` и не собирай секцию по одному названию фичи.

## Flow to design: секции, дорожки, стрелки

1. **Две секции `SECTION` на фичу:** всегда создавай настоящие узлы Figma `SECTION` — **`<Фича> — mobile`** (`375×812`) и **`<Фича> — web`** (`1440×1024`) с одинаковыми кодами, дорожками и переходами (экраны только одной платформы попадают только в свою секцию по колонке «Платформы» в `brief.md`).
2. **Порядок дорожек:** дорожки идут сверху вниз по пути пользователя; одна рамка (`subgraph`) схемы FigJam = одна дорожка.
3. **Внутри дорожки:** экраны идут слева направо по шагам в один ряд без переноса.
4. **Ветки и следующие дорожки:** ветка (например, `A5`) получает свой ряд строго под экраном, где она начинается (`col = parent.col, row = parent.row + 1`), и соединяется **прямой вертикальной стрелкой `BOTTOM → TOP`** (или `RIGHT → LEFT` в одном ряду — **без диагоналей через колонки/ряды**); следующая дорожка начинается под последним экраном предыдущей, её ряд сдвинут вправо, а переход рисуется вертикальной стрелкой `BOTTOM → TOP`.
5. **Сетка размещения:**
   - `mobile`: экран `375×812`, шаг колонок **`1100`**, шаг рядов **`самый высокий экран ряда + 600`**.
   - `web`: экран `1440×1024`, шаг колонок **`3400`**, шаг рядов **`1700`**.
6. **Только компоненты системы для подписей (сырые текстовые слои запрещены):**
   - **Шапка секции:** `Heading Level=H1` (`«<Фича> — mobile/web»` + строка описания) слева сверху при `x: 100, y: 40`.
   - **Заголовок дорожки:** `Heading Level=H2` (`«<Буква> · <Название>»`) над первым экраном дорожки на `190 px` выше экранов, шириной с экран. Если первый экран дорожки стоит прямо под входящей вертикальной стрелкой `BOTTOM → TOP` (например, `A3 → B1`), сдвигай заголовок дорожки в свободную соседнюю колонку слева (или выше), чтобы `findConnectorOverlaps` остался `[]`.
   - **Подпись экрана:** `Heading Level=H2` (`«<Код> · <Название>»` и подзаголовок `«When: <user action>»`) низом на `18 px` над экраном, ширина `480` (выравнивание по левому краю экрана). **Для экранов с входящей вертикальной стрелкой `TOP` ставь `Caption · <код>` справа сверху от экрана (`x = sx + W + 32, y = sy`), а `Note · <код>` сразу под ним (`y = sy + cap.height + 16`), проверяя `cap.height + 16 + note.height < H/2 - 24`.**
   - **Заметка:** `Card` (`Title` 18 px + `Subtitle` 16 px + `Meta` со стилем `Label` 14 px — чтобы читалось `>= 14 px` при масштабе `100%`) шириной `320 px`: в тёмной теме Brace ставь заметку справа сверху от экрана (`x = sx + W + 32, y = sy`), чтобы она лежала выше горизонтальной стрелки (`y = sy + H/2`) и не перекрывала нижнюю ветку `BOTTOM → TOP`; альтернативно — под экраном (`+32 px`, несколько стопкой с шагом `12 px`), если нет нижней ветки.
   - **Ловушки `use_figma` для обёрток и фильтров (выявлено в симуляции `v2.0.2`):** `figma.createAutoLayout()` создаёт непрозрачный белый фон (`#FFFFFF`) по умолчанию — **всегда сразу пиши `fills = []`** на каждой строке/колонке-обёртке, иначе падают `rawFills > 0` и контраст (`1.18:1` на тёмной теме). В строке поиска/фильтра с подписанным `Input` + `Button` ставь `counterAxisAlignItems = "MAX"`, чтобы кнопка стояла вровень с полем ввода. `DataTable` (`225:235`) безопаснее ставить на полные `1280 px` (до публикации `FILL` на `HeaderRow` в мастере).
7. **Язык `When:`, стрелок и сквозные данные (пример плохо/хорошо):**
   - Строку `When:` (у **всех** экранов, начиная с `A1`) и подписи стрелок пиши **только как действие пользователя на английском**, а не состояние системы:
     - *Плохо:* `When: no reminder is configured yet`, стрелка `no reminder set` или `state = paid`.
     - *Хорошо:* `When: opened Study Reminders in Settings`, стрелка `tapped Enable Reminders` / `tapped Save Schedule (yes)`.
   - Открытые вопросы на экраны не пиши (остаются в брифе). Данные сквозные (`Python Fundamentals`, `Lesson 4: Functions`, `75%`, `Aliya Nurgalieva`, `student@brace.edu`); заглушки вроде «Заголовок» запрещены.
   - На вебе (`1440×1024`) избегай пустой нижней половины: заполняй сетку `2–3` колонками (`WebSidebar` + форма/контекст/`DataTable`), а рядом с `Heatmap` ставь подписи дней (`Mon–Sun`) и текстовый статус серии.
8. **Имя фрейма и алфавит кодов:** `<Раздел> / <код> · <название> · mobile|web` (например, `Reminders / A1 · Reminders Empty · mobile`). Для всех новых фич используй строго **латинские** коды (`A1`, `A2`, `B1`, без кириллических `А`, `Б`, `П` и без смешения алфавитов; кириллица остаётся только на историческом `Templates`).
9. **Сначала раскладка — потом стрелки:** сначала поставь все экраны, заголовки и заметки, затем клонируй коннекторы ([Recipe 15](references/recipes.md#15-build-feature-section-lanes-captions--cloned-connectors)).
10. **Клонирование стрелок:** клонируй только готовый образец `CONNECTOR` (`102:495`, `102:496`, `127:148`); если образца нет в файле — скрипт падает с понятной ошибкой.
11. **Геометрия стрелки:** `RIGHT → LEFT` в одном ряду, `BOTTOM → TOP` при переходе в нижний ряд (никаких диагоналей); `connectorLineType = "STRAIGHT"`, `strokeWeight = 4`, `connectorStartStrokeCap = "NONE"`, `connectorEndStrokeCap = "ARROW_LINES"`, шрифт подписи **`16 px`** (`>= 14 px` для чтения при `100%`), видимый токен цвета (`accent/secondary` или `accent/primary` для ядра), имя слоя `Стрелка · <подпись>`.
12. **Запрет на пересечения:** стрелка никогда не проходит через экраны, заголовки и заметки (`findConnectorOverlaps` = `[]`). Если возникает диагональ через ряд — сначала переставь экраны. Удаление экрана удаляет привязанные стрелки, поэтому сначала перевяжи стрелки.
13. **Обязательный вход (`brief.md` + `get_figjam`):** перед сборкой читай `features/<фича>/brief.md` и схему FigJam; если их нет — остановись и попроси запустить `product-brainstorming` → `grilling` → `idea-to-flow`.
14. **Синхронизация правок:** добавил или удалил экран — перенумеруй коды без дыр в брифе, FigJam и секциях, поправь подписи `When:` и стрелки.
15. **Приёмка секций:** сними скриншот (`get_screenshot`) каждой секции `mobile` и `web` и проверь `0` пересечений стрелок, `0` наложений подписей, `0` сырых значений, `320 px` для mobile и 1-в-1 совпадение узлов схемы FigJam ↔ секций.

## Продуктовые правила (из UX Research)

1. **Никаких upsell-кнопок на экране урока:** экран `Lesson` сфокусирован на коде и квизе.
2. **OAuth выше формы входа:** на `Login` и `Sign Up` кнопки GitHub и Google стоят над Email/Password.
3. **Онбординг с прогрессом, «Назад» и «Пропустить»:** показывай `ProgressBar`, `Back` в `TopAppBar` и `Ghost` «Skip for now».
4. **SkeletonBlock вместо пустого экрана загрузки:** используй `SkeletonBlock` (`Height=80|120`).
5. **AI Prompt Chips на экране урока:** добавляй готовые чипы подсказок (`AI Prompt Chip`).
6. **Полная стоимость продления внутри карточки тарифа:** пиши цену продления и условия отмены прямо в `Card`.
7. **В квизах используй `Option Card`, а не `Button`:** варианты ответа содержат заголовок и пояснение.

## Каталог: что когда брать

| Задача | Компонент | Вариант по умолчанию |
|---|---|---|
| Главная кнопка | `Button` | `Variant=Primary, Size=lg, State=Default` |
| Второстепенное действие / OAuth | `Button` | `Variant=Secondary, Size=md, State=Default` |
| Заголовок экрана / секции | `Heading` | `Level=H1` (`Title`, `Show Subtitle`) |
| Поле ввода (и пароль с `Eye`) | `Input` | `State=Default` (`Helper`, `Show Trailing Icon`) |
| Выбор цели / ответа квиза | `Option Card` | `Selected=False, Result=None` (`Success|Error`, `Title`, `Subtitle`) |
| Шапка экрана / безопасные зоны | `TopAppBar` / `StatusBar` / `HomeIndicator` | `Show Back=true`, `Show Trailing Action=false` (`Trailing Icon`) / `47 px` / `34 px` |
| Нижняя навигация | `BottomTabBar` | `Active=Courses` (`Courses|Practice|Profile`) |
| Карточка курса / плана | `Card` | `Title`, `Subtitle`, `Meta` |
| Модалка / пустое состояние / загрузка | `ModalDialog` / `EmptyState` / `SkeletonBlock` | `Show Badge=true` / `Action / Search` (+ `ActionButton`) / `Height=120` |
| Разбор ответа квиза | `Feedback Banner` | `Tone=Success|Error` (`Title`, `Body`, ширина `FILL`) |
| Аватар / стрик | `Avatar` / `Heatmap` | `Size=64` (`Initials`) / 7 дней |
| Код / ИИ-чип | `Code Window` / `AI Prompt Chip` | `Body/Code` 14/24 / `Label` |
| Статус / прогресс | `Badge` / `ProgressBar` | `Tone=Accent` / `Complete=false` |
| Чекбокс / тумблер / тоггл / строка | `Checkbox` / `Switch` / `Tabs/Toggle` / `List item` | `Checked=False` / `On=True` / `First` / `Show Chevron=true` |
| Уведомление / разделитель | `Toast` / `Divider` | `Message` / `1 px border/default` |
| Шапка / контейнер веба (`1440×1024`) | `WebHeader` / `PageContainer` | `Active=Courses\|Practice\|Profile\|None` / 12 колонок, `max-width: 1280` |
| Боковая панель / таблица веба | `WebSidebar` / `DataTable` | `280 px` (`Active=Item1..Item4`) / `1280 px` (4 колонки, `Row1Badge..Row3Badge`) |

## Размеры

- Мобайл-экран: **375 × 812** (проверка на **320 px**). `StatusBar` = 47 px, `HomeIndicator` = 34 px.
- Веб-экран: **1440 × 1024** (`WebHeader` = 72 px + `PageContainer` = 952 px, 12 колонок, `offset: 80 px`, `gutter: 24 px`, `max-width: 1280 px`).
- Отступы: `space/lg` (**16 px**), `space/xl` (**24 px**), `space/2xl` (**32 px**). Радиусы: `sm` 8, `md` 12, `lg` 16, `full` 9999.
- Текстовые стили: `Display` (28/36), `H1` (24/32), `H2` (18/24), `H3` (16/24), `Body` (16/24), `Body/Code` (14/24), `Label` (14/20), `Caption` (12/16).

## Чего в системе нет

- Светлой темы (`Light`).
- Локальных одиночных блоков вроде `Card/Completion` (1 экран — остаётся локальным).

> Примечание: `WebHeader`, `PageContainer`, `WebSidebar` (`280 px`) и `DataTable` (`1280 px`) уже входят в `29` публичных компонентов библиотеки (для mobile `375×812` таблицы по-прежнему заменяются `Card` / `List item`).

## Порядок работы

1. Для новой фичи сначала прочитай `features/<фича>/brief.md` и доску FigJam (`get_figjam` по `Rule 28`); если брифа нет — предложи запустить `product-brainstorming` → `grilling` → `idea-to-flow`.
2. Открой `screens.md` и выбери ближайший эталон (для mobile и для web).
3. Сверь ключи в `keys.md`, `tokens.md`, `icons.md` и паттерны в `recipes.md` / `arrows.md` (если в песочнице прямой `import*ByKeyAsync` токена вроде `text/secondary` не сработал, проверь `search_design_system` и используй `text/primary`/`text/muted` либо встроенную иконку инстанса).
4. Собери две секции (`<Фича> — mobile` с экранами `375×812` и `<Фича> — web` с экранами `1440×1024`), подписи `Heading`, заметки `Card` и клонированные стрелки по разделу `Flow to design` и [Recipe 15](references/recipes.md#15-build-feature-section-lanes-captions--cloned-connectors); проверь на `320 px`, `0` сырых значений, `findConnectorOverlaps` = `[]` и сними скриншоты секций.

## Справочники

| Файл | Когда открывать |
|---|---|
| [references/keys.md](references/keys.md) | Перед вставкой любого компонента (`nodeId`, `key`, свойства `Label#...`) |
| [references/tokens.md](references/tokens.md) | При привязке цветов `Theme`, `Spacing & Sizing`, веб-сетки и текстовых стилей |
| [references/icons.md](references/icons.md) | Когда нужна иконка Lucide 24×24 (`nodeId` и `key`) |
| [references/screens.md](references/screens.md) | Перед созданием нового экрана — выбрать эталон (`Templates` + правила веба `1440×1024`) |
| [references/states-matrix.md](references/states-matrix.md) | Матрица `24 × 8` (экран × состояние: ссылки, `N/A`, открытые вопросы) |
| [references/recipes.md](references/recipes.md) | При написании JS-скриптов `use_figma` (вкл. `Recipe 15` сборки секций и стрелок) |
| [references/flows.md](references/flows.md) | Статичная карта `Flow Map` (`32` стрелки), кликабельный прототип `Templates` (`64` реакции, `Core Flow (E2E)`) |
| [references/arrows.md](references/arrows.md) | Правила `Flow Map`, клонирование `CONNECTOR` (`«Далее:»` только дубль), `0` пересечений |
| [references/accessibility.md](references/accessibility.md) | Аудит контраста и критериев WCAG 2.2 (`2.5.8`, `2.4.11`, `3.3.7`, `3.3.8`, `2.5.7`) |
| [references/rationale.md](references/rationale.md) | Обоснование правил раскладки через UX-законы и критерии WCAG 2.2 (для защиты) |
| [references/components-matrix.md](references/components-matrix.md) | Матрица `29` публичных компонентов (mobile + web) и сводка покрытия состояний |
| [references/benchmarks.md](references/benchmarks.md) | Скриншоты и паттерны конкурентов (`References` `109:648`), гипотезы для следующих версий |
| [references/test-log.md](references/test-log.md) | Для проверки истории багов и регрессионных тестов |
| [references/changelog.md](references/changelog.md) | Для сверки текущей версии и изменений |
