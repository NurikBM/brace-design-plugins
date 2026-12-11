# Brace — Component Matrix (`v1.9.1`)

Матрица всех **25** публичных компонентов библиотеки `Brace Mobile` (`X5s743ne0xaIgKKMMCRaTz`, страница `Components` `8:3`), подсчитанная программно по `Components`, `Templates` (`1:37`, `18` экранов) и `Tests` (`14:2`, `33` тест-фрейма). Пустые ячейки отмечены как `нет`.

| # | Компонент | Свойства варианта (`VARIANT` / props) | `Default` | `Disabled` | `Error` | `Selected` | `Loading` | Использование в `Templates` (`1:37`) | Тестовые фреймы в `Tests` (`14:2`) |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `Button` | `Variant=Primary\|Secondary\|Ghost`, `Size=md\|lg`, `State=Default\|Pressed\|Disabled`, `Show Icon`, `Icon`, `Label` | да | да | нет | нет | нет | `26` инст. / `15` экр. (`01`, `03`–`13`, `16`, `17`, `Check`) | `Test 01`, `02`, `05`–`07`, `09`, `10`, `12`, `13`, `15`, `18`–`20`, `27`, `28`, `30`, `32`, `33` |
| 2 | `Badge` | `Tone=Accent\|Success\|Warning\|Error`, `Label` | да (`Accent`) | нет | да (`Tone=Error`) | нет | нет | `7` инст. / `4` экр. (`02`, `05`, `09`, `13`) | `Test 01`, `05`, `20`, `27`, `32` |
| 3 | `Input` | `State=Default\|Focused\|Error\|Disabled`, `Label`, `Value`, `Show Helper`, `Helper`, `Show Trailing Icon`, `Trailing Icon` | да | да | да | нет | нет | `8` инст. / `4` экр. (`01`, `07`, `10`, `11`) | `Test 01`, `02`, `07`, `09`, `13`, `19`, `24` |
| 4 | `TopAppBar` | `Title`, `Show Back`, `Show Trailing Action`, `Trailing Icon` | да | нет | нет | нет | нет | `18` инст. / `18` экр. (все `18`) | `Test 01`–`04`, `06`–`19`, `23`, `29`–`33` |
| 5 | `Card` | `Title`, `Subtitle`, `Meta` | да | нет | нет | нет | нет | `11` инст. / `10` экр. (`02`, `04`, `05`, `07`, `09`, `11`, `15`–`17`, `Check`) | `Test 03`, `09`, `11`, `15`, `17`, `32` |
| 6 | `ProgressBar` | `Label`, `Complete` (`true\|false`) | да | нет | нет | нет | нет | `7` инст. / `7` экр. (`02`–`04`, `08`, `13`, `16`, `17`) | `Test 03`, `25` |
| 7 | `Checkbox` | `Checked=True\|False`, `Label` | да (`False`) | нет | нет | да (`Checked=True`) | нет | `1` инст. / `1` экр. (`10`) | `Test 07`, `13` |
| 8 | `Switch` | `On=True\|False`, `Label` | да (`False`) | нет | нет | да (`On=True`) | нет | `2` инст. / `2` экр. (`07`, `12`) | `Test 10`, `33` |
| 9 | `Option Card` | `Selected=True\|False`, `Result=None\|Success\|Error`, `Title`, `Subtitle` | да (`False, None`) | нет | да (`Result=Error`) | да (`Selected=True`) | нет | `12` инст. / `4` экр. (`04`, `08`, `16`, `17`) | `Test 12`, `16`, `29`, `31` |
| 10 | `AI Prompt Chip` | `Label` | да | нет | нет | нет | нет | `3` инст. / `3` экр. (`03`, `13`, `15`) | `Test 11` |
| 11 | `Code Window` | `Filename`, `Code` | да | нет | нет | нет | нет | `3` инст. / `3` экр. (`03`, `13`, `15`) | `Test 11` |
| 12 | `Divider` | нет | да | нет | нет | нет | нет | `2` инст. / `2` экр. (`01`, `10`) | `Test 07`, `10`, `13` |
| 13 | `Toast` | `Message` | да | нет | нет | нет | нет | `1` инст. / `1` экр. (`11`) | `Test 09` |
| 14 | `Tabs/Toggle` | `Active=First\|Second`, `First`, `Second` | да (`First`) | нет | нет | да (`First\|Second`) | нет | `1` инст. / `1` экр. (`09`) | `Test 15` |
| 15 | `List item` | `Title`, `Subtitle`, `Show Chevron` | да | нет | нет | нет | нет | `9` инст. / `2` экр. (`12`, `17`) | `Test 14`, `33` |
| 16 | `Heatmap` | нет | да | нет | нет | нет | нет | `1` инст. / `1` экр. (`07`) | нет |
| 17 | `BottomTabBar` | `Active=Courses\|Practice\|Profile` | да (`Courses`) | нет | нет | да (`Active`) | нет | `5` инст. / `5` экр. (`02`, `06`, `07`, `14`, `Check`) | `Test 04`, `08`, `17` |
| 18 | `Heading` | `Level=H1\|H2`, `Title`, `Show Subtitle`, `Subtitle` | да (`H1`) | нет | нет | нет | нет | `5` инст. / `5` экр. (`01`, `03`, `08`, `13`, `17`) | `Test 21` |
| 19 | `ModalDialog` | `Show Badge`, `Title`, `Body`, `Show Secondary` | да | нет | нет | нет | нет | `1` инст. / `1` экр. (`13`) | `Test 05`, `20`, `27` |
| 20 | `SkeletonBlock` | `Height=80\|120` | нет | нет | нет | нет | да (`80\|120`) | `3` инст. / `1` экр. (`14`) | `Test 08` |
| 21 | `EmptyState` | `Icon`, `Title`, `Body`, `Show Action` | да | нет | нет | нет | нет | `1` инст. / `1` экр. (`06`) | `Test 06`, `28` |
| 22 | `Avatar` | `Size=40\|64`, `Initials` | да (`40\|64`) | нет | нет | нет | нет | `1` инст. / `1` экр. (`07`) | `Test 22` |
| 23 | `StatusBar` | нет | да | нет | нет | нет | нет | `18` инст. / `18` экр. (все `18`) | `Test 23`, `26`, `28`–`33` |
| 24 | `HomeIndicator` | нет | да | нет | нет | нет | нет | `18` инст. / `18` экр. (все `18`) | `Test 23`, `26`, `28`–`33` |
| 25 | `Feedback Banner` | `Tone=Success\|Error`, `Title`, `Body` | да (`Success`) | нет | да (`Tone=Error`) | нет | нет | `1` инст. / `1` экр. (`16`) | `Test 30`, `31` |

## Выявленные пробелы

1. **Состояния `Disabled`:** есть только у `Button` и `Input`; отсутствуют у `Option Card`, `Checkbox`, `Switch`, `List item`, `Tabs/Toggle`, `AI Prompt Chip`.
2. **Состояния `Loading`:** вынесены в отдельный `SkeletonBlock`; встроенного `Loading` нет у `Button`, `Card`, `List item`.
3. **Тестовое покрытие в `Tests` (`14:2`):** у `Heatmap` (`23:462`) нет отдельного изолированного фрейма на странице `Tests` (проверяется на `07 / Profile`).
4. **Несвязанные отступы и свойства:** у `TopAppBar` (`9:133`) сохраняется фиксированный `paddingTop/Bottom = 6 px` (`unboundSpacing`); у `ProgressBar` (`9:167`) ширина внутренней полосы `Fill` не вынесена в свойство компонента.
