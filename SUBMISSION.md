# Brace Design System Skill — Submission (`v1.5.1`)

- **Repository:** `https://github.com/NurikBM/brace-design-plugins` (`v1.5.1`)
- **Requirements:** Access to the published **Brace Mobile** Figma library and templates file (`X5s743ne0xaIgKKMMCRaTz`), from which the agent reads exact copy, spacing, and reference layouts by node ID.
- **Figma Library (`X5s743ne0xaIgKKMMCRaTz`):** 24 public components (43 variants), 18 icons, 32 `Theme` + 14 `Spacing & Sizing` tokens, 8 text styles, 16 `Templates` (`1:37`), and 54/54 competitor screenshots fitted (`scaleMode: FIT`) on `References` (`109:648`).
- **Track Flow Map (`Templates` `1:37`):** Compact tracks А–Г (`600 × 1200` grid) with `Card` annotations (`А1`–`Г3` + `Когда:`), 33 cloned `CONNECTOR` arrows (`CURVED` / `ELBOWED` / `STRAIGHT`, `strokeWeight 4`), `0` broken prototype links, and preserved `flowStartingPoints` (`11:15`, `18:382`).
- **Audit (`X5s743ne0xaIgKKMMCRaTz`):** `0` raw fills, `0` unstyled texts, `0` overflows across `Components` (`8:3`), `Templates` (`1:37`), `Tests` (`14:2`), and `0` unbound spacing / raw fills on all new annotation and track header layers.
- **Competitor Benchmarks (`benchmarks.md`):** Analyzed and human-approved all 54 unique screens (`да, 2026-12-10` across all 38 Mimo + 16 Codecademy Go rows) with Top-5 patterns ready for `v1.6.0`.
- **Rules & Recipes (`SKILL.md`, `recipes.md`):** 25 iron rules + 7 UX rules + 13 self-contained Plugin API recipes (including `CONNECTOR` cloning and overflow audit).
- **Installation:** `agy plugin install https://github.com/NurikBM/brace-design-plugins` or copy `plugins/brace/skills/brace-ds/` into `.agents/skills/brace-ds/`.
