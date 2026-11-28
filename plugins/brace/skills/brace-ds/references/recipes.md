# Brace — Figma Plugin API Recipes (Verified in `ONxeQLa5r1EXiN5gSDHU6g`)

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
function bp(vr) { return figma.variables.setBoundVariableForPaint({ type: "SOLID", color: { r: 0.5, g: 0.5, b: 0.5 } }, "color", vr); }
```

## 3. Apply Text Style by Key

```js
await figma.loadFontAsync({ family: "Inter", style: "Regular" });
const bodyStyle = await figma.importStyleByKeyAsync("201404de57c40ef2c9c64dc8f5a2936ff05eede2");
await textNode.setTextStyleIdAsync(bodyStyle.id);
```

## 4. Safe `setProperties` Helper

```js
function setProps(inst, map) {
  const mc = inst.mainComponent;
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

## 5. Self-Contained Mobile Screen Skeleton (375×812 + StatusBar + HomeIndicator)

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

## 6. ModalDialog & EmptyState via `exposedInstances`

```js
const md = modalComp.createInstance();
setProps(md, { Title: "Delete account?", Body: "This cannot be undone.", "Show Badge": true, "Show Secondary": true });
for (const sub of md.exposedInstances) {
  if (sub.name === "Badge") setProps(sub, { Label: "Danger zone" });
  if (sub.name === "PrimaryButton") setProps(sub, { Label: "Cancel" });
  if (sub.name === "SecondaryButton") setProps(sub, { Label: "Delete" });
}

const es = emptyComp.createInstance();
setProps(es, { Title: "No offline modules", Body: "Download lessons over Wi-Fi." });
for (const sub of es.exposedInstances) {
  if (sub.name === "ActionButton") setProps(sub, { Label: "Explore Catalog" });
}
```

## 7. Input with Helper & Trailing Icon

```js
const iconEye = await figma.importComponentByKeyAsync("3fb7a2ddaf8fe707611ce456a3608b3f9d0f7508");
const inpErr = await figma.importComponentByKeyAsync("426ed6522c819c8186c734599fd1a9c29942eec0");
const inp = inpErr.createInstance();
setProps(inp, { Label: "Password", Value: "123", "Show Helper": true, Helper: "Min 8 chars", "Show Trailing Icon": true, "Trailing Icon": iconEye.id });
content.appendChild(inp); inp.layoutSizingHorizontal = "FILL";
```

## 8. Heading Level & ProgressBar Complete

```js
const h2Comp = await figma.importComponentByKeyAsync("4a190f0c064bbbd714237dad42619f8f3111ac68");
const progComp = await figma.importComponentByKeyAsync("4215528c27c64f3d67b2f55f84fe5159f244dc44");
const h2 = h2Comp.createInstance(); setProps(h2, { Title: "Section", "Show Subtitle": false });
const prog = progComp.createInstance(); setProps(prog, { Label: "100% Complete", Complete: true });
```

## 9. CourseGroup (`Card` + `ProgressBar`) & `ProfileHeader`

```js
// Group Card + ProgressBar with space/xs so progress visually belongs to its card
const spaceXs = await figma.variables.importVariableByKeyAsync("6d3ac8d7860356ffb20f22534b9ac9a02bd2f556");
const grp = figma.createFrame();
grp.name = "CourseGroup"; grp.layoutMode = "VERTICAL";
grp.primaryAxisSizingMode = "AUTO"; grp.counterAxisSizingMode = "FIXED";
grp.setBoundVariable("itemSpacing", spaceXs); grp.fills = [];
content.appendChild(grp); grp.layoutSizingHorizontal = "FILL";
grp.appendChild(cardInst); cardInst.layoutSizingHorizontal = "FILL"; cardInst.layoutSizingVertical = "HUG";
grp.appendChild(progInst); progInst.layoutSizingHorizontal = "FILL";
```
