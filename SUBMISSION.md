# Brace Design System Skill — Submission (`v1.5.0`)

- **Repository:** `https://github.com/NurikBM/brace-design-plugins` (`v1.5.0`)
- **Requirements:** Access to the published **Brace Mobile** Figma library and templates file (`X5s743ne0xaIgKKMMCRaTz`), from which the agent reads exact copy, spacing, and reference layouts by node ID.
- **Figma Library (`X5s743ne0xaIgKKMMCRaTz`):** 24 public components (43 variants), 18 icons, 32 `Theme` + 14 `Spacing & Sizing` tokens, 8 text styles, 16 `Templates` (`1:37`), and 43/54 uploaded competitor screenshots on `References` (`109:648`; 11 slots left un-uploaded by stop instruction).
- **Track Flow Map (`Templates` `1:37`):** Organized into tracks А–Г (`1100 × 1412` grid) with `Card` annotations (`А1`–`Г3` + `Когда:`), 33 cloned `CONNECTOR` arrows (`STRAIGHT`, `strokeWeight 4`), `0` broken prototype links, and preserved `flowStartingPoints` (`11:15`, `18:382`).
- **Audit (`X5s743ne0xaIgKKMMCRaTz`):** `0` raw fills, `0` unstyled texts, `0` overflows across `Components` (`8:3`), `Templates` (`1:37`), `Tests` (`14:2`), and `0` unbound spacing / raw fills on all new annotation and track header layers.
- **Competitor Benchmarks (`benchmarks.md`):** Analyzed 54 unique screens (38 Mimo, 16 Codecademy Go) with `[ИИ-гипотеза, требует апрува]` tags and Top-5 patterns for v1.6.0; `Проверка человеком` checklist left open in `test-log.md` and `benchmarks.md`.
- **Rules & Recipes (`SKILL.md`, `recipes.md`):** 25 iron rules + 7 UX rules + 13 self-contained Plugin API recipes (including `CONNECTOR` cloning and overflow audit).
- **Installation:** `agy plugin install https://github.com/NurikBM/brace-design-plugins` or copy `plugins/brace/skills/brace-ds/` into `.agents/skills/brace-ds/`.
