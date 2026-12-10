# Brace Design System Skill — Submission (`v1.5.2`)

- **Repository:** `https://github.com/NurikBM/brace-design-plugins` (`v1.5.2`)
- **Requirements:** Access to the published **Brace Mobile** Figma library and templates file (`X5s743ne0xaIgKKMMCRaTz`), from which the agent reads exact copy, spacing, and reference layouts by node ID.
- **Figma Library (`X5s743ne0xaIgKKMMCRaTz`):** 24 public components (43 variants), 18 icons, 32 `Theme` + 14 `Spacing & Sizing` tokens, 8 text styles, 16 `Templates` (`1:37`), and 54/54 competitor screenshots fitted (`scaleMode: FIT`) on `References` (`109:648`).
- **Track Flow Map (`Templates` `1:37`):** Compact tracks А–Г (`600 × 1200` grid) with `Card` annotations (`А1`–`Г3`, `Когда:`, `Далее:`), 1 `Легенда` card, **6** adjacent `STRAIGHT` `CONNECTOR` arrows (`0` bounding-box overlaps), `0` broken prototype links, and preserved `flowStartingPoints` (`11:15`, `18:382`).
- **Audit (`X5s743ne0xaIgKKMMCRaTz`):** `0` raw fills, `0` unstyled texts, `0` overflows, `0` connector overlaps, and `0` unbound spacing on all new/modified layers; base library `unboundSpacing` (`Components: 62`, `Templates: 32`, `Tests: 38`) is documented as the `TopAppBar` `6 px` padding exception without modifying components.
- **Competitor Benchmarks (`benchmarks.md`):** Analyzed and human-approved all 54 unique screens (`да, 2026-12-10` across all 38 Mimo + 16 Codecademy Go rows) with Top-5 patterns ready for `v1.6.0`.
- **Rules & Recipes (`SKILL.md`, `recipes.md`):** 25 iron rules + 7 UX rules + 13 self-contained Plugin API recipes (including `CONNECTOR` cloning and overflow audit).
- **Installation:** `agy plugin install https://github.com/NurikBM/brace-design-plugins` or copy `plugins/brace/skills/brace-ds/` into `.agents/skills/brace-ds/`.
