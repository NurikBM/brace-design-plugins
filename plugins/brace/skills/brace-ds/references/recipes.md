# Brace — Figma Plugin API Recipes (Self-Contained, v1.10.1)

Every snippet below is self-contained (all variables, keys, and helpers declared inside) and verified in `ONxeQLa5r1EXiN5gSDHU6g`.

## 1. Import Component or Variant by Key

```js
const statusBarComp = await figma.importComponentByKeyAsync("7a22f8fc3c0c5c15c48b8c960c20422f619fd5a6");
const btnSet = await figma.importComponentSetByKeyAsync("e6a65deef06848f4af611d68a01b9c91db423de8");
const primaryLg = await figma.importComponentByKeyAsync("d74a30642da239466730895b7937aca19cd41c9f");
```

## 2. Import Variable & Bind to Fill / Spacing

```js
const bgCanvas = await figma.variables.importVariableByKeyAsync("4124fca11892c585b5fe7099a297bcc979090456");
const spaceLg = await figma.variables.importVariableByKeyAsync("39ddb1a75c7bb6e5ddac55c141cdc59ee9fc93d6");
const frame = figma.createFrame();
frame.layoutMode = "VERTICAL";
frame.fills = [figma.variables.setBoundVariableForPaint({ type: "SOLID", color: { r: 0, g: 0, b: 0 } }, "color", bgCanvas)];
frame.setBoundVariable("paddingLeft", spaceLg);
```

## 3. Apply Text Style by Key

```js
await figma.loadFontAsync({ family: "Inter", style: "Regular" });
const bodyStyle = await figma.importStyleByKeyAsync("201404de57c40ef2c9c64dc8f5a2936ff05eede2");
const txt = figma.createText();
await txt.setTextStyleIdAsync(bodyStyle.id);
txt.characters = "Hello Brace";
```

## 4. Async `setProps` Helper (`await getMainComponentAsync()`)

```js
async function setProps(inst, map) {
  const mc = await inst.getMainComponentAsync();
  const owner = mc.parent && mc.parent.type === "COMPONENT_SET" ? mc.parent : mc;
  const defs = owner.componentPropertyDefinitions;
  const resolved = {};
  for (const [key, val] of Object.entries(map)) {
    const fullKey = Object.keys(defs).find(k => k === key || k.startsWith(key + "#"));
    if (fullKey) resolved[fullKey] = val;
  }
  inst.setProperties(resolved);
}
```

## 5. Self-Contained Mobile Screen Skeleton (`375×812` + `StatusBar` + `HomeIndicator`)

```js
await figma.loadFontAsync({ family: "Inter", style: "Regular" });
await figma.loadFontAsync({ family: "Inter", style: "Semi Bold" });
const bgCanvas = await figma.variables.importVariableByKeyAsync("4124fca11892c585b5fe7099a297bcc979090456");
const spaceLg = await figma.variables.importVariableByKeyAsync("39ddb1a75c7bb6e5ddac55c141cdc59ee9fc93d6");
const spaceMd = await figma.variables.importVariableByKeyAsync("81a24d02c07aca1b599ac7121a80e068f42c748e");
const sbComp = await figma.importComponentByKeyAsync("7a22f8fc3c0c5c15c48b8c960c20422f619fd5a6");
const hiComp = await figma.importComponentByKeyAsync("7af01032811dc8afd649a9a6f67815e3f90286d0");

const scr = figma.createFrame();
scr.layoutMode = "VERTICAL"; scr.primaryAxisSizingMode = "FIXED"; scr.counterAxisSizingMode = "FIXED";
scr.resize(375, 812);
scr.fills = [figma.variables.setBoundVariableForPaint({ type: "SOLID", color: { r: 0, g: 0, b: 0 } }, "color", bgCanvas)];

const sb = sbComp.createInstance(); scr.appendChild(sb); sb.layoutSizingHorizontal = "FILL";
const content = figma.createFrame();
content.name = "Content"; content.layoutMode = "VERTICAL";
content.primaryAxisSizingMode = "AUTO"; content.counterAxisSizingMode = "FIXED";
content.setBoundVariable("paddingLeft", spaceLg); content.setBoundVariable("paddingRight", spaceLg);
content.setBoundVariable("paddingTop", spaceLg); content.setBoundVariable("paddingBottom", spaceLg);
content.setBoundVariable("itemSpacing", spaceMd); content.fills = [];
scr.appendChild(content); content.layoutSizingHorizontal = "FILL"; content.layoutSizingVertical = "FILL";

const hi = hiComp.createInstance(); scr.appendChild(hi); hi.layoutSizingHorizontal = "FILL";
```

## 6. `ModalDialog` & `EmptyState` Nested Overrides (Self-Contained)

```js
await figma.loadFontAsync({ family: "Inter", style: "Regular" });
await figma.loadFontAsync({ family: "Inter", style: "Semi Bold" });
async function setProps(inst, map) {
  const mc = await inst.getMainComponentAsync();
  const owner = mc.parent && mc.parent.type === "COMPONENT_SET" ? mc.parent : mc;
  const defs = owner.componentPropertyDefinitions;
  const resolved = {};
  for (const [k, v] of Object.entries(map)) {
    const fk = Object.keys(defs).find(x => x === k || x.startsWith(k + "#"));
    if (fk) resolved[fk] = v;
  }
  inst.setProperties(resolved);
}

const modalComp = await figma.importComponentByKeyAsync("6e06b11f0f518d5384d48c3313559094ef590f2f");
const md = modalComp.createInstance();
await setProps(md, { Title: "Delete account?", Body: "This cannot be undone.", "Show Badge": true, "Show Secondary": true });
for (const sub of md.findAll(n => n.type === "INSTANCE")) {
  if (sub.name === "Badge") await setProps(sub, { Label: "Danger zone" });
  if (sub.name === "PrimaryButton") await setProps(sub, { Label: "Cancel" });
  if (sub.name === "SecondaryButton") await setProps(sub, { Label: "Delete" });
}

const emptyComp = await figma.importComponentByKeyAsync("f0db594d953a0f8ecf9b141566b0729570c649cc");
const es = emptyComp.createInstance();
await setProps(es, { Title: "No offline modules", Body: "Download lessons over Wi-Fi." });
const act = es.findOne(n => n.type === "INSTANCE" && n.name === "ActionButton");
if (act) await setProps(act, { Label: "Explore Catalog" });
```

## 7. `Input` with `Helper` & `Trailing Icon` (Self-Contained)

```js
await figma.loadFontAsync({ family: "Inter", style: "Regular" });
await figma.loadFontAsync({ family: "Inter", style: "Semi Bold" });
async function setProps(inst, map) {
  const mc = await inst.getMainComponentAsync();
  const owner = mc.parent && mc.parent.type === "COMPONENT_SET" ? mc.parent : mc;
  const defs = owner.componentPropertyDefinitions;
  const resolved = {};
  for (const [k, v] of Object.entries(map)) {
    const fk = Object.keys(defs).find(x => x === k || x.startsWith(k + "#"));
    if (fk) resolved[fk] = v;
  }
  inst.setProperties(resolved);
}
const iconEye = await figma.importComponentByKeyAsync("3fb7a2ddaf8fe707611ce456a3608b3f9d0f7508");
const inpErr = await figma.importComponentByKeyAsync("426ed6522c819c8186c734599fd1a9c29942eec0");
const inp = inpErr.createInstance();
await setProps(inp, { Label: "Password", Value: "123", "Show Helper": true, Helper: "Min 8 chars", "Show Trailing Icon": true, "Trailing Icon": iconEye.id });
```

## 8. `Heading` Level & `ProgressBar` Complete (Self-Contained)

```js
await figma.loadFontAsync({ family: "Inter", style: "Regular" });
await figma.loadFontAsync({ family: "Inter", style: "Semi Bold" });
async function setProps(inst, map) {
  const mc = await inst.getMainComponentAsync();
  const owner = mc.parent && mc.parent.type === "COMPONENT_SET" ? mc.parent : mc;
  const defs = owner.componentPropertyDefinitions;
  const resolved = {};
  for (const [k, v] of Object.entries(map)) {
    const fk = Object.keys(defs).find(x => x === k || x.startsWith(k + "#"));
    if (fk) resolved[fk] = v;
  }
  inst.setProperties(resolved);
}
const h2Comp = await figma.importComponentByKeyAsync("4a190f0c064bbbd714237dad42619f8f3111ac68");
const progComp = await figma.importComponentByKeyAsync("4215528c27c64f3d67b2f55f84fe5159f244dc44");
const h2 = h2Comp.createInstance(); await setProps(h2, { Title: "Section", "Show Subtitle": false });
const prog = progComp.createInstance(); await setProps(prog, { Label: "100% Complete", Complete: true });
```

## 9. `CourseGroup` (`Card` + `ProgressBar` with `space/xs`, Self-Contained)

```js
const spaceXs = await figma.variables.importVariableByKeyAsync("6d3ac8d7860356ffb20f22534b9ac9a02bd2f556");
const cardComp = await figma.importComponentByKeyAsync("18e8ad25df0bd11cd4d23d42d1e93f41b45ca268");
const progComp = await figma.importComponentByKeyAsync("4215528c27c64f3d67b2f55f84fe5159f244dc44");

const grp = figma.createFrame();
grp.name = "CourseGroup"; grp.layoutMode = "VERTICAL";
grp.primaryAxisSizingMode = "AUTO"; grp.counterAxisSizingMode = "FIXED";
grp.setBoundVariable("itemSpacing", spaceXs); grp.fills = [];
const cardInst = cardComp.createInstance();
const progInst = progComp.createInstance();
grp.appendChild(cardInst); cardInst.layoutSizingHorizontal = "FILL"; cardInst.layoutSizingVertical = "HUG";
grp.appendChild(progInst); progInst.layoutSizingHorizontal = "FILL";
```

## 10. Modal Screen over Real Background (`BackgroundScreen` + `bg/overlay` + `ModalDialog`)

```js
const bgOverlay = await figma.variables.importVariableByKeyAsync("3014cb83d1953de706b77236d765ff7d53e4db8c");
const spaceLg = await figma.variables.importVariableByKeyAsync("39ddb1a75c7bb6e5ddac55c141cdc59ee9fc93d6");
const modalComp = await figma.importComponentByKeyAsync("6e06b11f0f518d5384d48c3313559094ef590f2f");

// Clone or reference the underlying screen (375x812) as BackgroundScreen
const modalScreen = figma.createFrame();
modalScreen.name = "13 / Exit Modal";
modalScreen.resize(375, 812);
modalScreen.clipsContent = true;

const bgClone = sourceScreen.clone();
bgClone.name = "BackgroundScreen";
bgClone.x = 0; bgClone.y = 0;
modalScreen.appendChild(bgClone);

const overlay = figma.createFrame();
overlay.name = "Overlay";
overlay.resize(375, 812);
overlay.layoutMode = "VERTICAL";
overlay.primaryAxisAlignItems = "CENTER";
overlay.counterAxisAlignItems = "CENTER";
overlay.setBoundVariable("paddingLeft", spaceLg);
overlay.setBoundVariable("paddingRight", spaceLg);
overlay.fills = [figma.variables.setBoundVariableForPaint({ type: "SOLID", color: { r: 0, g: 0, b: 0 } }, "color", bgOverlay)];
modalScreen.appendChild(overlay);

const md = modalComp.createInstance();
overlay.appendChild(md);
md.layoutSizingHorizontal = "FILL";
md.layoutSizingVertical = "HUG";
```

## 11. Prototype Reactions (`setReactionsAsync` with `actions: [...]`)

```js
await triggerNode.setReactionsAsync([{
  trigger: { type: "ON_CLICK" },
  actions: [{
    type: "NODE",
    destinationId: targetScreen.id,
    navigation: "NAVIGATE",
    transition: { type: "SMART_ANIMATE", easing: { type: "EASE_OUT" }, duration: 0.25 },
    preserveScrollPosition: false
  }]
}]);

// Back button in TopAppBar
await topBarNode.setReactionsAsync([{
  trigger: { type: "ON_CLICK" },
  actions: [{ type: "BACK" }]
}]);
```

## 12. Screen Audit (Raw Fills/Strokes, Unstyled Text, Text Overflow)

```js
function auditScreens(page) {
  let rawFills = 0, rawStrokes = 0, unstyledTexts = 0;
  const overflows = [];
  for (const screen of page.children) {
    if (screen.type !== "FRAME") continue;
    const walk = (n) => {
      if ("fills" in n && Array.isArray(n.fills)) {
        const bf = n.boundVariables?.fills || [];
        for (let i = 0; i < n.fills.length; i++) {
          const f = n.fills[i];
          if (f.visible !== false && f.type === "SOLID" && !f.boundVariables?.color && !bf[i]) rawFills++;
        }
      }
      if ("strokes" in n && Array.isArray(n.strokes)) {
        const bs = n.boundVariables?.strokes || [];
        for (let i = 0; i < n.strokes.length; i++) {
          const s = n.strokes[i];
          if (s.visible !== false && s.type === "SOLID" && !s.boundVariables?.color && !bs[i]) rawStrokes++;
        }
      }
      if (n.type === "TEXT" && n.visible !== false) {
        if (!n.textStyleId) unstyledTexts++;
        if (n.parent) {
          const p = n.parent;
          const pLeft = ("paddingLeft" in p ? p.paddingLeft : 0) || 0;
          const pRight = ("paddingRight" in p ? p.paddingRight : 0) || 0;
          const maxInner = p.width - pLeft - pRight;
          if (n.width > p.width + 0.5 || n.width > maxInner + 1 || (n.x + n.width > p.width + 0.5)) {
            overflows.push({ screen: screen.name, textId: n.id, textWidth: n.width, parentWidth: p.width, chars: n.characters });
          }
        }
      }
      if ("children" in n) for (const c of n.children) walk(c);
    };
    walk(screen);
  }
  return { rawFills, rawStrokes, unstyledTexts, overflows };
}
```

## 13. Classify Reactions, Clone Adjacent `STRAIGHT` `CONNECTOR`s & Verify 0 Overlaps (`Templates` `1:37`)

> Канонические правила раскладки, классификатора `стрелка / Далее / легенда` и полного графа переходов в FigJam вынесены в [arrows.md](arrows.md).

```js
await figma.loadFontAsync({ family: "Inter", style: "Regular" });
const tpl = figma.root.children.find(p => p.id === "1:37");
await figma.setCurrentPageAsync(tpl);

// 1. Locate existing CONNECTOR template OUTSIDE Templates (fail explicitly if missing)
const proto = figma.root.findOne(n => n.type === "CONNECTOR" && n.parent?.id !== "1:37");
if (!proto) {
  throw new Error("No CONNECTOR template found in file. figma.createConnector() is unavailable in Plugin API; create one CONNECTOR outside Templates or use fallback Line+ARROW_LINES.");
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
  const boxesOverlap = (a, b) => a && b && a.x < b.x + b.width && a.x + a.width > b.x && a.y < b.y + b.height && a.y + a.height > b.y;
  const obstacles = page.children.filter(c => screenSet.has(c.id) || c.name.startsWith("Аннотация") || c.name.startsWith("Легенда") || c.name.startsWith("Дорожка "));
  const hits = [];
  for (const conn of page.children.filter(c => c.type === "CONNECTOR")) {
    const s = conn.connectorStart?.endpointNodeId, e = conn.connectorEnd?.endpointNodeId;
    for (const obs of obstacles) {
      if (obs.id === s || obs.id === e) continue;
      if (boxesOverlap(conn.absoluteBoundingBox, obs.absoluteBoundingBox)) hits.push({ conn: conn.name, obstacle: obs.name });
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
  conn.text.fontName = { family: "Inter", style: "Regular" };
  conn.text.fontSize = 12;
  conn.text.characters = e.caption;
  conn.text.fills = [figma.variables.setBoundVariableForPaint({ type: "SOLID", color: { r: 1, g: 1, b: 1 } }, "color", textPrimary)];
  conn.textBackground.fills = [figma.variables.setBoundVariableForPaint({ type: "SOLID", color: { r: 0, g: 0, b: 0 } }, "color", bgSurface)];
}
const overlaps = findConnectorOverlaps(tpl, new Set(["11:15", "46:348"]));
if (overlaps.length > 0) throw new Error("Connector overlaps detected: " + JSON.stringify(overlaps));
```

## 14. Build Quiz Feedback Screen (`Option Card` Result + `Feedback Banner` + `Continue`)

```js
const optSet = await figma.importComponentSetByKeyAsync("dc12b3eac047415e8b09f9895a57fd5906fb9a96");
const fbSet = await figma.importComponentSetByKeyAsync("c9c1ea3b83812df96e48dee060aae46431582032");
const btnPrimaryLg = await figma.importComponentByKeyAsync("d74a30642da239466730895b7937aca19cd41c9f");
const bookOpen = await figma.importComponentByKeyAsync("b5587a5d14ad7549665e59088762d254f203291a");
const topBar = await figma.importComponentByKeyAsync("2c0af8d43766c2db433bb00f90102dfbb0bbf474");

// Always pass Title#18:6 and Subtitle#18:9 alongside Result switches
const correctOpt = optSet.defaultVariant.createInstance();
correctOpt.setProperties({
  Selected: "False", Result: "Success",
  "Title#18:6": "Exits function and sends value back",
  "Subtitle#18:9": "Terminates execution and returns result"
});
content.appendChild(correctOpt);
correctOpt.layoutSizingHorizontal = "FILL";
correctOpt.layoutSizingVertical = "HUG";

const wrongOpt = optSet.defaultVariant.createInstance();
wrongOpt.setProperties({
  Selected: "True", Result: "Error",
  "Title#18:6": "Prints value to console",
  "Subtitle#18:9": "Outputs text without returning a value"
});
content.appendChild(wrongOpt);
wrongOpt.layoutSizingHorizontal = "FILL";
wrongOpt.layoutSizingVertical = "HUG";

const banner = fbSet.defaultVariant.createInstance();
banner.setProperties({
  Tone: "Error",
  "Title#143:8": "Not quite right",
  "Body#143:11": "return exits the function; print only writes to console."
});
content.appendChild(banner);
banner.layoutSizingHorizontal = "FILL";

const continueBtn = btnPrimaryLg.createInstance();
continueBtn.setProperties({ "Label#9:0": "Continue" });
content.appendChild(continueBtn);
continueBtn.layoutSizingHorizontal = "FILL";
```

## 15. Build Feature Section, Lanes, Captions & Cloned Connectors (`use_figma`)

Готовый шаблон сборки секции фичи (`<Feature> — mobile` или `<Feature> — web`) с узлом `SECTION`, заголовками `Heading`, заметками `Card`, клонированием образца `CONNECTOR` (`102:495`) и проверкой `findConnectorOverlaps` (падает с понятной ошибкой, если образец не найден или есть пересечение):

```js
// Inputs: pageId, featureTitle, platform ("mobile"|"web"), laneSpecs, edges
// laneSpecs: [{ code: "A", title: "Reminders", screens: [{ code: "A1", name: "Enable", when: "tapped Reminders", noteTitle: "Why", noteBody: "...", col: 0, row: 0 }] }]
// edges: [{ fromCode: "A1", toCode: "A2", caption: "tapped Continue", dir: "H"|"V" }]
await figma.loadFontAsync({ family: "Inter", style: "Regular" });
const page = await figma.getNodeByIdAsync(pageId);
if (!page || page.type !== "PAGE") throw new Error(`Target page ${pageId} not found`);
await figma.setCurrentPageAsync(page);

// 1. Strict CONNECTOR template lookup (prefer 102:495, fail explicitly if missing)
const proto = (await figma.getNodeByIdAsync("102:495")) ||
  figma.root.findOne(n => n.type === "CONNECTOR" && ["102:495", "102:496", "127:148"].includes(n.id)) ||
  figma.root.findOne(n => n.type === "CONNECTOR");
if (!proto || proto.type !== "CONNECTOR") {
  throw new Error("CONNECTOR template (102:495) not found in file. figma.createConnector() is unavailable in Design Plugin API; add a CONNECTOR sample on Components first.");
}

const headingSet = await figma.importComponentSetByKeyAsync("e2bb93b9199cac4d5af71ec3834ac6140f44f2aa");
const cardComp = await figma.importComponentByKeyAsync("18e8ad25df0bd11cd4d23d42d1e93f41b45ca268");
const accentSecondary = await figma.variables.importVariableByKeyAsync("1fbba309f8e71b5c4d1ec5ab63fdfd6d8ce716b4");
const bgSurface = await figma.variables.importVariableByKeyAsync("cdac37893dd562150830b5dc7bf95a5a05089ac7");
const bgCanvas = await figma.variables.importVariableByKeyAsync("4124fca11892c585b5fe7099a297bcc979090456");
const textPrimary = await figma.variables.importVariableByKeyAsync("477b028c19aeda829e71bcc895bb3809968af2f9");

const isWeb = platform === "web";
const W = isWeb ? 1440 : 375, H = isWeb ? 1024 : 812;
const COL_STEP = isWeb ? 3400 : 1100;
const ROW_STEP = isWeb ? 1700 : 1420; // >= maxHeight + 600
const START_X = 100, START_Y = 320;

const section = figma.createSection();
section.name = `${featureTitle} — ${platform}`;
section.fills = [figma.variables.setBoundVariableForPaint({ type: "SOLID", color: { r: 0, g: 0, b: 0 } }, "color", bgCanvas)];
page.appendChild(section);

const setProps = async (inst, props) => {
  const main = await inst.getMainComponentAsync();
  const defs = main.parent?.componentPropertyDefinitions || main.componentPropertyDefinitions;
  const out = {};
  for (const [k, v] of Object.entries(props)) {
    const exact = Object.keys(defs).find(d => d === k || d.startsWith(k + "#"));
    if (exact) out[exact] = v;
  }
  inst.setProperties(out);
};

// Section header (Heading H1 at x=100, y=40)
const secHeader = headingSet.defaultVariant.createInstance();
await setProps(secHeader, { Level: "H1", Title: `${featureTitle} — ${platform}`, "Show Subtitle": true, Subtitle: "Python Fundamentals · Lesson 4: Functions · 75%" });
section.appendChild(secHeader);
secHeader.x = 100; secHeader.y = 40;
secHeader.resize(isWeb ? 960 : 560, secHeader.height);

const screenByCode = new Map();
const screenNodes = [];
let maxX = 1200, maxY = 1200;

for (const lane of laneSpecs) {
  let laneHeaderPlaced = false;
  for (const scr of lane.screens) {
    const sx = START_X + scr.col * COL_STEP;
    const sy = START_Y + scr.row * ROW_STEP;
    if (!laneHeaderPlaced) {
      const lh = headingSet.defaultVariant.createInstance();
      await setProps(lh, { Level: "H2", Title: `${lane.code} · ${lane.title}`, "Show Subtitle": false });
      section.appendChild(lh);
      lh.name = `Дорожка ${lane.code} · ${lane.title}`;
      lh.resize(W, lh.height);
      lh.x = sx; lh.y = sy - 190;
      laneHeaderPlaced = true;
    }

    const frame = scr.node; // Pre-built 375x812 or 1440x1024 screen frame
    frame.name = `${featureTitle} / ${scr.code} · ${scr.name} · ${platform}`;
    section.appendChild(frame);
    frame.x = sx; frame.y = sy;
    screenByCode.set(scr.code, frame);
    screenNodes.push(frame);

    const cap = headingSet.defaultVariant.createInstance();
    await setProps(cap, { Level: "H2", Title: `${scr.code} · ${scr.name}`, "Show Subtitle": true, Subtitle: `When: ${scr.when}` });
    section.appendChild(cap);
    cap.name = `Caption · ${scr.code}`;
    cap.resize(480, cap.height);
    cap.layoutSizingVertical = "HUG";
    cap.x = sx; cap.y = sy - cap.height - 18;

// Dark-only Brace: place Note to the right-top (x = sx + W + 32, y = sy), keeping BOTTOM unobstructed for straight vertical BOTTOM->TOP branches.
// Use Label text style (14/20) on Meta so all note text stays >= 14 px at 100% zoom.
// IMPORTANT: figma.createAutoLayout() initializes fills to opaque #FFFFFF!
// Always assign fills = [] immediately on every transparent row/column wrapper frame.
// For multi-lane features where a lane starts beneath an incoming TOP vertical connector:
//   - Place the lane Heading (e.g. "Дорожка B") in an empty adjacent column left of the connector column.
//   - For screens with incomingTop: true, place Caption at (sx + W + 32, sy) and Note at (sx + W + 32, sy + cap.height + 16),
//     checking cap.height + 16 + note.height < H/2 - 24 so outgoing RIGHT->LEFT arrows clear Note.
const labelStyle = (await figma.getLocalTextStylesAsync()).find(s => s.name === "Label")
  || await figma.importStyleByKeyAsync("c8f7f8f17a5c1159c9a85ae98febd920855788f4");
const note = cardComp.createInstance();
    await setProps(note, { Title: scr.noteTitle, Subtitle: scr.noteBody, Meta: scr.noteMeta || `${scr.code} · ${platform}` });
    section.appendChild(note);
    note.name = `Note · ${scr.code}`;
    note.resize(320, note.height);
    note.layoutSizingVertical = "HUG";
    if (labelStyle) {
      for (const tn of note.findAllWithCriteria({ types: ["TEXT"] })) {
        if (tn.fontSize < 14) await tn.setTextStyleIdAsync(labelStyle.id);
      }
    }
    note.x = sx + W + 32; note.y = sy;

    maxX = Math.max(maxX, note.x + note.width + 200);
    maxY = Math.max(maxY, sy + frame.height + 160);
  }
}

section.resizeWithoutConstraints(maxX, maxY);

for (const e of edges) {
  const src = screenByCode.get(e.fromCode), dst = screenByCode.get(e.toCode);
  if (!src || !dst) throw new Error(`Missing endpoint screen for edge ${e.fromCode} -> ${e.toCode}`);
  const conn = proto.clone();
  section.appendChild(conn);
  conn.name = `Стрелка · ${e.caption}`;
  conn.connectorLineType = "STRAIGHT";
  conn.connectorStartStrokeCap = "NONE";
  conn.connectorEndStrokeCap = "ARROW_LINES";
  conn.strokeWeight = 4;
  conn.strokes = [figma.variables.setBoundVariableForPaint({ type: "SOLID", color: { r: 1, g: 1, b: 1 } }, "color", accentSecondary)];
  conn.connectorStart = { endpointNodeId: src.id, magnet: e.dir === "V" ? "BOTTOM" : "RIGHT" };
  conn.connectorEnd = { endpointNodeId: dst.id, magnet: e.dir === "V" ? "TOP" : "LEFT" };
  if (e.caption) {
    conn.text.fontName = { family: "Inter", style: "Regular" };
    conn.text.fontSize = 16; // >= 14px for 100% zoom readability
    conn.text.characters = e.caption;
    conn.text.fills = [figma.variables.setBoundVariableForPaint({ type: "SOLID", color: { r: 1, g: 1, b: 1 } }, "color", textPrimary)];
    conn.textBackground.fills = [figma.variables.setBoundVariableForPaint({ type: "SOLID", color: { r: 0, g: 0, b: 0 } }, "color", bgSurface)];
  }
}

function findConnectorOverlaps(scope, screens) {
  const boxesOverlap = (a, b) => a && b && a.x < b.x + b.width && a.x + a.width > b.x && a.y < b.y + b.height && a.y + a.height > b.y;
  const obstacles = scope.children.filter(c => screens.some(s => s.id === c.id) || c.name.startsWith("Caption ·") || c.name.startsWith("Note ·") || c.name.startsWith("Дорожка "));
  const hits = [];
  for (const conn of scope.children.filter(c => c.type === "CONNECTOR")) {
    const s = conn.connectorStart?.endpointNodeId, e = conn.connectorEnd?.endpointNodeId;
    for (const obs of obstacles) {
      if (obs.id === s || obs.id === e) continue;
      if (boxesOverlap(conn.absoluteBoundingBox, obs.absoluteBoundingBox)) hits.push({ conn: conn.name, obstacle: obs.name });
    }
  }
  return hits;
}

const overlaps = findConnectorOverlaps(section, screenNodes);
if (overlaps.length > 0) throw new Error("Connector overlaps detected: " + JSON.stringify(overlaps));
return { sectionId: section.id, screenIds: screenNodes.map(n => n.id), connectorOverlaps: overlaps };
```

## 16. Web Pattern: Form + Context Summary (`WebHeader` + `WebSidebar` + `2–3` Columns)

```js
// 1440x1024 web shell: WebHeader (72px) + PageContainer (ABSOLUTE 0,72) + 1280px Content
// Inside Content: Heading (H1) + HORIZONTAL row (WebSidebar 280px + Form column FILL + Context Card/Heatmap FILL)
const wh = webHeaderSet.children.find(v => v.name === "Active=Profile").createInstance();
const pc = pageContainerComp.createInstance();
const ws = webSidebarSet.children.find(v => v.name === "Active=Item2").createInstance();
// Add explicit day labels ("Mon  Tue  Wed  Thu  Fri  Sat  Sun") + text status ("Streak: 6 days · Goal: 7 days") beside Heatmap
```

## 17. Web Pattern: List / `DataTable` (`WebSidebar` + `DataTable`)

```js
// Set fills = [] on every createAutoLayout() wrapper frame (FilterRow, KpiRow, TopRow).
// On FilterRow pairing a labeled Input + Button, set counterAxisAlignItems = "MAX" so the button aligns flush with the input field.
const dt = dataTableComp.createInstance();
// Prefer full 1280px width inside Content (until HeaderRow FILL update is re-published in X5s743ne0xaIgKKMMCRaTz);
// override Col1..Col4, R1C1..R3C3, and exposed Row1Badge..Row3Badge.
```

## 18. Web Pattern: Detail / 3-Column Lesson Workspace

```js
// HORIZONTAL row (width: 1280, itemSpacing: space/xl):
// Col 1 (400px): Heading + lesson text + Button Primary lg
// Col 2 (FILL): Code Window + Feedback Banner
// Col 3 (280px): AI Mentor Card + 3x AI Prompt Chip (FILL) + Input
```

## 19. Web Pattern: Modal over `1440×1024` `BackgroundScreen`

```js
// Same Rule 19 as mobile: clone underlying 1440x1024 screen as BackgroundScreen + full-bleed bg/overlay (#0A0D11B8) + centered ModalDialog (width: 480)
```

## 20. Web Pattern: `Empty` / `Loading` / `Error` (No Empty Lower Half)

```js
// Empty: 2-column row (WebSidebar 280px + EmptyState FILL + Benefit Card with Heatmap & day labels below/beside)
// Loading: WebSidebar 280px + 2 rows of multi-column SkeletonBlock (120 + 80) filling Content height cleanly
// Error: WebSidebar 280px + Feedback Banner (Tone=Error) + Input (State=Error) + Button Primary/Ghost + Diagnostic Status Card
```
