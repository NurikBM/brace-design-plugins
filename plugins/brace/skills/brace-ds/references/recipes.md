# Brace — Figma Plugin API Recipes

Verified JavaScript snippets for `use_figma` (`fileKey: X5s743ne0xaIgKKMMCRaTz`).

## 1. Import Component or Variant by Key (Published Library)

```js
// Single COMPONENT or specific variant key from keys.md
const comp = await figma.importComponentByKeyAsync("7a22f8fc3c0c5c15c48b8c960c20422f619fd5a6"); // StatusBar
const inst = comp.createInstance();

// COMPONENT_SET key (when importing the whole set)
const btnSet = await figma.importComponentSetByKeyAsync("e6a65deef06848f4af611d68a01b9c91db423de8");
const primaryLg = btnSet.children.find(c => c.name === "Variant=Primary, Size=lg, State=Default");
```

## 2. Import Variable & Bind to Fill / Stroke / Spacing

```js
const bgCanvas = await figma.variables.importVariableByKeyAsync("4124fca11892c585b5fe7099a297bcc979090456");
const spaceLg = await figma.variables.importVariableByKeyAsync("39ddb1a75c7bb6e5ddac55c141cdc59ee9fc93d6");

let paint = { type: "SOLID", color: { r: 0, g: 0, b: 0 } };
paint = figma.variables.setBoundVariableForPaint(paint, "color", bgCanvas);
frame.fills = [paint];
frame.setBoundVariable("paddingLeft", spaceLg);
```

## 3. Apply Text Style by Key

```js
await figma.loadFontAsync({ family: "Inter", style: "Regular" });
const bodyStyle = await figma.importStyleByKeyAsync("201404de57c40ef2c9c64dc8f5a2936ff05eede2");
await textNode.setTextStyleIdAsync(bodyStyle.id);
```

## 4. Set Instance Properties Safely (Suffixed Keys + Icon Swap)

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

// Example: Button with icon swap
const iconGitHub = await figma.importComponentByKeyAsync("76c58e6820f65aec3738d73c6bb5af285c240a8e");
setProps(btnInst, { Label: "Continue with GitHub", "Show Icon": true, Icon: iconGitHub.id });
```

## 5. Standard Mobile Screen Skeleton (375×812 + StatusBar + HomeIndicator)

```js
const screen = figma.createFrame();
screen.layoutMode = "VERTICAL";
screen.primaryAxisSizingMode = "FIXED";
screen.counterAxisSizingMode = "FIXED";
screen.resize(375, 812);
screen.fills = [boundPaint(bgCanvas)];

const sb = statusBarComp.createInstance();
screen.appendChild(sb); sb.layoutSizingHorizontal = "FILL";

const content = figma.createFrame();
content.name = "Content"; content.layoutMode = "VERTICAL";
content.primaryAxisSizingMode = "AUTO"; content.counterAxisSizingMode = "FIXED";
content.setBoundVariable("paddingLeft", spaceLg); content.setBoundVariable("paddingRight", spaceLg);
content.setBoundVariable("paddingTop", spaceLg); content.setBoundVariable("paddingBottom", spaceLg);
content.setBoundVariable("itemSpacing", spaceMd); content.fills = [];
screen.appendChild(content); content.layoutSizingHorizontal = "FILL"; content.layoutSizingVertical = "FILL";

const hi = homeIndicatorComp.createInstance();
screen.appendChild(hi); hi.layoutSizingHorizontal = "FILL";
```
