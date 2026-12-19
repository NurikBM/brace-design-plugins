# Brace — Arrows & Flow Map Rules (`arrows.md`, `v1.10.1`)

> Канонический справочник по статичной карте `Flow Map` (`178:47`), кликабельной странице `Templates` (`1:37`, включая `Дорожка C · Закрепление (ядро)`) и раскладке стрелок `CONNECTOR` в `X5s743ne0xaIgKKMMCRaTz`.

## Главный принцип (`Flow Map` vs `Templates`)

1. **`«Далее:»` допустим ТОЛЬКО как текстовый дубль, а не замена стрелки.** Полная обзорная карта всех переходов живёт на статичной странице **`Flow Map`** (`178:47`, без реакций и без `flowStartingPoints`, с примечанием `Карта без прототипа. Кликабельный путь: Templates → Present → Core Flow (E2E)`) и в FigJam ([FSnmPb83JJXK1OjSTTprmu](https://www.figma.com/board/FSnmPb83JJXK1OjSTTprmu)): все `24` уникальных экрана показаны миниатюрами (`0.5×`), а все переходы нарисованы живыми клонированными `CONNECTOR`-стрелками с подписью действия пользователя и **`0` пересечений через экраны**.
2. **Кликабельный прототип — только на `Templates` (`1:37`):** поскольку Figma `NAVIGATE` работает в пределах одной страницы, все `24` полноразмерных экрана `1×` (включая `Дорожка C`: `C1`, `C2`, `C2.1`, `C3`) находятся на `Templates` (`1:37`) и связаны сквозным путём `Core Flow (E2E)` + стартами `Alt · *`.
3. **Выделение ядра на `Flow Map`:**
   - Стрелки ядра («Закрепление после ошибки»: `B2 → B3 → B3.1 → B4 → C1 → C2 → C3 → B2`) красятся токеном **`Theme / accent/primary`** (`strokeWeight = 6`).
   - Все вспомогательные стрелки вне ядра красятся нейтральным токеном **`Theme / border/strong`** (`strokeWeight = 2`).
4. **На `Templates` (`1:37`):** рисуются `12` коротких `STRAIGHT`-стрелок с `0` пересечений (`RIGHT → LEFT`), а `Далее:` в карточке-аннотации `Card` и общая `Легенда` лишь дублируют дальние/возвратные переходы.
5. **Шапка секции и заголовки дорожек:** собираются **только инстансами `Heading`** (`Level=H1` для шапки, `Level=H2` для заголовка дорожки `Дорожка <буква> · <название>`), никогда сырыми `TEXT`-слоями.
6. **Формат имени фреймов экранов фичи:** `<Раздел> / <код> · <название> · mobile` (например, `Практика / C1 · Lesson Save (Default) · mobile`).

## Правила клонирования `CONNECTOR`

1. **`figma.createConnector()` недоступен в Figma Design Plugin API:** всегда клонируй готовый образец `CONNECTOR` из `Components` (`102:495`, `102:496`, `127:148`). Если образца нет — скрипт обязан упасть с понятной ошибкой (`No CONNECTOR template found`).
2. **Параметры каждой стрелки:** `connectorLineType = "STRAIGHT"`, `connectorStartStrokeCap = "NONE"`, `connectorEndStrokeCap = "ARROW_LINES"`. **Для веток (например, `A5`) и переходов между дорожками (`A3 → B1`) используй только прямую вертикальную стрелку `BOTTOM → TOP` (дочерний экран строго в той же колонке под родителем) или горизонтальную `RIGHT → LEFT` в одном ряду — никаких диагоналей через колонки/ряды.**
3. **Защита `Caption ·` и заголовков `Дорожка <X>` от входящей `TOP`-стрелки:** у экрана с входящей `BOTTOM → TOP` стрелкой переноси `Caption · <код>` на правую сторону над `Note · <код>` (`x = sx + W + 32, y = sy`, `Note` ниже на `cap.height + 16`, суммарная высота `< H/2 - 24`). Заголовок следующей дорожки `Дорожка B` сдвигай в пустую колонку слева (вне столбца стрелки `A3 → B1`).
3. **Цвет и текст:** для `Flow Map` обводка ядра привязана к `Theme / accent/primary` (`strokeWeight = 6`), вне ядра — к `Theme / border/strong` (`strokeWeight = 2`); на `Templates` и в секциях фич — `Theme / accent/secondary` (`strokeWeight = 4`). Подпись (`a.text.characters`) формулируется **только действием пользователя** («tapped Enable Reminders», не системным состоянием вроде `no reminder set` или `state = paid`), шрифт **`Inter Regular 16`** (`>= 14 px`, чтобы читалось при масштабе `100%`), заливка текста — `Theme / text/primary`, плашка `textBackground` — `Theme / bg/surface`.
4. **Имя слоя:** `Ядро · <подпись>` для стрелок ядра и `Стрелка · <подпись>` для прочих переходов.
5. **Критерий приёмки (`0` пересечений):** `findConnectorOverlaps(...)` по `absoluteBoundingBox` обязан возвращать `[]` относительно всех не-конечных экранов (и аннотаций/заголовков в секциях). Если стрелка пересекает экран — перекомпонуйте экраны, а не прячьте переход в текст.

## Каноническая проверка пересечений (`findConnectorOverlaps`)

> Готовый скрипт сборки секции фичи (`SECTION`, дорожки, заголовки `Heading`, подписи `When:`, заметки `Card`) и клонирования стрелок из `102:495` вынесен в [recipes.md (Recipe 15)](recipes.md#15-build-feature-section-lanes-captions--cloned-connectors).

```js
function findConnectorOverlaps(scope, screenNodes) {
  const boxesOverlap = (a, b) =>
    a && b && a.x < b.x + b.width && a.x + a.width > b.x && a.y < b.y + b.height && a.y + a.height > b.y;
  const obstacles = (scope.children || []).filter(c =>
    screenNodes.some(s => s.id === c.id) ||
    c.name.startsWith("Аннотация") || c.name.startsWith("Note") ||
    c.name.startsWith("Caption ·") || c.name.startsWith("Дорожка ")
  );
  const hits = [];
  for (const conn of (scope.children || []).filter(c => c.type === "CONNECTOR")) {
    const s = conn.connectorStart?.endpointNodeId, e = conn.connectorEnd?.endpointNodeId;
    for (const obs of obstacles) {
      if (obs.id === s || obs.id === e) continue;
      if (boxesOverlap(conn.absoluteBoundingBox, obs.absoluteBoundingBox)) {
        hits.push({ conn: conn.name, obstacle: obs.name });
      }
    }
  }
  return hits;
}
```
