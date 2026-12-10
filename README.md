# Brace Design System Plugin (`v1.6.1`)

Agent skill and Figma token/component reference plugin for **Brace** — a dark-mode-only (`375×812`) mobile coding school design system (iOS & Android, EN).

- **Figma System & Icons File:** `X5s743ne0xaIgKKMMCRaTz`
- **Source Web Reference (Read-Only):** `S1yLTTLnRo0xlNJjWY6hxq`
- **Design System Scale:** 25 public components (49 variants) + 19 Lucide icons, 81 variables (`Theme`, `Spacing & Sizing`, `Primitives`), 8 text styles, 18 categorized template screens with 39 prototype reactions (`8` adjacent `STRAIGHT` flow arrows, `18` `Далее:` links, `13` in `Легенда`), plus 54/54 competitor reference frames fitted in `References` (`109:648`).
- **Known Spacing Exception:** base audit `unboundSpacing` (`Components: 62`, `Templates: 36`, `Tests: 48`) stems from fixed `6 px` top/bottom padding inside `TopAppBar` (plus `COMPONENT_SET` wrappers in `Components`); preserved unchanged without modifying components, while all new layers have `0` unbound spacing.

## Requirements

- Access to the published **Brace Mobile** Figma library and templates file (`X5s743ne0xaIgKKMMCRaTz`), from which the agent reads exact copy, spacing, and reference layouts by node ID.
- Figma MCP integration (`use_figma`, `get_screenshot`, `create_new_file`).

## Installation

### Antigravity (`agy`)

- **CLI (recommended):**
  ```bash
  agy plugin install https://github.com/NurikBM/brace-design-plugins
  ```
- **Workspace only:** copy `plugins/brace/skills/brace-ds/` to `.agents/skills/brace-ds/`
- **Global:** copy `plugins/brace/skills/brace-ds/` to `~/.gemini/config/skills/brace-ds/`

In Antigravity, the skill appears under Customizations and is invoked via `/brace-ds`.

### Claude Code

```text
/plugin marketplace add NurikBM/brace-design-plugins
/plugin install brace@brace-design-plugins
```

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
- `plugins/brace/.claude-plugin/plugin.json` — plugin manifest (`brace`, `v1.6.1`)
- `plugins/brace/skills/brace-ds/SKILL.md` — core design system rules & component catalog
- `plugins/brace/skills/brace-ds/references/` — `keys.md`, `tokens.md`, `icons.md`, `screens.md`, `recipes.md`, `flows.md`, `benchmarks.md`, `test-log.md`, `changelog.md`
- `AGENTS.md`, `.githooks/pre-commit`, `scripts/` — release governance lock & Git hook installers
- `docs/preview/` — PNG previews of all templates and blind run screens
- `USAGE.md` — designer quick-start guide & prompt examples
- `SUBMISSION.md` — concise release summary for review
