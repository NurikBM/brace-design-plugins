# Brace Design System Plugin (`v2.0.2`)

Agent skills (`product-brainstorming` → `grilling` → `idea-to-flow` → `brace-ds`) and single-file Figma token/component reference plugin for **Brace** — a dark-mode-only (`375×812` mobile + `1440×1024` web) coding school design system (EN).

- **Ядро продукта:** **«Закрепление после ошибки»** — `Quiz (B3)` → разбор ошибки (`B3.1`) → `Result (B4)` → `Save to Practice (C1 / C2)` → `Practice Active (C3)` → `Start Practice` → возврат в `Lesson (B2)` / `Quiz (B3)`.
- **Метрика `[гипотеза, требует одобрения человека]`:** рост доли студентов, сохраняющих слабый урок после ошибки в квизе и возвращающихся к повторной практике (`C3 → B2/B3`).
- **Single Figma Source-of-Truth (`X5s743ne0xaIgKKMMCRaTz`):** `Cover` (`0:1`), `Read me` (`4:2`), `Foundations` (`8:2`), `Components` (`8:3`), `Templates` (`1:37`, all `24` unique `1×` screens incl. `Дорожка C`: `C1`, `C2`, `C2.1`, `C3`; `64` reactions, `Core Flow (E2E)` + `3` `Alt · *` starts, `0` broken links), `Flow Map` (`178:47`, static overview map: `24` `0.5×` miniatures, `32` arrows with `0` screen overlaps, `0` reactions), `Tests` (`14:2`, `34` test frames incl. `Test 34 / Check 320px & Long Text`), `References` (`109:648`, `54/54` competitor screens), `Archive/sandbox` (`1:29`).
- **Old Product File (`ONxeQLa5r1EXiN5gSDHU6g`):** `[Архив]` — экраны практики перенесены с сохранением ID на `Templates` (`Дорожка C`) в `X5s743ne0xaIgKKMMCRaTz` с дедупликацией (`legacy P1 = E1`, `legacy P2 = B1`) и сквозными данными (`Python Fundamentals`, `Lesson 4: Functions`, `75%`).
- **FigJam Flow Map (`29` shapes incl. `2` ovals & `3` diamonds, `35` arrows):** [Brace Mobile — Flow Map](https://www.figma.com/board/FSnmPb83JJXK1OjSTTprmu)
- **FigJam Feature Flow (`empty-practice` + `B4 → C1` entry, `10` shapes, `10` arrows):** [Brace Empty Practice Flow](https://www.figma.com/board/zCJLKUXPAL8o1H6w0iG8Ms)
- **FigJam Board (`study-reminders` rehearsal):** [Brace — Study Reminders Flow (Rehearsal)](https://www.figma.com/board/zkKnOTUNHkdoF5ZlCfbuNK) (`A1`–`A5`, `Schedule saved?` diamond, ovals) · [brief.md](features/study-reminders/brief.md)
- **Defense, States & Audits:** [DEFENSE.md](DEFENSE.md) · [SUBMISSION.md](SUBMISSION.md) · [rationale.md](plugins/brace/skills/brace-ds/references/rationale.md) · [states-matrix.md](plugins/brace/skills/brace-ds/references/states-matrix.md) · [components-matrix.md](plugins/brace/skills/brace-ds/references/components-matrix.md) · [accessibility.md](plugins/brace/skills/brace-ds/references/accessibility.md) · [usability-notes.md](usability-notes.md)
- **Design System Scale:** `29` public components (`57` variants: `25` mobile + `WebHeader`, `PageContainer`, `WebSidebar` & `DataTable`) + `19` Lucide icons, `81` variables (`Theme`, `Spacing & Sizing`, `Primitives`), `8` text styles, `24` unique product screens on `Templates` (`1:37`), `34` regression tests, `54` competitor references.

## Requirements

- Access to the published **Brace Mobile** Figma file (`X5s743ne0xaIgKKMMCRaTz`).
- Figma MCP integration (`use_figma`, `get_screenshot`, `get_figjam`, `generate_diagram`).

## Workflow: Four Skills Sequentially (`product-brainstorming` → `grilling` → `idea-to-flow` → `brace-ds`)

1. **`/product-brainstorming`** *(third-party, unmodified)* — explores the problem space, challenges assumptions, and diverges across `5+` approaches before picking one direction.
2. **`/grilling`** *(third-party, unmodified)* — relentlessly interviews in rounds along a design tree until every prerequisite, limit, and edge state (`empty`, `loading`, `error`) is settled.
3. **`/idea-to-flow`** — turns settled decisions into `features/<feature>/brief.md` (with `Решения` and `Платформы`) and a FigJam flowchart (`generate_diagram`) with start/end ovals and decision diamonds, verified 1-to-1 against the brief.
4. **`/brace-ds`** — reads `features/<feature>/brief.md` + FigJam (`get_figjam`), lays out dark screens using only library components & variables, maintains arrows (`«Далее:»` only as duplicate, never as replacement), checks `320 px` overflow, and updates [states-matrix.md](plugins/brace/skills/brace-ds/references/states-matrix.md).

## Installation

### Antigravity (`agy`)

```bash
agy plugin install https://github.com/NurikBM/brace-design-plugins
```

Or copy `plugins/brace/skills/` (`product-brainstorming/`, `grilling/`, `idea-to-flow/`, `brace-ds/`) to `.agents/skills/` (workspace) or `~/.gemini/config/skills/` (global).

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
| Full Flow Map (`178:47`, static `24` minis, `32` arrows) | [flow-map.png](docs/preview/flow-map.png) | `Templates` E2E (`1:37`, `24` screens, `64` reactions) | [templates-overview.png](docs/preview/templates-overview.png) |

## Защита от преждевременного коммита

Перед первым коммитом включите локальный pre-commit хук:

```powershell
git config core.hooksPath .githooks
```

Хук [.githooks/pre-commit](.githooks/pre-commit) блокирует `git commit`, если в таблице `## Проверка человеком` в [test-log.md](plugins/brace/skills/brace-ds/references/test-log.md) есть пустая ячейка `Проверено (да/нет)`.

## Repository Structure

- `.claude-plugin/marketplace.json` — marketplace manifest (`brace-design-plugins`)
- `plugins/brace/.claude-plugin/plugin.json` — plugin manifest (`brace`, `v2.0.2`)
- `plugins/brace/skills/product-brainstorming/` — product brainstorming skill (third-party, unmodified; see below)
- `plugins/brace/skills/grilling/` — design-tree interview skill (third-party, unmodified; see below)
- `plugins/brace/skills/idea-to-flow/` — brief & FigJam flowchart skill (`SKILL.md`, `brief-template.md`, `flow-rules.md`, `validate.md`)
- `plugins/brace/skills/brace-ds/SKILL.md` — core design system rules & component catalog
- `plugins/brace/skills/brace-ds/references/` — `keys.md`, `tokens.md`, `icons.md`, `screens.md`, `states-matrix.md`, `recipes.md`, `flows.md`, `arrows.md`, `accessibility.md`, `rationale.md`, `components-matrix.md`, `benchmarks.md`, `test-log.md`, `changelog.md`
- `features/` — feature briefs and Mermaid sources (`quiz-feedback/`, `empty-practice/`, `study-reminders/`)
- `AGENTS.md`, `.githooks/pre-commit`, `scripts/` — release governance lock & Git hook installers
- `docs/preview/` — PNG previews (`flow-map.png`, `empty-practice-section.png`, `templates-overview.png`, templates)
- `USAGE.md`, `SUBMISSION.md`, `DEFENSE.md`, `usability-notes.md` — designer guide, submission summary, defense deck & usability protocol

## Third-party skills

This plugin bundles two unmodified third-party skills alongside `idea-to-flow` and `brace-ds`:

| Skill | Upstream source | License | Status |
|---|---|---|---|
| `product-brainstorming` | `anthropics/knowledge-work-plugins` | Apache-2.0 ([LICENSE](plugins/brace/skills/product-brainstorming/LICENSE)) | Unmodified (`SKILL.md` unchanged) |
| `grilling` | `mattpocock/skills` | MIT ([LICENSE](plugins/brace/skills/grilling/LICENSE)) | Unmodified (`SKILL.md` unchanged) |

Repository license (`brace-design-plugins`): Apache-2.0 ([LICENSE](LICENSE)).
