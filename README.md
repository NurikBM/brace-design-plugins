# Brace Design System Plugin (`v1.4.0`)

Agent skill and Figma token/component reference plugin for **Brace** — a dark-mode-only (`375×812`) mobile coding school design system (iOS & Android, EN).

- **Figma System & Icons File:** `X5s743ne0xaIgKKMMCRaTz`
- **Source Web Reference (Read-Only):** `S1yLTTLnRo0xlNJjWY6hxq`
- **Design System Scale:** 24 public components (43 variants) + 18 Lucide icons, 81 variables (`Theme`, `Spacing & Sizing`, `Primitives`), 8 text styles, 16 verified template screens with 33 prototype reactions.

## Installation

### Antigravity (`agy`)

- **CLI (recommended):**
  ```bash
  agy plugin install https://github.com/NurikBM/brace-design-plugins
  ```
- **Workspace only:** copy `plugins/brace/skills/brace-ds/` to `.agents/skills/brace-ds/`
- **Global:** copy `plugins/brace/skills/brace-ds/` to `~/.gemini/config/skills/brace-ds/`

In Antigravity, the skill appears under Customizations and is invoked via `/brace-ds`.

### Claude Code *(not tested by author)*

```text
/plugin marketplace add NurikBM/brace-design-plugins
/plugin install brace@brace-design-plugins
```

## Кратко на русском

Плагин `brace-ds` (`v1.4.0`) учит ИИ-агента собирать мобильные экраны Brace в Figma строго из опубликованных компонентов (`X5s743ne0xaIgKKMMCRaTz`), семантических токенов `Theme` / `Spacing & Sizing` и текстовых стилей, без сырых HEX и детачей. Протестирован чистой установкой в пустой воркспейс и через `agy plugin install`.

## Reserved Tokens

Tokens intentionally kept in `Theme` / `Spacing & Sizing` for future scenarios: `space/2xl`, `status/warning-subtle`, `status/info`, `accent/primary-hover`, `text/on-accent`, `syntax/keyword`, `syntax/string`, `syntax/comment`.

## Repository Structure

- `.claude-plugin/marketplace.json` — marketplace manifest (`brace-design-plugins`)
- `plugins/brace/.claude-plugin/plugin.json` — plugin manifest (`brace`, `v1.4.0`)
- `plugins/brace/skills/brace-ds/SKILL.md` — core design system rules & component catalog
- `plugins/brace/skills/brace-ds/references/` — `keys.md`, `tokens.md`, `icons.md`, `screens.md`, `recipes.md`, `flows.md`, `test-log.md`, `changelog.md`
- `SUBMISSION.md` — concise release summary for review
