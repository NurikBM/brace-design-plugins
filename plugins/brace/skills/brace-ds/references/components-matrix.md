# Brace — Component Matrix (`Mobile + Web`)

Матрица всех **29** публичных компонентов библиотеки `Brace Mobile` (`X5s743ne0xaIgKKMMCRaTz`, страница `Components` `8:3`, `57` вариантов), обновлённая с учётом `Templates` (`1:37`, `24` экрана, дорожки `А–Д`), `Tests` (`14:2`, `34` тест-фрейма) и веб-слоя (`1440×1024`). Полная матрица экранных состояний (`Default / Loading / Empty / Error / Offline / Success / Disabled / Long text 320 px`) вынесена в [states-matrix.md](states-matrix.md).

| # | Компонент | Свойства варианта (`VARIANT` / props) | `Default` | `Disabled` | `Error` | `Selected` | `Loading` | Использование в продукте (`Templates`, `24` экрана) | Тестовые фреймы в `Tests` (`14:2`) |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `Button` | `Variant=Primary\|Secondary\|Ghost`, `Size=md\|lg`, `State=Default\|Pressed\|Disabled`, `Show Icon`, `Icon`, `Label` | да | да | нет | нет | нет | `17` экр. `А–Г` + `4` экр. `Д` (`П3.0`–`П4`) | `Test 01`, `02`, `05`–`07`, `09`, `10`, `12`, `13`, `15`, `18`–`20`, `27`, `28`, `30`, `32`–`34` |
| 2 | `Badge` | `Tone=Accent\|Success\|Warning\|Error`, `Label` | да (`Accent`) | нет | да (`Tone=Error`) | нет | нет | `02`, `05`, `09`, `13`, `19`, `П4` | `Test 01`, `05`, `20`, `27`, `32` |
| 3 | `Input` | `State=Default\|Focused\|Error\|Disabled`, `Label`, `Value`, `Show Helper`, `Helper`, `Show Trailing Icon`, `Trailing Icon` | да | да | да (`10`, `20`) | нет | нет | `01`, `07`, `10`, `11`, `20` | `Test 01`, `02`, `07`, `09`, `13`, `19`, `24` |
| 4 | `TopAppBar` | `Title`, `Show Back`, `Show Trailing Action`, `Trailing Icon` | да | нет | нет | нет | нет | Все `24` экрана (`Templates`) | `Test 01`–`04`, `06`–`19`, `23`, `29`–`34` |
| 5 | `Card` | `Title`, `Subtitle`, `Meta` | да | нет | нет | нет | нет | `11` экр. `Templates` + `П4` + аннотации | `Test 03`, `09`, `11`, `15`, `17`, `32`, `34` |
| 6 | `ProgressBar` | `Label`, `Complete` (`true\|false`) | да | нет | нет | нет | нет | `02`–`04`, `08`, `13`, `16`–`18`, `П4` | `Test 03`, `25` |
| 7 | `Checkbox` | `Checked=True\|False`, `Label` | да (`False`) | нет | нет | да (`Checked=True`) | нет | `10 / Sign Up` | `Test 07`, `13` |
| 8 | `Switch` | `On=True\|False`, `Label` | да (`False`) | нет | нет | да (`On=True`) | нет | `07 / Profile`, `12 / Settings` | `Test 10`, `33` |
| 9 | `Option Card` | `Selected=True\|False`, `Result=None\|Success\|Error`, `Title`, `Subtitle` | да (`False, None`) | нет | да (`Result=Error`) | да (`Selected=True`) | нет | `04`, `08`, `16`, `17`, `18` | `Test 12`, `16`, `29`, `31` |
| 10 | `AI Prompt Chip` | `Label` | да | нет | нет | нет | нет | `03`, `13`, `15` | `Test 11` |
| 11 | `Code Window` | `Filename`, `Code` | да | нет | нет | нет | нет | `03`, `13`, `15`, `П3.0`, `П3`, `П3.1` | `Test 11` |
| 12 | `Divider` | нет | да | нет | нет | нет | нет | `01`, `10` | `Test 07`, `10`, `13` |
| 13 | `Toast` | `Message` | да | нет | нет | нет | нет | `11 / Checkout`, `П3 / Lesson Save (Saved)` | `Test 09` |
| 14 | `Tabs/Toggle` | `Active=First\|Second`, `First`, `Second` | да (`First`) | нет | нет | да (`First\|Second`) | нет | `09 / Plans` | `Test 15` |
| 15 | `List item` | `Title`, `Subtitle`, `Show Chevron` | да | нет | нет | нет | нет | `12 / Settings`, `17 / Cheat Sheet` | `Test 14`, `33` |
| 16 | `Heatmap` | нет | да | нет | нет | нет | нет | `07 / Profile` | нет (покрыт на `07 / Profile`) |
| 17 | `BottomTabBar` | `Active=Courses\|Practice\|Profile` | да (`Courses`) | нет | нет | да (`Active`) | нет | `02`, `06`, `07`, `14`, `П4` | `Test 04`, `08`, `17`, `34` |
| 18 | `Heading` | `Level=H1\|H2`, `Title`, `Show Subtitle`, `Subtitle` | да (`H1`) | нет | нет | нет | нет | `01`, `03`, `08`, `13`, `17`, `19`, `П3.0`–`П3.1` + заголовки секций/дорожек | `Test 21` |
| 19 | `ModalDialog` | `Show Badge`, `Title`, `Body`, `Show Secondary` | да | нет | нет | нет | нет | `13 / Exit Modal` | `Test 05`, `20`, `27` |
| 20 | `SkeletonBlock` | `Height=80\|120` | нет | нет | нет | нет | да (`80\|120`) | `14 / Skeleton` (связан с `Б1`/`П2`) | `Test 08` |
| 21 | `EmptyState` | `Icon`, `Title`, `Body`, `Show Action` | да | нет | нет | нет | нет | `06 / Empty State` (`Г1`, единственный `Practice Empty`) | `Test 06`, `28` |
| 22 | `Avatar` | `Size=40\|64`, `Initials` | да (`40\|64`) | нет | нет | нет | нет | `07 / Profile` | `Test 22` |
| 23 | `StatusBar` | нет | да | нет | нет | нет | нет | Все экраны (`Templates`) | `Test 23`, `26`, `28`–`34` |
| 24 | `HomeIndicator` | нет | да | нет | нет | нет | нет | Все экраны (`Templates`) | `Test 23`, `26`, `28`–`34` |
| 25 | `Feedback Banner` | `Tone=Success\|Error`, `Title`, `Body` | да (`Success`: `18`) | нет | да (`Error`: `16`, `20`, `П3.1`) | нет | нет | `16 / Quiz Feedback`, `18 / Quiz Success`, `20 / Checkout Error`, `П3.1` | `Test 30`, `31` |
| 26 | `WebHeader` | `Active=Courses\|Practice\|Profile\|None`, `PlanBadge`, `UserAvatar` | да (`Courses`) | нет | нет | да (`Active`) | нет | Все экраны веба (`1440×1024` в секциях `<Фича> — web`) | Аудит `Components` `8:3` (`0` raw tokens) |
| 27 | `PageContainer` | — (`1440×952`, 12-col grid, `offset: 80`, `gutter: 24`, `maxWidth: 1280`) | да | нет | нет | нет | нет | Все экраны веба (`1440×1024` фоновая сетка-контейнер) | Аудит `Components` `8:3` (`0` raw tokens) |
| 28 | `WebSidebar` | `Active=Item1\|Item2\|Item3\|Item4`, `SectionTitle`, `Item1..Item4` | да (`Item1`) | нет | нет | да (`Active`) | нет | Вторичная навигация веба (`280 px` = 3 колонки) | Аудит `Components` `8:3` (`0` raw tokens) |
| 29 | `DataTable` | `Col1..Col4`, `R1C1..R3C3`, `Row1Badge..Row3Badge` | да | нет | нет | нет | нет | Табличные списки расписаний и истории на вебе (`1440×1024`) | Аудит `Components` `8:3` (`0` raw tokens) |

## Ограничения библиотеки (без новых компонентов/токенов)

1. **Состояния `Disabled`:** есть у `Button` и `Input`; отсутствуют у `Option Card`, `Checkbox`, `Switch`, `List item`, `Tabs/Toggle`, `AI Prompt Chip`.
2. **Состояния `Loading`:** вынесены в `SkeletonBlock`; встроенного спиннера в `Button`/`Card` нет.
3. **Иконка `Bookmark` и оффлайн-статус:** отдельной иконки закладки нет (в `П3` используется `Action / Check` + `Toast`); нет отдельного `Heatmap` в `Tests` (`14:2`).
4. **Несвязанные отступы и `ProgressBar`:** у `TopAppBar` (`9:133`) сохраняется `paddingTop/Bottom = 6 px` (`unboundSpacing`); у `ProgressBar` (`9:167`) ширина внутренней полосы `Fill` не вынесена в свойство.
