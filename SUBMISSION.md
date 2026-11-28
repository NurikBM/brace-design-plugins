# Brace Design System Skill — Submission (`v1.4.2`)

- **Repository:** `https://github.com/NurikBM/brace-design-plugins` (`v1.4.2`)
- **Requirements:** Access to the published **Brace Mobile** Figma library and templates file (`X5s743ne0xaIgKKMMCRaTz`), from which the agent reads exact copy, spacing, and reference layouts by node ID.
- **Figma Library (`X5s743ne0xaIgKKMMCRaTz`):** 24 public components (43 variants), 18 icons, 32 `Theme` + 14 `Spacing & Sizing` tokens, 8 text styles, 16 `Templates` (`1:37`).
- **Audit (`X5s743ne0xaIgKKMMCRaTz`):** `0` raw fills, `0` raw strokes, `0` unstyled texts across `Components` (`8:3`) and `Templates` (`1:37`); `33` prototype reactions with `0` broken links; 100% key parity with `keys.md` and `tokens.md`.
- **Clean Install & Blind Runs:** verified `agy plugin install`, isolated `.agents/skills/brace-ds/` workspace (`HLo5UGGt1xr4hHHYdbg0RG`), and overflow-free 17-screen check across `zEKTDW52GxOIzrHZxxJyTO`, `jzINbRSxiH3oHDsoNyicWd`, and `bFnesb69aNT1RpI2kXj55c` after fixing `AI Prompt Chip` (`1:325`) on `03 / Lesson AI`.
- **Rules & Recipes (`SKILL.md`, `recipes.md`):** 23 iron rules + 7 UX rules + 12 self-contained Plugin API recipes (including `BackgroundScreen` modal overlay, `setReactionsAsync`, and text-overflow audit).
- **Designer Docs & Previews:** added [USAGE.md](USAGE.md) and 22 PNG previews in [docs/preview/](docs/preview/).
- **Installation:** `agy plugin install https://github.com/NurikBM/brace-design-plugins` or copy `plugins/brace/skills/brace-ds/` into `.agents/skills/brace-ds/`.
