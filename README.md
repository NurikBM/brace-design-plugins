# Brace Design Plugins

Claude Code plugin repository for the **Brace** design system (coding school mobile app, `375×812`, Dark theme, EN).

## Installation

Add the marketplace and install the plugin in Claude Code:

```text
/plugin marketplace add NurikBM/brace-design-plugins
/plugin install brace@brace-design-plugins
```

## Update

```text
/plugin marketplace update brace-design-plugins
/plugin update brace@brace-design-plugins
```

## Structure

- `.claude-plugin/marketplace.json` — marketplace manifest (`name`: `brace-design-plugins`)
- `plugins/brace/.claude-plugin/plugin.json` — plugin manifest (`brace`, `v1.2.3`)
- `plugins/brace/skills/brace-ds/SKILL.md` — main design system skill
- `plugins/brace/skills/brace-ds/references/` — Figma keys, tokens, icons, screens, recipes, test log, and changelog
