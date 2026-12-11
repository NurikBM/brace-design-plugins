# Brace Design System Plugin (`v1.9.1`)

Agent skills (`brace-brainstorm` + `brace-ds`) and Figma token/component reference plugin for **Brace** — a dark-mode-only (`375×812`) mobile coding school design system (iOS & Android, EN).

- **Figma System & Icons File:** `X5s743ne0xaIgKKMMCRaTz`
- **Source Web Reference (Read-Only):** `S1yLTTLnRo0xlNJjWY6hxq`
- **FigJam Flow Map (`18` Screens, `16` Forward Arrows + `Legend`):** [Brace Mobile — Flow Map](https://www.figma.com/board/FSnmPb83JJXK1OjSTTprmu)
- **FigJam Feature Flow (`empty-practice`, `П1`–`П4`):** [Brace Empty Practice Flow (П1-П4)](https://www.figma.com/board/zCJLKUXPAL8o1H6w0iG8Ms)
- **Defense & Audits:** [DEFENSE.md](DEFENSE.md) · [usability-notes.md](usability-notes.md) · [accessibility.md](plugins/brace/skills/brace-ds/references/accessibility.md) · [components-matrix.md](plugins/brace/skills/brace-ds/references/components-matrix.md)
- **Design System Scale:** 25 public components (49 variants) + 19 Lucide icons, 81 variables (`Theme`, `Spacing & Sizing`, `Primitives`), 8 text styles, 18 categorized template screens with 39 prototype reactions (`8` `STRAIGHT` flow arrows incl. `Б3.1→Б4`, `17` `Далее:` links, `13` in `Легенда`), plus 54/54 competitor reference frames fitted in `References` (`109:648`).
- **Known Spacing Exception:** base audit `unboundSpacing` (`Components: 62`, `Templates: 36`, `Tests: 48`) stems from fixed `6 px` top/bottom padding inside `TopAppBar` (plus `COMPONENT_SET` wrappers in `Components`); preserved unchanged without modifying components, while all new layers have `0` unbound spacing.

## Requirements

- Access to the published **Brace Mobile** Figma library and templates file (`X5s743ne0xaIgKKMMCRaTz`), from which the agent reads exact copy, spacing, and reference layouts by node ID.
- Figma MCP integration (`use_figma`, `get_screenshot`, `create_new_file`).

## Workflow: Two Skills Sequentially (`brace-brainstorm` → `brace-ds`)

1. **`/brace-brainstorm`** — frames the problem one question at a time, diverges (`5+` solutions), validates assumptions, converges to a coded screen list (`А1`, `Б2.1`), waits for your `"ok"`, writes `features/<feature>/brief.md`, and generates the FigJam flowchart (`generate_diagram`).
2. **`/brace-ds`** — reads `features/<feature>/brief.md` + the FigJam board (`get_figjam`), lays out the dark `375×812` section with lane headers, screen codes, `"Когда:"` labels, notes, `320 px` verification, and `STRAIGHT` arrows (`arrows.md`, `0` overlaps).

Prompt sequence:
- Step 1: `/brace-brainstorm Фича empty-practice: пустое состояние вкладки Practice и первый сохранённый урок`
- Step 2 (after `brief.md` & FigJam link): `/brace-ds Собери секцию и экраны по features/empty-practice/brief.md и схеме FigJam`

## Installation

### Antigravity (`agy`)

- **CLI (recommended):**
  ```bash
  agy plugin install https://github.com/NurikBM/brace-design-plugins
  ```
- **Workspace only:** copy `plugins/brace/skills/` (`brace-brainstorm/`, `brace-ds/`) to `.agents/skills/`
- **Global:** copy `plugins/brace/skills/` (`brace-brainstorm/`, `brace-ds/`) to `~/.gemini/config/skills/`

In Antigravity, both skills appear under Customizations and are invoked via `/brace-brainstorm` and `/brace-ds`.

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

### Flows & Tracks Overview (`Templates` `1:37`)

| View | Preview | View | Preview |
|---|---|---|---|
| Full Canvas (`Templates`) | [templates-overview.png](docs/preview/templates-overview.png) | Track В · Аккаунт и оплата | [track-v-account.png](docs/preview/track-v-account.png) |
| Track А · Вход | [track-a-auth.png](docs/preview/track-a-auth.png) | Track Г · Состояния | [track-g-states.png](docs/preview/track-g-states.png) |
| Track Б · Обучение | [track-b-learning.png](docs/preview/track-b-learning.png) | | |

### Reference Templates (`X5s743ne0xaIgKKMMCRaTz`, `Templates` `1:37`)

| Screen | Preview | Screen | Preview |
|---|---|---|---|
| `01 / Login` | [01-login.png](docs/preview/01-login.png) | `09 / Plans` | [09-plans.png](docs/preview/09-plans.png) |
| `02 / Course List` | [02-course-list.png](docs/preview/02-course-list.png) | `10 / Sign Up` | [10-sign-up.png](docs/preview/10-sign-up.png) |
| `03 / Lesson` | [03-lesson.png](docs/preview/03-lesson.png) | `11 / Checkout` | [11-checkout.png](docs/preview/11-checkout.png) |
| `04 / Quiz` | [04-quiz.png](docs/preview/04-quiz.png) | `12 / Settings` | [12-settings.png](docs/preview/12-settings.png) |
| `05 / Quiz Result` | [05-quiz-result.png](docs/preview/05-quiz-result.png) | `13 / Exit Modal` | [13-exit-modal.png](docs/preview/13-exit-modal.png) |
| `06 / Empty State` | [06-empty-state.png](docs/preview/06-empty-state.png) | `14 / Skeleton` | [14-skeleton.png](docs/preview/14-skeleton.png) |
| `07 / Profile` | [07-profile.png](docs/preview/07-profile.png) | `15 / Lesson AI` | [15-lesson-ai.png](docs/preview/15-lesson-ai.png) |
| `08 / Onboarding` | [08-onboarding.png](docs/preview/08-onboarding.png) | `Check / 320px` | [16-check-320px.png](docs/preview/16-check-320px.png) |
| `16 / Quiz Feedback` | [16-quiz-feedback.png](docs/preview/16-quiz-feedback.png) | `17 / Cheat Sheet` | [17-cheat-sheet.png](docs/preview/17-cheat-sheet.png) |

### Blind Run Screens (`bFnesb69aNT1RpI2kXj55c`)

| Screen | Preview | Screen | Preview |
|---|---|---|---|
| `01 / Plans` | [blind-01-plans.png](docs/preview/blind-01-plans.png) | `04 / Skeleton` | [blind-04-skeleton.png](docs/preview/blind-04-skeleton.png) |
| `02 / Quiz Result` | [blind-02-quiz-result.png](docs/preview/blind-02-quiz-result.png) | `05 / Dashboard` | [blind-05-dashboard.png](docs/preview/blind-05-dashboard.png) |
| `03 / Lesson AI` | [blind-03-lesson-ai.png](docs/preview/blind-03-lesson-ai.png) | `06 / Certificate` | [blind-06-certificate.png](docs/preview/blind-06-certificate.png) |
| `Quiz Wrong Feedback (v1.6.0)` | [blind-v160-quiz-feedback.png](docs/preview/blind-v160-quiz-feedback.png) | `Plans Benefits (v1.6.0)` | [blind-v160-plans.png](docs/preview/blind-v160-plans.png) |
| `Empty Practice Section (v1.7.0)` | [empty-practice-section.png](docs/preview/empty-practice-section.png) | `П1 · Practice Empty` | [empty-practice-p1.png](docs/preview/empty-practice-p1.png) |
| `П2 · Course Catalog` | [empty-practice-p2.png](docs/preview/empty-practice-p2.png) | `П3 · Lesson Save` | [empty-practice-p3.png](docs/preview/empty-practice-p3.png) |
| `П4 · Practice Active` | [empty-practice-p4.png](docs/preview/empty-practice-p4.png) | | |

## Reserved Tokens

Tokens intentionally kept in `Theme` / `Spacing & Sizing` for future scenarios: `space/2xl`, `status/warning-subtle`, `status/info`, `accent/primary-hover`, `text/on-accent`, `syntax/keyword`, `syntax/string`, `syntax/comment`.

## Защита от преждевременного коммита

Перед первым коммитом включите локальный pre-commit хук одной командой:

```powershell
git config core.hooksPath .githooks
```

(эквивалентно скриптам [scripts/install-hooks.ps1](scripts/install-hooks.ps1) и [scripts/install-hooks.sh](scripts/install-hooks.sh)).

Хук [.githooks/pre-commit](.githooks/pre-commit) проверяет таблицу `## Проверка человеком` в [test-log.md](plugins/brace/skills/brace-ds/references/test-log.md) и блокирует `git commit`, если хотя бы в одной строке пуста колонка `Проверено (да/нет)`. Для служебных WIP-коммитов без финальной приёмки предусмотрен явный обход: `BRACE_ALLOW_UNCHECKED=1 git commit ...`.

## Repository Structure

- `.claude-plugin/marketplace.json` — marketplace manifest (`brace-design-plugins`)
- `plugins/brace/.claude-plugin/plugin.json` — plugin manifest (`brace`, `v1.9.1`)
- `plugins/brace/skills/brace-brainstorm/` — product brainstorming skill (`SKILL.md`, `brief-template.md`, `flow-rules.md`)
- `plugins/brace/skills/brace-ds/SKILL.md` — core design system rules (`28` iron + `7` UX rules) & component catalog
- `plugins/brace/skills/brace-ds/references/` — `keys.md`, `tokens.md`, `icons.md`, `screens.md`, `recipes.md`, `flows.md`, `arrows.md`, `accessibility.md`, `components-matrix.md`, `benchmarks.md`, `test-log.md`, `changelog.md`
- `features/` — feature briefs and Mermaid backups (`quiz-feedback/`, `empty-practice/`)
- `AGENTS.md`, `.githooks/pre-commit`, `scripts/` — release governance lock & Git hook installers
- `docs/preview/` — PNG previews of templates, tracks, blind runs, and `empty-practice` section
- `USAGE.md`, `SUBMISSION.md`, `DEFENSE.md`, `usability-notes.md` — designer guide, submission summary, defense deck & usability template
