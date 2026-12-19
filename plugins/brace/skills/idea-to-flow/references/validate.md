# Валидатор цепочки `brief.md` ↔ `FigJam` ↔ `Figma` (`validate.md`)

Запускай этот валидатор после `idea-to-flow` (проверка `brief.md` ↔ `flow.mmd` / FigJam) и после `brace-ds` (полная 3-сторонняя сверка `brief.md` ↔ FigJam ↔ Figma `mobile` & `web`).

## Что проверяет валидатор (6 обязательных правил)

1. **Единые коды в 3 артефактах (в обе стороны):** множество кодов экранов в `features/<фича>/brief.md` == множество кодов прямоугольников в FigJam (`flow.mmd` / `get_figjam`) == множество кодов фреймов в каждой секции Figma (`<Фича> — mobile`, `<Фича> — web` с учётом колонки «Платформы»).
2. **Порядок кодов по пути без дыр:** в каждой дорожке номера шагов идут строго `1, 2, 3...` без пропусков и перестановок слева направо (в FigJam и на основном ряду секции Figma экран `A1` левее `A2`, `A2` левее `A3` и т. д.).
3. **Строго латинский алфавит кодов (без кириллицы и смешения):** все коды экранов новых фич обязаны соответствовать `^[A-Z]\d+(?:\.\d+)?$` (латиница `A1`, `B1`, как в экзаменационном билете). Кириллица (`А1`, `Б1`, `П1`) и смешанные коды (`А`/`A`, `В`/`B`, `Е`/`E`, `К`/`K`, `М`/`M`, `Н`/`H`, `О`/`O`, `Р`/`P`, `С`/`C`, `Т`/`T`, `Х`/`X`) отвергаются как ошибка.
4. **Подпись переходов — действие пользователя:** каждая стрелка между экранами подписана действием пользователя (напр. `tapped Enable Reminders`), а не системным состоянием (`no reminder set`, `state = paid`).
5. **Ромбы без кода:** ни один ромб проверки системы (`DIAMOND` / `{...}`) не содержит кода экрана вроде `A1 · ...`.
6. **Подписи, `When:` и заметки в Figma:** каждый фрейм экрана в секциях `<Фича> — mobile` и `<Фича> — web` имеет `Heading`-подпись `<код> · <название>`, строку `When: <действие пользователя>` (не состояние системы) и заметку `Card` (`Note · <код>`).

## Скрипт 1: Node.js-проверка `brief.md` ↔ `flow.mmd` (строго латинские коды)

Запусти локально из корня репозитория (`node validate_flow.mjs <feature-slug>`):

```js
import fs from "fs";

const slug = process.argv[2];
if (!slug) throw new Error("Usage: node validate_flow.mjs <feature-slug>");

const brief = fs.readFileSync(`features/${slug}/brief.md`, "utf8");
const mmd = fs.readFileSync(`features/${slug}/flow.mmd`, "utf8");

const LATIN_CODE_RE = /^[A-Z]\d+(?:\.\d+)?$/;
const BAD_SYS_STATE = /^(no\s+.+\s+set|state\s*=|loading\s+finished|is_|has_)/i;

// 1. Parse screen table in brief.md
const briefScreens = [];
let inTable = false;
for (const line of brief.split(/\r?\n/)) {
  if (/^\|\s*Код\s*\|/.test(line)) { inTable = true; continue; }
  if (inTable && /^\|[-:\s|]+\|$/.test(line)) continue;
  if (inTable && !line.startsWith("|")) { inTable = false; continue; }
  if (inTable) {
    const cols = line.split("|").map(s => s.trim()).filter((_, i, a) => i > 0 && i < a.length - 1);
    if (cols.length >= 4) {
      const code = cols[0].replace(/`/g, "");
      briefScreens.push({ code, name: cols[1].replace(/`/g, ""), platforms: cols[2], when: cols[3] });
    }
  }
}

// 2. Parse Mermaid nodes, diamonds, and edges
const mmdScreens = [];
const diamonds = [];
const edges = [];
const idToType = new Map();

for (const raw of mmd.split(/\r?\n/)) {
  const line = raw.trim();
  const rect = line.match(/^([A-Za-z0-9]+)\["([^"]+)"\]/);
  if (rect) {
    const [, id, label] = rect;
    const m = label.match(/^([^\s·]+)\s*·\s*(.+)$/);
    mmdScreens.push({ id, code: m ? m[1] : null, name: m ? m[2] : label, raw: label });
    idToType.set(id, "SCREEN");
  }
  const dia = line.match(/^([A-Za-z0-9]+)\{"([^"]+)"\}/);
  if (dia) {
    diamonds.push({ id: dia[1], label: dia[2] });
    idToType.set(dia[1], "DIAMOND");
  }
  const edge = line.match(/^([A-Za-z0-9]+)\s*-->\s*(?:\|"([^"]*)"\|)?\s*([A-Za-z0-9]+)/);
  if (edge) edges.push({ from: edge[1], label: edge[2] || "", to: edge[3] });
}

const errors = [];
for (const s of [...briefScreens, ...mmdScreens]) {
  if (!s.code) { errors.push(`Missing code in label: ${s.raw}`); continue; }
  if (!LATIN_CODE_RE.test(s.code)) errors.push(`Non-Latin or invalid code (expected A1, B1...): ${s.code}`);
}

for (const d of diamonds) {
  if (/^[А-ЯA-Z]\d+/.test(d.label)) errors.push(`Diamond must NOT have a code: ${d.label}`);
}

// Sequential order without gaps per lane letter
const laneNums = new Map();
for (const s of briefScreens) {
  const m = s.code.match(/^([A-Z]+)(\d+)(?:\.(\d+))?$/);
  if (!m) continue;
  const lane = m[1], num = Number(m[2]);
  if (!laneNums.has(lane)) laneNums.set(lane, []);
  laneNums.get(lane).push(num);
  if (BAD_SYS_STATE.test(s.when)) errors.push(`brief.md 'Когда показываем' is a system state, not user action (${s.code}): "${s.when}"`);
}
for (const [lane, nums] of laneNums.entries()) {
  const uniq = [...new Set(nums)];
  for (let i = 0; i < uniq.length; i++) {
    if (uniq[i] !== i + 1) errors.push(`Code order/gap violation in lane ${lane}: got [${nums.join(", ")}], expected sequential 1..N`);
  }
}

// 2-way brief <-> mmd code match
const bSet = new Set(briefScreens.map(s => s.code));
const mSet = new Set(mmdScreens.map(s => s.code));
for (const c of bSet) if (!mSet.has(c)) errors.push(`In brief.md but missing in flow.mmd: ${c}`);
for (const c of mSet) if (!bSet.has(c)) errors.push(`In flow.mmd but missing in brief.md: ${c}`);

// Screen-to-screen edges must have user-action labels
for (const e of edges) {
  if (idToType.get(e.from) === "SCREEN" && idToType.get(e.to) === "SCREEN") {
    if (!e.label) errors.push(`Unlabeled screen->screen edge: ${e.from} -> ${e.to}`);
    else if (BAD_SYS_STATE.test(e.label)) errors.push(`Edge label looks like system state, not user action: "${e.label}"`);
  }
}

console.log(JSON.stringify({ slug, briefCount: briefScreens.length, mmdCount: mmdScreens.length, diamonds: diamonds.length, errors }, null, 2));
if (errors.length) process.exit(1);
```

## Скрипт 2: `use_figma`-валидатор секций Figma (`<Фича> — mobile` / `<Фича> — web`)

Запускай в Figma через `use_figma` по `pageId` или `sectionIds`, передав `expectedCodes` (`["A1","A2",...]`) и проверив строгую латиницу:

```js
// Inputs: sectionIds (array of SECTION node IDs), expectedCodes (ordered Latin array e.g. ["A1","A2",...])
const LATIN_CODE_RE = /^[A-Z]\d+(?:\.\d+)?$/;
const BAD_SYS_STATE = /^(When:\s*)?(no\s+.+\s+set|state\s*=|loading\s+finished|is_|has_)/i;
const report = [];

for (const secId of sectionIds) {
  const sec = await figma.getNodeByIdAsync(secId);
  if (!sec || sec.type !== "SECTION") { report.push({ secId, error: "Not a SECTION" }); continue; }
  const frames = sec.children.filter(c => c.type === "FRAME").sort((a, b) => a.y - b.y || a.x - b.x);
  const captions = sec.children.filter(c => c.name.startsWith("Caption ·"));
  const notes = sec.children.filter(c => c.name.startsWith("Note ·"));
  const conns = sec.children.filter(c => c.type === "CONNECTOR");
  const errors = [];
  const foundCodes = [];

  for (const f of frames) {
    const m = f.name.match(/\/\s*([^\s·]+)\s*·/);
    const code = m ? m[1] : null;
    if (!code) { errors.push(`Frame missing code: ${f.name}`); continue; }
    if (!LATIN_CODE_RE.test(code)) errors.push(`Non-Latin or invalid frame code (expected A1, B1...): ${code}`);
    foundCodes.push({ code, x: Math.round(f.x), y: Math.round(f.y), width: Math.round(f.width), height: Math.round(f.height) });

    const cap = captions.find(c => c.name === `Caption · ${code}`);
    if (!cap) errors.push(`Missing Heading caption for ${code}`);
    else {
      const capTexts = cap.findAllWithCriteria({ types: ["TEXT"] }).map(t => t.characters);
      const whenLine = capTexts.find(t => t.startsWith("When:"));
      if (!whenLine) errors.push(`Caption ${code} missing "When:" line`);
      else if (BAD_SYS_STATE.test(whenLine)) errors.push(`Caption ${code} uses system state instead of user action: "${whenLine}"`);
    }

    const note = notes.find(n => n.name === `Note · ${code}`);
    if (!note) errors.push(`Missing Note card for ${code}`);
  }

  // Per-lane, per-row left-to-right path order check (supports multi-lane A + B features)
  const byLane = {};
  for (const item of foundCodes) {
    const lane = item.code[0];
    if (!byLane[lane]) byLane[lane] = [];
    byLane[lane].push(item);
  }
  for (const [lane, list] of Object.entries(byLane)) {
    const byRow = {};
    for (const item of list) {
      if (!byRow[item.y]) byRow[item.y] = [];
      byRow[item.y].push(item);
    }
    for (const rowItems of Object.values(byRow)) {
      rowItems.sort((a, b) => a.x - b.x);
      for (let i = 1; i < rowItems.length; i++) {
        if (expectedCodes.indexOf(rowItems[i].code) < expectedCodes.indexOf(rowItems[i - 1].code)) {
          errors.push(`Left-to-right order mismatch in lane ${lane}: [${rowItems.map(r => r.code).join(", ")}]`);
        }
      }
    }
  }
  // Also check Caption · and Note · and Дорожка obstacles against connectors
  const obstacles = sec.children.filter(c =>
    c.type === "FRAME" || c.name.startsWith("Caption ·") || c.name.startsWith("Note ·") || c.name.startsWith("Дорожка ")
  );
  for (const conn of conns) {
    const sId = conn.connectorStart?.endpointNodeId, eId = conn.connectorEnd?.endpointNodeId;
    const cb = conn.absoluteBoundingBox;
    for (const obs of obstacles) {
      if (obs.id === sId || obs.id === eId || !obs.absoluteBoundingBox || !cb) continue;
      const ob = obs.absoluteBoundingBox;
      if (cb.x < ob.x + ob.width && cb.x + cb.width > ob.x && cb.y < ob.y + ob.height && cb.y + cb.height > ob.y) {
        errors.push(`Connector overlap: ${conn.name} hits ${obs.name}`);
      }
    }
  }
  for (const ec of expectedCodes) {
    if (!foundCodes.some(f => f.code === ec)) errors.push(`Missing expected screen ${ec} in ${sec.name}`);
  }
  for (const conn of conns) {
    const lbl = conn.text?.characters || "";
    if (!lbl) errors.push(`Unlabeled connector ${conn.id}`);
    if (BAD_SYS_STATE.test(lbl)) errors.push(`Connector label uses system state: "${lbl}"`);
    const sFrame = frames.find(f => f.id === conn.connectorStart?.endpointNodeId);
    const eFrame = frames.find(f => f.id === conn.connectorEnd?.endpointNodeId);
    if (sFrame && eFrame) {
      const sameRow = Math.abs((sFrame.y + sFrame.height / 2) - (eFrame.y + eFrame.height / 2)) < 20;
      const sameCol = Math.abs((sFrame.x + sFrame.width / 2) - (eFrame.x + eFrame.width / 2)) < 20;
      if (!sameRow && !sameCol) errors.push(`Diagonal connector detected: ${conn.name}`);
    }
  }
  report.push({ section: sec.name, frames: foundCodes.map(f => f.code), connectors: conns.length, errors });
}
return report;
```
