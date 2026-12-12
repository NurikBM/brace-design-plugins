# Brace Design System Plugin (`v1.10.0`)

Agent skills (`brace-brainstorm` + `brace-ds`) and single-file Figma token/component reference plugin for **Brace** — a dark-mode-only (`375×812`) mobile coding school design system (iOS & Android, EN).

- **Ядро продукта:** **«Закрепление после ошибки»** — `Quiz (Б3)` → разбор ошибки (`Б3.1`) → `Result (Б4)` → `Save to Practice (П3.0 / П3)` → `Practice Active (П4)` → `Start Practice` → возврат в `Lesson (Б2)` / `Quiz (Б3)`.
- **Метрика `[гипотеза, требует одобрения человека]`:** рост доли студентов, сохраняющих слабый урок после ошибки в квизе и возвращающихся к повторной практике (`П4 → Б2/Б3`).
- **Single Figma Source-of-Truth (`X5s743ne0xaIgKKMMCRaTz`):** `Cover` (`0:1`), `Read me` (`4:2`), `Foundations` (`8:2`), `Components` (`8:3`), `Templates` (`1:37`, `20` screens), `Feature · Practice` (`176:35`, `4` unique Practice screens without duplicates), `Flow Map` (`178:47`, `24` `0.5×` miniatures, `32` arrows with `0` screen overlaps, unbroken `End-to-End Core Flow`), `Tests` (`14:2`, `34` test frames incl. `Test 34 / Check 320px & Long Text`), `References` (`109:648`, `54/54` competitor screens), `Archive/sandbox` (`1:29`).
- **Old Product File (`ONxeQLa5r1EXiN5gSDHU6g`):** `[Архив]` — `Feature · Practice` перенесена в `X5s743ne0xaIgKKMMCRaTz` с дедупликацией (`П1=Г1`, `П2=Б1`) и сквозными данными (`Python Fundamentals`, `Lesson 4: Functions`, `75%`).
- **FigJam Flow Map (`29` shapes incl. `2` ovals & `3` diamonds, `35` arrows):** [Brace Mobile — Flow Map](https://www.figma.com/board/FSnmPb83JJXK1OjSTTprmu)
- **FigJam Feature Flow (`empty-practice` + `Б4 → П3.0` entry, `10` shapes, `10` arrows):** [Brace Empty Practice Flow](https://www.figma.com/board/zCJLKUXPAL8o1H6w0iG8Ms)
- **Defense, States & Audits:** [DEFENSE.md](DEFENSE.md) · [SUBMISSION.md](SUBMISSION.md) · [states-matrix.md](plugins/brace/skills/brace-ds/references/states-matrix.md) · [components-matrix.md](plugins/brace/skills/brace-ds/references/components-matrix.md) · [accessibility.md](plugins/brace/skills/brace-ds/references/accessibility.md) · [usability-notes.md](usability-notes.md)
- **Design System Scale:** `25` public components (`49` variants) + `19` Lucide icons, `81` variables (`Theme`, `Spacing & Sizing`, `Primitives`), `8` text styles, `24` unique product screens (`Templates` + `Feature · Practice`), `34` regression tests, `54` competitor references.

## Requirements

- Access to the published **Brace Mobile** Figma file (`X5s743ne0xaIgKKMMCRaTz`).
- Figma MCP integration (`use_figma`, `get_screenshot`, `get_figjam`, `generate_diagram`).

## Workflow: Two Skills Sequentially (`brace-brainstorm` → `brace-ds`)

1. **`/brace-brainstorm`** — frames the problem one question at a time, diverges (`5+` solutions), validates assumptions, converges to a coded screen list (`А1`, `Б3.3`, `П3.0`), waits for `"ок"`, writes `features/<feature>/brief.md`, and generates the FigJam flowchart (`generate_diagram`) with start/end ovals and decision diamonds.
2. **`/brace-ds`** — reads `features/<feature>/brief.md` + FigJam (`get_figjam`), lays out dark `375×812` screens using only the `25` components & `81` variables, maintains `Flow Map` arrows (`«Далее:»` only as duplicate, never as replacement), checks `320 px` overflow, and updates [states-matrix.md](plugins/brace/skills/brace-ds/references/states-matrix.md).

## Installation

### Antigravity (`agy`)

```bash
agy plugin install https://github.com/NurikBM/brace-design-plugins
```

Or copy `plugins/brace/skills/` (`brace-brainstorm/`, `brace-ds/`) to `.agents/skills/` (workspace) or `~/.gemini/config/skills/` (global).

### Claude Code

```text
/plugin marketplace add NurikBM/brace-design-plugins
/plugin install brace@brace-design-plugins
```

#### Обновление

```text
/plugin marketplace update brace-design-plugins
/plugin update brace@brace-design-plugins
```

После обновления перезапустите Claude Code, чтобы подтянулась новая версия плагина.

## Preview

| View | Preview | View | Preview |
|---|---|---|---|
| Full Flow Map (`178:47`, `24` minis, `32` arrows) | [flow-map.png](docs/preview/flow-map.png) | `Feature · Practice` (`176:36`, `П3.0`–`П4`) | [empty-practice-section.png](docs/preview/empty-practice-section.png) |
| `Templates` Overview (`1:37`) | [templates-overview.png](docs/preview/templates-overview.png) | | |

## Защита от преждевременного коммита

Перед первым коммитом включите локальный pre-commit хук:

```powershell
git config core.hooksPath .githooks
```

Хук [.githooks/pre-commit](.githooks/pre-commit) блокирует `git commit`, если в таблице `## Проверка человеком` в [test-log.md](plugins/brace/skills/brace-ds/references/test-log.md) есть пустая ячейка `Проверено (да/нет)`.

## Repository Structure

- `.claude-plugin/marketplace.json` — marketplace manifest (`brace-design-plugins`)
- `plugins/brace/.claude-plugin/plugin.json` — plugin manifest (`brace`, `v1.10.0`)
- `plugins/brace/skills/brace-brainstorm/` — product brainstorming skill (`SKILL.md`, `brief-template.md`, `flow-rules.md`)
- `plugins/brace/skills/brace-ds/SKILL.md` — core design system rules & component catalog
- `plugins/brace/skills/brace-ds/references/` — `keys.md`, `tokens.md`, `icons.md`, `screens.md`, `states-matrix.md`, `recipes.md`, `flows.md`, `arrows.md`, `accessibility.md`, `components-matrix.md`, `benchmarks.md`, `test-log.md`, `changelog.md`
- `features/` — feature briefs and Mermaid sources (`quiz-feedback/`, `empty-practice/`)
- `AGENTS.md`, `.githooks/pre-commit`, `scripts/` — release governance lock & Git hook installers
- `docs/preview/` — PNG previews (`flow-map.png`, `empty-practice-section.png`, `templates-overview.png`, templates)
- `USAGE.md`, `SUBMISSION.md`, `DEFENSE.md`, `usability-notes.md` — designer guide, submission summary, defense deck & usability protocol
