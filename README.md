# Brace Design Plugins

Plugin repository for the **Brace** mobile design system (coding school mobile app, `375×812`, Dark theme, EN, `v1.3.0`).

## Установка в Antigravity

- **Для текущего воркспейса:** скопируйте папку `plugins/brace/skills/brace-ds/` в `.agents/skills/brace-ds/`
- **Глобально:** скопируйте папку `plugins/brace/skills/brace-ds/` в `~/.gemini/config/skills/brace-ds/`
- **Через CLI (`agy`):**
  ```bash
  agy plugin install https://github.com/NurikBM/brace-design-plugins
  ```
  *(В Antigravity скилл появляется в Customizations и вызывается по `/brace-ds`.)*

## Installation in Claude Code *(не тестировалось автором в Claude Code CLI)*

```text
/plugin marketplace add NurikBM/brace-design-plugins
/plugin install brace@brace-design-plugins
```

Update:
```text
/plugin marketplace update brace-design-plugins
/plugin update brace@brace-design-plugins
```

## Reserved Tokens

Токены, оставленные в резерве в `Theme` / `Spacing & Sizing` для будущих сценариев: `space/2xl`, `status/warning-subtle`, `status/info`, `accent/primary-hover`, `text/on-accent`, `syntax/keyword`, `syntax/string`, `syntax/comment`.

## Structure

- `.claude-plugin/marketplace.json` — marketplace manifest (`name`: `brace-design-plugins`)
- `plugins/brace/.claude-plugin/plugin.json` — plugin manifest (`brace`, `v1.3.0`)
- `plugins/brace/skills/brace-ds/SKILL.md` — main design system skill
- `plugins/brace/skills/brace-ds/references/` — `keys.md`, `tokens.md`, `icons.md`, `screens.md`, `recipes.md`, `flows.md`, `test-log.md`, `changelog.md`
