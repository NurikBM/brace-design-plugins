# Brace — Arrows & Flow Map Rules (`arrows.md`)

> Вынесено из Recipe 13 (`recipes.md`) как канонический справочник по раскладке секций и стрелок `CONNECTOR` в Figma (`X5s743ne0xaIgKKMMCRaTz`, `Templates` `1:37` и новые секции фич).

## Что делать с остальными переходами (FigJam vs Figma)

- **Переходы вперёд (`16` стрелок) и стикер-заметка `Легенда` живут на доске FigJam** ([FSnmPb83JJXK1OjSTTprmu](https://www.figma.com/board/FSnmPb83JJXK1OjSTTprmu)), а полный список всех `39` реакций прототипа — в [flows.md](flows.md). На доске FigJam вкладки `BottomTabBar`, возвраты `BACK`, `Sign Out / Выйти`, закрытие модалок и возвраты в `Б1` вынесены в стикер `Легенда`, чтобы стрелки не пересекались.
- **На странице Figma (`Templates` `1:37` или секции фичи) рисуются только `STRAIGHT`-стрелки с `0` пересечений по `absoluteBoundingBox`** (смежные слева направо `RIGHT → LEFT`, а также чистые коридорные переходы вроде `Б3.1 → Б4` через пустой 225 px просвет).
- **Шапка секции и заголовки дорожек:** собираются **только инстансами `Heading`** (`Level=H1` для шапки секции с описанием сверху слева, `Level=H2` для заголовка дорожки `Дорожка <буква> · <название>` над первым экраном дорожки), а не сырыми текстовыми слоями.
- **Формат имени фреймов экранов в новых секциях фич:** `<Раздел> / <код> · <название> · тёмная` (например, `Практика / П1 · Practice Empty · тёмная`).
- **Все остальные переходы** на канвасе Figma не тянутся длинными петлями через экраны, а фиксируются текстом:
  1. Дальние / ветвящиеся переходы и модалки — строкой `Далее: <подпись> → <код цели>` в `Meta` карточки-заметки `Card` под экраном.
  2. Повторяющиеся вкладки `BottomTabBar` и возвраты `BACK` — в одной общей карточке `Легенда` в левом верхнем углу секции (вне сетки экранов).

## Правила клонирования `CONNECTOR`

1. **`figma.createConnector()` недоступен в Figma Design Plugin API:** всегда клонируй готовый образец `CONNECTOR`, предварительно скопированный из FigJam на служебную страницу / вне рабочей секции (`102:495`, `102:496`, `127:148`). Если образца нет — скрипт обязан упасть с понятной ошибкой.
2. **Параметры каждой стрелки:** `connectorLineType = "STRAIGHT"`, `connectorStartStrokeCap = "NONE"`, `connectorEndStrokeCap = "ARROW_LINES"`, `strokeWeight = 4`.
3. **Цвет и текст:** обводка привязана к токену `accent/secondary` (читается и на фоне канваса, и на экранах), подпись (`a.text.characters`) сформулирована словами пользователя («Нажал «Continue»»), шрифт `Inter Regular 12`, заливка текста — `text/primary`, плашка `textBackground` — `bg/surface`.
4. **Имя слоя:** обязательно переименовывать клон в `Стрелка · <подпись>`.
5. **Одинаковые пары `источник → цель`:** объединяются в одну стрелку с общей подписью (например `Войти: GitHub / Google / Sign In (×3)`).
6. **Удаление экрана:** удаление фрейма удаляет привязанные коннекторы — сначала перевяжи `connectorStart` / `connectorEnd` на новый фрейм, затем удаляй старый.
7. **Критерий приёмки (`0` пересечений):** `findConnectorOverlaps(...)` обязан возвращать пустой список (не пересекает ни экраны, ни карточки-заметки, ни заголовки дорожек, ни легенду). Если мешает — переставляй экраны, а не гни стрелку.

## Запасной вариант (песочница или новый файл без `CONNECTOR`)

В пустых или тестовых файлах (например `ONxeQLa5r1EXiN5gSDHU6g`), где человек ещё не скопировал ни одного `CONNECTOR` из FigJam на служебную страницу, вместо клонирования `CONNECTOR` допускается запасной вариант с тем же критерием `0` пересечений и обязательной честной пометкой в отчёте («использованы запасные линии `Line`, не живые коннекторы»):
- горизонтальный `figma.createLine()` между правым краем источника и левым краем цели (`strokeWeight = 4`, `strokeCap = "ARROW_LINES"` на правом конце либо стрелочный наконечник через vector/caps), обводка привязана к `Theme / accent/secondary`,
- подпись перехода поверх центральной зоны стрелки через текстовый узел со стилем `Caption` и привязкой заливки к `Theme / text/primary`,
- имя слоя: `Стрелка (линия) · <подпись>`.

## Канонический скрипт (проверено в `X5s743ne0xaIgKKMMCRaTz`)

```js
const tpl = await figma.getNodeByIdAsync("1:37");
await figma.setCurrentPageAsync(tpl);

// 1. Find existing CONNECTOR template anywhere outside Templates (1:37)
let proto = null;
for (const p of figma.root.children) {
  if (p.id === tpl.id) continue;
  await p.loadAsync();
  proto = p.findOne(n => n.type === "CONNECTOR");
  if (proto) break;
}
if (!proto) {
  throw new Error("No CONNECTOR template found in file. Paste one CONNECTOR from FigJam outside Templates before running.");
}

// 2. Reaction classifier: "стрелка" | "Далее" | "легенда"
function classifyReaction(r, nodesById) {
  if (r.action === "BACK" || r.triggerType === "BottomTabBar") return "легенда";
  const src = nodesById.get(r.srcId);
  const dst = nodesById.get(r.dstId);
  if (!src || !dst) return "Далее";
  const sameRow = Math.abs(src.y - dst.y) < 10;
  const adjacentRight = Math.abs((dst.x - (src.x + src.width)) - 225) < 60;
  return (sameRow && adjacentRight) ? "стрелка" : "Далее";
}

// 3. Bounding-box overlap checker (must return 0 for all remaining arrows)
function findConnectorOverlaps(page, screenSet) {
  const boxesOverlap = (a, b) =>
    a && b && a.x < b.x + b.width && a.x + a.width > b.x && a.y < b.y + b.height && a.y + a.height > b.y;
  const obstacles = page.children.filter(
    c => screenSet.has(c.id) || c.name.startsWith("Аннотация") || c.name.startsWith("Легенда") || c.name.startsWith("Дорожка ")
  );
  const hits = [];
  for (const conn of page.children.filter(c => c.type === "CONNECTOR")) {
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

const accentSecondary = await figma.variables.importVariableByKeyAsync("1fbba309f8e71b5c4d1ec5ab63fdfd6d8ce716b4");
const bgSurface = await figma.variables.importVariableByKeyAsync("cdac37893dd562150830b5dc7bf95a5a05089ac7");
const textPrimary = await figma.variables.importVariableByKeyAsync("477b028c19aeda829e71bcc895bb3809968af2f9");

// 4. Clone STRAIGHT arrows for adjacent horizontal edges (1 arrow per unique pair)
const adjacentEdges = [
  { srcId: "11:15", dstId: "46:348", sm: "RIGHT", em: "LEFT", caption: "Нажал «Create account»" }
];
for (const e of adjacentEdges) {
  const conn = proto.clone();
  tpl.appendChild(conn);
  tpl.insertChild(0, conn);
  conn.name = "Стрелка · " + e.caption;
  conn.connectorLineType = "STRAIGHT";
  conn.connectorStartStrokeCap = "NONE";
  conn.connectorEndStrokeCap = "ARROW_LINES";
  conn.strokeWeight = 4;
  conn.strokes = [figma.variables.setBoundVariableForPaint({ type: "SOLID", color: { r: 1, g: 1, b: 1 } }, "color", accentSecondary)];
  conn.connectorStart = { endpointNodeId: e.srcId, magnet: e.sm };
  conn.connectorEnd = { endpointNodeId: e.dstId, magnet: e.em };
  await figma.loadFontAsync({ family: "Inter", style: "Regular" });
  conn.text.fontName = { family: "Inter", style: "Regular" };
  conn.text.fontSize = 12;
  conn.text.characters = e.caption;
  conn.text.fills = [figma.variables.setBoundVariableForPaint({ type: "SOLID", color: { r: 1, g: 1, b: 1 } }, "color", textPrimary)];
  conn.textBackground.fills = [figma.variables.setBoundVariableForPaint({ type: "SOLID", color: { r: 0, g: 0, b: 0 } }, "color", bgSurface)];
}

const overlaps = findConnectorOverlaps(tpl, new Set(["11:15", "46:348"]));
if (overlaps.length > 0) throw new Error("Connector overlaps detected: " + JSON.stringify(overlaps));
```
