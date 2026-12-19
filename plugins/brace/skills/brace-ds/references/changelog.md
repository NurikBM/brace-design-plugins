# Changelog

## [2.0.2] - 2026-12-19

### Changed & Fixed (Full Latin `A–E` Migration + End-to-End Exam Simulation `code-snippets`)
- **Full Latin Track Code Migration (`A–E`, 0 gaps, Option 1):** migrated all `24` main product screens and lane headers from Cyrillic (`А–Г`, `Д`/`П3.0–П4`) to Latin (`A1–A3`, `B1–B4` + `B2.1–B3.3`, `C1` Lesson Save Default / `C2` Saved / `C2.1` Error / `C3` Practice Active, `D1–D4.2`, `E1–E2`) in `X5s743ne0xaIgKKMMCRaTz` (`Templates` `1:37`: `64` reactions, `0` broken, `4` `flowStartingPoints`; `Flow Map` `178:47`: `0` reactions; `Cover` `0:1`; `Read me` `4:2`), both FigJam boards ([FSnmPb83JJXK1OjSTTprmu](https://www.figma.com/board/FSnmPb83JJXK1OjSTTprmu), [zCJLKUXPAL8o1H6w0iG8Ms](https://www.figma.com/board/zCJLKUXPAL8o1H6w0iG8Ms)), and all `18` active repo docs/briefs (`0` stray Cyrillic codes outside historical `changelog.md`/`test-log.md` and `validate.md` anti-example). Preserved all Node IDs and `benchmarks.md` human-check dates.
- **Full Exam Card № 1 Simulation (`code-snippets`):** created [features/code-snippets/brief.md](../../../../../features/code-snippets/brief.md), [flow.mmd](../../../../../features/code-snippets/flow.mmd), FigJam [C48OiZiEXfR2yAk67lcKLM](https://www.figma.com/board/C48OiZiEXfR2yAk67lcKLM) (`2` lanes `A`/`B`, `7` screens, `3` codeless diamonds, `16` edges, `validate.md` Script 1 `errors: []`), and rehearsal page **`Feature · Code Snippets`** (`2017:219`) in `6bETSnBDP4kSBGaZnTRedT` with **`Code Snippets — mobile`** (`2017:567`, `7` screens `375×812`) & **`Code Snippets — web`** (`2018:914`, `7` screens `1440×1024`, `WebHeader` + `PageContainer` + `WebSidebar` + full-width `1280 px` `DataTable`). Fixed on the spot: `0` raw fills, `0` unstyled texts, `0` diagonals, `0` connector overlaps, `0` text/320 px overflows, `78/78` mobile & `176/176` web WCAG 2.2 AA contrast `PASS`, `11/11` mobile & `12/12` web touch targets `>= 44 px`.
- **Hardened Plugin Rules from Simulation Findings (`SKILL.md`, `idea-to-flow`, `arrows.md`, `recipes.md`, `validate.md`):**
  - Always set `fills = []` immediately after `figma.createAutoLayout()` (defaults to opaque `#FFFFFF`, breaking dark contrast `1.18:1` and `rawFills`).
  - Bottom-align `FilterRow` (`counterAxisAlignItems = "MAX"`) when pairing a labeled `Input` with a `Button`.
  - Multi-lane connector clearance: shift lane `Heading` into an empty column when a lane starts under an incoming `TOP` vertical arrow; place `Caption ·` right-top above `Note ·` (`cap.height + 16 + note.height < H/2 - 24`); add `Caption ·` to `findConnectorOverlaps` obstacles and per-lane row ordering in `validate.md` Script 2.
  - Check `section.x` after `generate_diagram` (`get_figjam`): back-edges can place section `B` left of `A` visually.
  - Added `importStyleByKeyAsync` fallback for `Label` text style in `Recipe 15`.

## [2.0.1] - 2026-12-18

### Added & Fixed (Path-Ordered Codes, Validator, WebSidebar/DataTable, Orthogonal Branches & Web Density)
- **Path-Ordered Latin Codes & User-Action Captions (`idea-to-flow`, `study-reminders`):** enforced strict Latin track codes (`^[A-Z]\d+(?:\.\d+)?$`, `A1`–`A5` matching the exam card) and left-to-right path numbering without gaps (`A1 · Reminders Empty` → `A2 · Schedule Setup` → `A3 · Schedule Saved` → `A4 · Reminders Loading`, branch `A5 · Save Error`), banned Cyrillic/mixed lookalike letters in new feature codes and system-state edge/caption labels (`no reminder set` → `opened Study Reminders in Settings` / `tapped Enable Reminders`), updated [features/study-reminders/brief.md](../../../../../features/study-reminders/brief.md), [flow.mmd](../../../../../features/study-reminders/flow.mmd), FigJam [zkKnOTUNHkdoF5ZlCfbuNK](https://www.figma.com/board/zkKnOTUNHkdoF5ZlCfbuNK), and added [validate.md](../../idea-to-flow/references/validate.md) (`Node.js` + `use_figma` 3-way validator).
- **Web Components (`X5s743ne0xaIgKKMMCRaTz`, `Components` `8:3`, published):** added `WebSidebar` (`225:234`, `280 px` = 3 cols, `Active=Item1..Item4`, `SectionTitle` + `Item1..Item4` props) and `DataTable` (`225:235`, `1280 px`, `HeaderRow` fixed to `FILL`, `Row1Badge..Row3Badge`), plus `Doc / WebSidebar` (`225:262`) & `Doc / DataTable` (`225:265`) with `0` raw fills/strokes/unstyled texts/unbound spacing; updated `keys.md`, `tokens.md`, `screens.md`, `components-matrix.md` (`29` components, `57` variants), `Rule 5`, `Rule 16`, and added web pattern Recipes `16`–`20` in [recipes.md](recipes.md).
- **Orthogonal Branch Routing & Typography (`arrows.md`, `Recipe 15`, `SKILL.md`):** branches (`А5`) now sit directly beneath their parent column and connect via straight vertical `BOTTOM → TOP` (or horizontal `RIGHT → LEFT`) arrows with `0` diagonals; raised `CONNECTOR` labels to `16 px` and `Note ·` `Meta` to `Label` (`14/20`).
- **Rebuilt Rehearsal (`6bETSnBDP4kSBGaZnTRedT`, `2004:144`):** rebuilt `Study Reminders — mobile` (`2010:729`) & `Study Reminders — web` (`2012:881`, `WebSidebar` + `DataTable` + `2–3` columns with no empty lower half + explicit day labels & text status on `Heatmap`); `validate.md` Scripts 1 & 2 passed with `errors: []`, `0` diagonals, `0` raw values, `0` `320 px` overflows, `45/45` mobile & `150/150` web contrast `PASS`, `12/12` mobile & `15/15` web touch targets `>= 44 px`.

## [2.0.0] - 2026-12-18

### Breaking Changes (4-Skill Pipeline: `brace-brainstorm` → `product-brainstorming` + `grilling` + `idea-to-flow` + `brace-ds`)
- **Removed `brace-brainstorm`, Added 3 Skills:** replaced `plugins/brace/skills/brace-brainstorm/` with unmodified third-party `product-brainstorming/` (Apache-2.0) and `grilling/` (MIT + `agents/openai.yaml`), plus `idea-to-flow/` ([SKILL.md](../../idea-to-flow/SKILL.md), updated [brief-template.md](../../idea-to-flow/references/brief-template.md) with `Решения` & `Платформы`, [flow-rules.md](../../idea-to-flow/references/flow-rules.md)). Added repository [LICENSE](../../../../../LICENSE) (Apache-2.0, `Copyright 2026 NurikBM`) and `Third-party skills` section in [README.md](../../../../../README.md).
- **Version Bump `2.0.0`:** updated `.claude-plugin/marketplace.json`, `plugins/brace/.claude-plugin/plugin.json`, `idea-to-flow/SKILL.md`, `brace-ds/SKILL.md`, `README.md`, `USAGE.md`, `SUBMISSION.md`, `DEFENSE.md`, and `changelog.md`.

### Added & Changed (Web Layer `1440×1024`, Flow-to-Design, WCAG 2.2, UX Rationale & Rehearsal)
- **Web Components (`X5s743ne0xaIgKKMMCRaTz`, `Components` `8:3`, published):** added `WebHeader` (`218:264`, `COMPONENT_SET`, `Active=Courses|Practice|Profile|None`, `1440×72`, `1280 px` inner row, `48 px` tabs, exposed `PlanBadge` & `UserAvatar`) and `PageContainer` (`218:265`, `COMPONENT`, `1440×952`, 12-col stretch grid `offset: 80`, `gutter: 24`, `maxWidth: 1280`) + `Doc / WebHeader` (`218:266`) & `Doc / PageContainer` (`218:269`). Zero new tokens needed; `0` raw fills/strokes/unstyled texts/unbound spacing.
- **Flow-to-Design & References (`brace-ds`):** generalized `Rule 24`, updated `Rule 5` & `Rule 28`, added section **`Flow to design: секции, дорожки, стрелки`** (`SECTION` «`<Фича> — mobile/web`», `When:` in EN, cross-screen data, `<Раздел> / <код> · <название> · mobile|web`), added [Recipe 15](recipes.md#15-build-feature-section-lanes-captions--cloned-connectors) (`use_figma` section builder + `102:495` `CONNECTOR` cloner + `findConnectorOverlaps`), and updated `keys.md`, `tokens.md`, `screens.md`, `arrows.md`, and `components-matrix.md` (`27` public components, `53` variants).
- **Defense & WCAG 2.2:** created [rationale.md](rationale.md) mapping `SKILL.md` rules ↔ layout elements ↔ UX laws (`Fitts`, `Hick`, `Jakob`, `Miller`, `Proximity`, `Von Restorff`, `Postel`) / WCAG 2.2; upgraded [accessibility.md](accessibility.md) to WCAG 2.2 AA (`294` texts on `24` `Templates`, SC `2.5.8`, `2.4.11`, `3.3.7`, `3.3.8`, `2.5.7`).
- **4-Skill Rehearsal (`study-reminders`) in Duplicate `6bETSnBDP4kSBGaZnTRedT`:** ran end-to-end pipeline (`3 min 10 sec`), created [features/study-reminders/brief.md](../../../../../features/study-reminders/brief.md) + [flow.mmd](../../../../../features/study-reminders/flow.mmd) + FigJam [zkKnOTUNHkdoF5ZlCfbuNK](https://www.figma.com/board/zkKnOTUNHkdoF5ZlCfbuNK), built `Study Reminders — mobile` (`2004:624`) & `Study Reminders — web` (`2004:970`), verified `0` connector overlaps, `0` raw values, `0` `320 px` reflow overflows, `45/45` mobile & `71/71` web contrast `PASS`, and patched `flow-rules.md` (`create_new_file` before `generate_diagram`, `get_figjam` `nodeId: "0:1"`), `SKILL.md` (`Rule 28` + right-top `Note` placement), and `recipes.md` (`page.backgrounds` raw vs `section.fills` token) from rehearsal findings.

## [1.10.1] - 2026-12-12

### Fixed (Одностраничный сквозной прототип ядра, `Flow Map` без реакций и чистка документации)
- **Единая страница кликабельного прототипа (`Templates` `1:37`):** перенесены без пересоздания (с сохранением Node ID `176:43`, `176:90`, `176:205`, `176:136`) экраны `П3.0`, `П3`, `П3.1` и `П4`, их заголовки, аннотации и стрелки `176:264`, `176:268`, `176:272` с удалённой страницы `Feature · Practice` (`176:35`) в новую дорожку `Д · Закрепление (ядро)` на `Templates`; дорожки `В` и `Г` сдвинуты вниз на `+2400 px`.
- **Сквозной путь ядра без тупиков:** стартовая точка `Core Flow (E2E)` (`11:15`, `01 / Login`) замкнута по маршруту `А1 → А2 → А3 → Б1 → Б2 → Б3 → Б3.1 → Б4 → П3.0 → П3 → П4 → Б2` (`20` достижимых экранов от `Core Flow (E2E)`, `64` реакции `ON_CLICK`, `0` битых реакций, `13` кнопок `BACK`, в `BottomTabBar` работают вкладки `Courses`/`Practice`/`Profile`, `Б4` «Next Lesson» ведёт на `Б1`, `В2` Subscription ведёт на `09 / Plans`).
- **Альтернативные стартовые точки (`Alt · *`):** добавлены отдельные `flowStartingPoints` с рабочими выходами вперёд без подмены основной логики — `Alt · Quiz Success` (`177:723`, `18 / Quiz Success`), `Alt · Save Error` (`176:205`, `П3.1`), `Alt · Checkout Error` (`177:832`, `20 / Checkout Error`). Единственный недостижимый фрейм на `Templates` — переходный скелетон `14 / Skeleton` (`46:484`).
- **Статичная обзорная карта `Flow Map` (`178:47`):** снята стартовая точка `End-to-End Core Flow` и удалены все `28` реакций на миниатюрах `0.5×`; под шапку добавлен инстанс `Heading` (`Level=H2`, `193:1753`): «Карта без прототипа. Кликабельный путь: Templates → Present → Core Flow (E2E)».
- **Единственная текстовая правка UI:** в карточке `П4` (`176:185`) исправлена капитализация `"Python Fundamentals • Review return Statements"` → `"Python Fundamentals • Review return statements"`; `0` новых сырых заливок, `0` нестилизованных текстов, `0` пересечений стрелок на `Templates` и `Flow Map`.
- **Синхронизация артефактов:** обновлены `Cover` (`8:6`, `175:1227`), `Read me` (`4:5`), `flows.md`, `screens.md`, `arrows.md`, `states-matrix.md`, `components-matrix.md`, `SKILL.md`, `plugin.json`, `marketplace.json`, `DEFENSE.md`, `SUBMISSION.md`, `README.md`, `USAGE.md`, `features/*/brief.md`, `changelog.md` и `test-log.md`.

## [1.10.0] - 2026-12-12

### Added & Changed (Single-File Consolidation, Core Loop, `Flow Map` & State Matrix)
- **Core Loop & Metric Hypothesis (`Cover`, both briefs, `DEFENSE.md`):** defined product core *«Закрепление после ошибки»* (`Quiz Б3 → Feedback Б3.1 → Result Б4 → Save to Practice П3.0/П3 → Practice Active П4 → Start Practice → Lesson Б2 / Quiz Б3`) and metric hypothesis (`[гипотеза, требует одобрения человека]`). Added FigJam links and `[Архив]` mark for `ONxeQLa5r1EXiN5gSDHU6g` on `Cover` (`8:4`).
- **Single-File Consolidation (`X5s743ne0xaIgKKMMCRaTz`):**
  - Created `Feature · Practice` (`176:35`) rebuilt strictly from local components (`54` instances, `0` detached, `0` raw fills, `0` unstyled text, `0` `320 px` overflows) with unified data (`Python Fundamentals`, `Lesson 4: Functions`, `75% complete`).
  - Eliminated duplicate screens (`П1` merged into `Г1 · 06 / Empty State`, `П2` merged into `Б1 · 02 / Course List`, `Г2 · 14 / Skeleton` linked to `Б1`).
  - Moved `Check / 320px & Long Text` off the flow map onto `Tests` (`14:2`) as `Test 34 / Check 320px & Long Text` (`176:862`). Marked `ONxeQLa5r1EXiN5gSDHU6g` page `17:452` as `[Архив]`.
- **State Screens & Prototype End-to-End (`Templates` `1:37` + `Feature · Practice` `176:35`):**
  - Added 5 core/checkout state screens using only existing 25 components: `П3.0 · Lesson Save (Default)` (`176:43`), `П3.1 · Lesson Save (Error)` (`176:205`), `Б3.3 · 18 / Quiz Success` (`177:723`), `В4.1 · 19 / Checkout Success` (`177:785`), `В4.2 · 20 / Checkout Error` (`177:832`). Fixed `06 / Empty State`, `13 / Exit Modal`, `05 / Quiz Result` (`Save to Practice`), and `11 / Checkout` reactions (`Templates`: `20` screens, `48` reactions, `0` broken).
- **Full `Flow Map` (`178:47`) & FigJam Updates:**
  - Built `Flow Map` (`178:47`) with `24` `0.5×` miniatures, `32` `STRAIGHT` arrows (`7` Core Loop `accent/primary`, `25` off-core `border/strong`, `0` screen overlaps), and unbroken single-page prototype `End-to-End Core Flow` (`28` reactions, `0` broken).
  - Rebuilt both FigJam boards ([FSnmPb83JJXK1OjSTTprmu](https://www.figma.com/board/FSnmPb83JJXK1OjSTTprmu) `29` shapes / `35` arrows; [zCJLKUXPAL8o1H6w0iG8Ms](https://www.figma.com/board/zCJLKUXPAL8o1H6w0iG8Ms) `10` shapes / `10` arrows) with start/end ovals, decision diamonds, and without `Г3`.
- **Docs & State Matrix:** created [states-matrix.md](states-matrix.md) (`24 × 8`), rewrote [arrows.md](arrows.md) (`«Далее:»` only as duplicate), updated `flows.md`, `screens.md`, `components-matrix.md`, both briefs + `.mmd`, `DEFENSE.md`, `SUBMISSION.md`, `README.md`, `USAGE.md`, and `test-log.md`.

## [1.9.1] - 2026-12-12

### Fixed & Polished (Pre-Submission Release: Cover/Docs Sync, `Heading` Headers, `Cheat Sheet` BACK & Arrow `Б3.1→Б4`)
- **Figma `Brace Mobile` (`X5s743ne0xaIgKKMMCRaTz`):**
  - Updated `Cover` (`8:6`) to `v1.9.1 • 2026-12-12` with current scale (`25 components • 19 icons • 81 variables • 18 templates`) and updated `Read me` (`4:5`) inventory totals.
  - Added `Description` to `Navigation / Settings` (`143:930`) on `Foundations` (`8:2`) and `Feedback Banner` (`143:957`) on `Components` (`8:3`), and added token-bound `Doc / Feedback Banner` (`168:289`, `520 × 118`) on `Components`.
  - Replaced 5 raw `TEXT` lane headers (`108:598`–`108:602`) on `Templates` (`1:37`) with `Heading Level=H2` instances (`168:830`–`168:842`), changed `17 / Cheat Sheet` `Close` (`144:703`) from `CLOSE` to `BACK` so it returns properly under `NAVIGATE`, and rebound arrow `138:667` from `04→05` to `16 / Quiz Feedback (144:589) → 05 / Quiz Result (11:129)` (`Стрелка · Нажал «Continue»`, `0` bounding-box overlaps).
- **Figma `Empty Practice` (`ONxeQLa5r1EXiN5gSDHU6g`):**
  - Renamed `Page 1` (`0:1`) to `_service`.
  - In section `17:453` (`П · Практика — сценарии`, `2303 × 1414`), added section header `Heading Level=H1` (`34:595`), replaced raw `TEXT` `Дорожка П · Практика` (`17:454`) with `Heading Level=H2` (`34:598`), and renamed frames `П1`–`П4` to `Практика / П1–П4 · <Screen> · тёмная` (`58` instances, `0` detached, `0` overlaps, `0` unstyled texts).
- **Skills & Repo Sync:** added `keywords` to `plugin.json`, added Claude Code `## Обновление` instructions to `README.md`, explicitly mandated `Heading` headers and `<Раздел> / <код> · <название> · тёмная` naming in `Rule 24` (`SKILL.md`) & `arrows.md`, removed stale `v1.9.0` sign-off / placeholder wording in `SUBMISSION.md` & `DEFENSE.md`, re-exported `docs/preview/templates-overview.png` & `docs/preview/empty-practice-section.png`, and synced `v1.9.1` across manifests, skills, and references.

## [1.9.0] - 2026-12-11

### Added & Fixed (Defense Release: FigJam Cleanup, WCAG 2.1 Audit & Component Matrix)
- **FigJam Board Cleanup ([FSnmPb83JJXK1OjSTTprmu](https://www.figma.com/board/FSnmPb83JJXK1OjSTTprmu)):** rebuilt board with **18** screen nodes, **16** clean forward-only arrows (merging `А1→Б1` and `А3→Б1`), and **1** `Легенда` sticky note (`BottomTabBar`, `BACK`, `Sign Out / Выйти`, modal close, and returns to `Б1`). **Correction:** earlier `v1.7.0`/`v1.8.0` claims of a clean 2D grid with `39` readable connectors on the board were inaccurate due to label collisions around hub `Б1` and `А1`/`А2`. Updated [flows.md](flows.md), [arrows.md](arrows.md), [README.md](../../../../../README.md), [SUBMISSION.md](../../../../../SUBMISSION.md), and [features/quiz-feedback/brief.md](../../../../../features/quiz-feedback/brief.md).
- **Accessibility Audit ([accessibility.md](accessibility.md)):** checked all `229` visible `TEXT` nodes across `18` `Templates` (`1:37`): `227` PASS, `2` FAIL (`3.48:1`, `Button State=Disabled` `text/disabled` on `bg/elevated` in `04 / Quiz` & `17 / Cheat Sheet` — known limitation exempted by WCAG 1.4.3), `0` undefined backgrounds, and `0` touch-target violations (`< 44×44 px`).
- **Component Matrix ([components-matrix.md](components-matrix.md)):** documented all `25` public components, variant properties, `Default / Disabled / Error / Selected / Loading` coverage, `Templates` instance/screen counts, `Tests` coverage, and known gaps.
- **Defense Pack & Usability Template:** added [DEFENSE.md](../../../../../DEFENSE.md) (`За 60 секунд`, `Как делалась работа`, `Демо за 3 минуты`, `Ограничения`, `10 вероятных вопросов`, `[заполнит человек]` placeholder) and empty [usability-notes.md](../../../../../usability-notes.md).

### Audit Metrics (`Templates` `1:37`: Before `v1.8.0` -> After `v1.9.0`)
- `screens: 18 -> 18`, `reactions: 39 -> 39`, `brokenLinks: 0 -> 0`, `Templates` `STRAIGHT` arrows `8 -> 8`, `connOverlaps: 0 -> 0`, `flowStartingPoints: ["11:15", "18:382"]`; FigJam `FSnmPb83JJXK1OjSTTprmu` arrows `39 -> 16` (+ `1` `Легенда` sticky); broken `.md` relative links `0 -> 0`.

## [1.8.0] - 2026-12-10

### Fixed & Polished
- **Broken Relative Links (`changelog.md`):** fixed `19` broken relative markdown links (`../../../../` → `../../../../../` for repo root and `../../SKILL.md` → `../SKILL.md`), achieving `0` broken relative links across all repository Markdown files.
- **Skill Consistency (`SKILL.md`, `README.md`, `USAGE.md`, `SUBMISSION.md`):** updated stale `Rule 1` `unboundSpacing` numbers (`Templates 32 -> 36`, `Tests 38 -> 48`), aligned `Порядок работы` with `Rule 28` (`brief.md` + `get_figjam`), documented Antigravity manual multi-skill installation (`brace-brainstorm/` + `brace-ds/`), and added sandbox import fallback guidance after confirming `Action / Search` (`8bd1503a...`) & `text/secondary` (`8d072489...`) are published in `Brace Mobile` via `search_design_system`.
- **FigJam Full Flow (`FSnmPb83JJXK1OjSTTprmu`):** separated `В2 → А1` (`Нажал «Sign Out» в настройках`) into the empty corridor between `Б1` and `Б2` (`TOP → BOTTOM`) so its label no longer touches `В1 → А1` (`Нажал «Выйти» из профиля`).

## [1.7.0] - 2026-12-10

### Added & Changed (Idea-to-Layout Workflow: `brace-brainstorm` + FigJam + `arrows.md`)
- **Human Sign-Off Reconciliation (former `v1.6.2` documentation patch):** filled `2026-12-10 | подтвердил пользователь` across the 4 checked rows in [test-log.md](test-log.md) (`## Проверка человеком`) and marked `v1.6.1` human visual sign-off completed in [SUBMISSION.md](../../../../../SUBMISSION.md).
- **New Skill `brace-brainstorm`:** added `brace-brainstorm/SKILL.md` (triggers: `брейншторм`, `идея`, `новая фича`, `сценарий`, `флоу`, `блок-схема`, `feature brief`; 8-step flow starting with 1-by-1 framing questions, `5+` options incl. subtract, assumption check, `"ок"` gate), `brief-template.md`, and `flow-rules.md` *(replaced by [idea-to-flow](../../idea-to-flow/SKILL.md) in `v2.0.0`)*.
- **Feature Briefs & Editable FigJam Boards:**
  - Added backdated brief [features/quiz-feedback/brief.md](../../../../../features/quiz-feedback/brief.md) + [flow.mmd](../../../../../features/quiz-feedback/flow.mmd) (`Б3`–`Б4`) grounded in `benchmarks.md` and `screens.md`.
  - Generated & refined editable FigJam boards: [Brace Mobile — All 18 Screens & 39 Flows](https://www.figma.com/board/FSnmPb83JJXK1OjSTTprmu) (`18/18` screens, `4` sections arranged cleanly in 2D grid, `39/39` transitions matching `flows.md`), and [Brace Empty Practice Flow (П1-П4)](https://www.figma.com/board/zCJLKUXPAL8o1H6w0iG8Ms) (`6` nodes, `5` connectors, expanded `296 px` clear horizontal gaps).
  - Created [features/empty-practice/brief.md](../../../../../features/empty-practice/brief.md) + [flow.mmd](../../../../../features/empty-practice/flow.mmd) (`П1`–`П4`) after user `"ок"`.
  - Fixed sandbox screen `01 / Forgot Password` (`2:273` in `ONxeQLa5r1EXiN5gSDHU6g`): switched `Input` (`2:290`) `layoutSizingVertical` `FIXED (76 px) -> HUG (92 px)`, giving clean `12 px` (`space/sm`) gap above `Send Reset Link` (`2:298`).
  - Upgraded `Empty Practice (v1.7.0)` (`17:453` in `ONxeQLa5r1EXiN5gSDHU6g`) from fallback vectors to **live cloned `CONNECTOR`s** (`25:586`, `25:590`, `25:594`) from user sample `21:674` (`0` overlaps).
- **Design Skill Extensions (`brace-ds`):** created [arrows.md](arrows.md) (`CONNECTOR` cloning rules, `Далее:`/`Легенда` handling, sandbox fallback `Line`/`Vector` rule), updated `Rule 24`, added **`Rule 28`** (mandatory brief + FigJam lookup before building feature screens), updated `SKILL.md` `description` triggers (`flow, секция, сценарий по брифу`), and updated [SUBMISSION.md](../../../../../SUBMISSION.md), [README.md](../../../../../README.md), and [USAGE.md](../../../../../USAGE.md).

### Audit Metrics (Before `v1.6.1` -> After `v1.7.0`)
- **System & Skills:** skills `1 -> 2` (`brace-brainstorm`, `brace-ds`), iron rules `27 -> 28`, feature briefs `0 -> 2`, live FigJam boards `0 -> 2`.
- **`X5s743ne0xaIgKKMMCRaTz` (`Templates` `1:37`):** `screens: 18 -> 18`, `reactions: 39 -> 39`, `brokenLinks: 0 -> 0`, `STRAIGHT` arrows `8 -> 8`, `connOverlaps: 0 -> 0`, `rawFills: 0 -> 0`, `rawStrokesUI: 0 -> 0`, `unstyledTexts: 0 -> 0`, `textOverflow: 0 -> 0`, `unboundSpacing: 36 -> 36` (`TopAppBar` `6 px`).
- **Blind Verification (`ONxeQLa5r1EXiN5gSDHU6g`, section `17:453` `empty-practice`):** `4` screens (`П1`–`П4`), `56` instances (`0` detached), `4` reactions (`0` broken), `rawFills: 0`, `rawStrokes: 0`, `unstyledTexts: 0`, `textOverflow: 0` (`375 px` & `320 px`), `verticalOverflow: 0`, `arrowOverlaps: 0`, `blockOverlaps: 0`, `unboundSpacing: 8` (`TopAppBar` `6 px` exception), `0` unbound spacing on custom wrappers/notes/labels; exported `docs/preview/empty-practice-*.png`.

## [1.6.1] - 2026-12-10

### Governance Lock & Fixes
- **Pre-Commit Governance Lock:** added [AGENTS.md](../../../../../AGENTS.md), [.githooks/pre-commit](../../../../../.githooks/pre-commit), [scripts/install-hooks.ps1](../../../../../scripts/install-hooks.ps1), [scripts/install-hooks.sh](../../../../../scripts/install-hooks.sh), and documented hook setup + `BRACE_ALLOW_UNCHECKED=1` in [README.md](../../../../../README.md) & [USAGE.md](../../../../../USAGE.md). Commits are blocked whenever any row in `test-log.md` (`## Проверка человеком`) has an empty `Проверено (да/нет)` cell.
- **Templates (`X5s743ne0xaIgKKMMCRaTz`, `Templates` `1:37`):** fixed `17 / Cheat Sheet` (`144:642`) `Heading` (`144:682`) vertical sizing `FIXED (60 px) -> HUG (24 px)`, removing the `36 px` empty gap above `def greet(name):` (`48 px -> 12 px` `space/sm` gap, `CheatSheetDialog` `144:681` height `354 -> 318 px`); verified `"Quick Check"` fits single-line at `320 px` (`111 px` text in `176 px` slot) on `16 / Quiz Feedback` (`144:589`) & `17 / Cheat Sheet` (`144:642`); kept `09 / Plans` (`18:382`) unchanged per human review decision.
- **Prototype Audit & Previews:** verified prototype chains `04 → 16 → 05`, `04 → 17 → 04`, and `07 → 12 → 07` (noting `NAVIGATE` on modal open vs `CLOSE` due to Figma Plugin API `overlayPositionType` limitation); re-exported `docs/preview/17-cheat-sheet.png` and `docs/preview/templates-overview.png`.

### Audit Metrics (Before `v1.6.0` -> After `v1.6.1`)
- **Scale & Flow Integrity (`Templates` `1:37`):** `screens: 18 -> 18`, `reactions: 39 -> 39`, `brokenLinks: 0 -> 0`, `STRAIGHT` arrows `8 -> 8`, `connOverlaps: 0 -> 0`, `flowStartingPoints: ["11:15", "18:382"]`.
- **Quality (`Components` / `Templates` / `Tests`):** `rawFills: 0 -> 0`, `rawStrokes: 0 -> 0` (excluding `CONNECTOR` nodes: `3` on `Components`, `8` on `Templates`), `unstyledTexts: 0 -> 0`, `overflows: 0 -> 0`. Base `unboundSpacing` exception (`TopAppBar` `6 px` padding + `COMPONENT_SET` wrappers): `62 -> 62` (`Components`), `36 -> 36` (`Templates`), `48 -> 48` (`Tests`).

## [1.6.0] - 2026-12-10

### Added & Changed (All 5 Approved Benchmark Patterns)
- **Components & Icons (`X5s743ne0xaIgKKMMCRaTz`, `Components` `8:3` & `Foundations` `8:87`):**
  - Added `Navigation / Settings` (`143:930`, key `5d5bf936854f56d369ee3980a0926519fbc10e45`, icons `18 -> 19`).
  - Added `Result = None | Success | Error` variant property to `Option Card` (`18:317`: 4 new variants `143:933`..`143:942` using `status/success[-subtle]` & `status/error[-subtle]`; preserved keys of `18:311` and `18:314`).
  - Added new `COMPONENT_SET` `Feedback Banner` (`143:957`, key `c9c1ea3b83812df96e48dee060aae46431582032`, `Tone=Success|Error`, `Title#143:8`, `Body#143:11`, public components `24 -> 25`).
  - Added `Show Trailing Action#143:14` (`BOOLEAN`, default `false`) and `Trailing Icon#143:15` (`INSTANCE_SWAP`) to `TopAppBar` (`9:133`, preserving key `2c0af8...`).
  - Added `Test 29`–`Test 33` (`143:1057`, `143:1094`, `143:1137`, `144:1242`, `144:1293`) on `Tests` (`14:2`).
- **Templates (`1:37`, `16 -> 18` screens):**
  - Updated `04 / Quiz` (`11:97` — Submit in `Disabled` state + `BookOpen` cheat-sheet action), `05 / Quiz Result` (`11:129` — 3 KPI `MetricsRow` + `ConceptSummaryList` with `Success`/`Error` badges), `07 / Profile` (`11:180` — `Settings` gear navigation), `09 / Plans` (`18:382` — 4 Pro benefit check items + risk reassurance caption), `11 / Checkout` (`46:396` — risk reassurance caption), `12 / Settings` (`46:428` — `Privacy Policy`, `Terms of Service`, `Restore Subscription`, `Delete Account` via error tokens, `Brace v1.6.0`).
  - Added `16 / Quiz Feedback` (`144:589`, `Б3.1`) and `17 / Cheat Sheet` (`144:642`, `Б3.2`), re-arranged Track Б branches cleanly (`0` overlaps), added `Аннотация · Б3.1`/`Б3.2` and `2` new `STRAIGHT` arrows (`16→17`, `07→12`).
- **Docs & Rules:** added Rules **26** & **27** ([SKILL.md](../SKILL.md)), Recipe **14** ([recipes.md](recipes.md)), updated [keys.md](keys.md), [icons.md](icons.md), [screens.md](screens.md), [flows.md](flows.md), [benchmarks.md](benchmarks.md), [test-log.md](test-log.md), [README.md](../../../../../README.md), [SUBMISSION.md](../../../../../SUBMISSION.md), and exported updated PNGs in `docs/preview/`.

### Audit Metrics (Before `v1.5.2` -> After `v1.6.0`)
- **Scale:** public components `24 -> 25`, variants `43 -> 49`, icons `18 -> 19`, templates `16 -> 18`, tests `28 -> 33`, prototype reactions `33 -> 39`, `STRAIGHT` arrows `6 -> 8`.
- **Quality (`Components` / `Templates` / `Tests`):** `rawFills: 0 -> 0`, `rawStrokes: 0 -> 0`, `unstyledTexts: 0 -> 0`, `overflows: 0 -> 0`, `connOverlaps: 0 -> 0`, `blockOverlaps: 0 -> 0`, `brokenLinks: 0 -> 0`, old keys preserved (`mismatchedKeys: 0`). Base `unboundSpacing` exception (`TopAppBar` `6 px` padding + `COMPONENT_SET` wrappers): `62 -> 62` (`Components`), `32 -> 36` (`Templates`), `38 -> 48` (`Tests`); `0` unbound spacing in all new custom frames.
- **Blind Verification (`ONxeQLa5r1EXiN5gSDHU6g`):** `12:423` (`Quiz Wrong Feedback`) and `12:489` (`Plans Benefits`) built from published keys & audited at `375×812` and `320×812` (`0` defects).

## [1.5.2] - 2026-12-10

### Fixed & Changed
- **Zero-Overlap Adjacent Flow Map (`Templates` `1:37` in `X5s743ne0xaIgKKMMCRaTz`):** removed all 33 tangled connectors (`CURVED: 16`, `ELBOWED: 11`, `STRAIGHT: 6`) and kept **6** non-overlapping horizontal `STRAIGHT` connectors (`А1→А2`, `А2→А3`, `Б1→Б2`, `Б2→Б3`, `Б3→Б4`, `В3→В4`; `213 × 41 px`, inside the `225 px` column gutter). Moved `Г3` (`11:212`) back to `col 2` (`x = 1200`).
- **Text Routing (`Далее:` + `Легенда`):** added explicit `Далее: ...` transitions inside 10 annotation `Card` `Meta` slots covering **14** non-adjacent reactions (`А1→Б1`, `А3→Б1`, `Б2→Б2.1/Б2.2`, `Б3→Б2.2`, `Б2.2→Б2`, `Б4→Б1`, `В1→А1`, `В2→А1`, `В4→Б1`, `Г2→Б1`), and added 1 top-left `Легенда · Навигация и возврат` `Card` (`x = -440, y = 0`) covering **13** `BottomTabBar` + `BACK` reactions (`33/33` coverage).
- **Skill & Reference Sync ([SKILL.md](../SKILL.md), [recipes.md](recipes.md), [flows.md](flows.md), [test-log.md](test-log.md)):** rewrote Rule 24 (`STRAIGHT` adjacent forward arrows + `Далее:` + `Легенда`, `0` bounding-box overlaps criterion), added `classifyReaction` & `findConnectorOverlaps` to Recipe 13, added `Показ` column & `Известные пробелы` to `flows.md`, corrected the inaccurate `v1.5.1` overlap claim (`10` frame overlaps before -> `0` after), and documented base `TopAppBar` `6 px` padding exception (`Components: 62`, `Templates: 32`, `Tests: 38` unboundSpacing). Re-exported `docs/preview/templates-overview.png` and `track-*.png`.

### Audit Metrics (`Templates` `1:37`: Before `v1.5.1` -> After `v1.5.2`)
- **Connectors:** `33` (`CURVED: 16, ELBOWED: 11, STRAIGHT: 6`) -> `6` (`STRAIGHT: 6`)
- **Bounding-Box Overlaps (excl. endpoints):** `10` screen overlaps (`18` incl. annotations/headers) -> **`0`**
- **Canvas Bounds:** `3504 × 6187 px` (`minX: -853`) -> **`2615 × 5856 px`** (`minX: -440`)
- **New/Modified Layers:** `0` raw fills, `0` raw strokes, `0` unstyled text, `0` unbound spacing, `0` text overflows; `33` reactions, `0` broken links, `flowStartingPoints` (`11:15`, `18:382`) preserved.

## [1.5.1] - 2026-12-10

### Fixed & Improved
- **Compact `Templates` Flow Map (`1:37` in `X5s743ne0xaIgKKMMCRaTz`):** compacted track grid from `1100 × 1412` (`~8100 × 6700 px`) to `600 × 1200` (`~3506 × 6191 px`) with track headers aligned in 1 line above each track's leftmost screen and `0` screen/annotation changes (`33` reactions, `0` broken links, `flowStartingPoints` `11:15`, `18:382`).
- **Flexible Connector Routing (`33` `CONNECTOR`s):** re-routed the 33 cloned connectors using `CURVED` (`127:148`), `ELBOWED` (`102:495`), and `STRAIGHT` (`102:496`) so back-links arc overhead or along outer lanes without overlapping forward arrows (`newRawFills: 0`, `newRawStrokes: 0`, `newUnstyled: 0`, `newUnbound: 0`). Updated `Rule 24` in `SKILL.md` and re-exported `docs/preview/templates-overview.png` and `track-*.png`.
- **Competitor `References` Frame Fitting (`109:648` & [references/benchmarks.md](benchmarks.md)):** transferred the user-uploaded images (`11` remaining slots `109:673`..`109:761` + `2` child duplicates in `109:669`, `109:671`) cleanly into `slot.fills` (`scaleMode: "FIT"`) and removed temporary child rectangles (`54/54` filled, `0` extra children). Recorded human approval (`да, 2026-12-10`) across all 54 benchmark hypotheses and Top-5 v1.6.0 patterns.

## [1.5.0] - 2026-12-10

### Added
- **Tracks & Screen Codes ([references/screens.md](screens.md), [references/flows.md](flows.md)):** added screen codes (`А1`–`Г3`), `"Когда:"` user-trigger descriptions, and `Код источника` / `Код цели` / `Подпись стрелки` columns across all 33 reactions.
- **Templates Flow Map (`Templates` `1:37` in `X5s743ne0xaIgKKMMCRaTz`):** arranged the 16 unchanged screen frames into tracks А–Г (`1100 × 1412` spacing), added 5 track headers (`H1`), 16 `Card` annotations (`А1`–`Г3` + `Когда:` + note), and **33** cloned `CONNECTOR` nodes (`STRAIGHT`, `strokeWeight 4`, `ARROW_LINES` end cap, token strokes & caption pills) matching all 33 reactions.
- **Competitor References (`References` page `109:648` & [references/benchmarks.md](benchmarks.md)):** added `_refs_raw/` to `.gitignore`, created 54 unique slots on `References` and uploaded 43/54 local screenshots (`31 Mimo + 12 Codecademy Go`; 11 slots left un-uploaded by user stop instruction; deduplicated 1 exact MD5 duplicate `12.47.03 (2).jpeg`), visually inspected all 55 frames in batches, documented `[ИИ-гипотеза, требует апрува]` decisions and Top-5 best practices for v1.6.0.
- **Skill Rules & Audit/Connector Recipes ([SKILL.md](../SKILL.md), [references/recipes.md](recipes.md), [references/test-log.md](test-log.md)):** added Rules **24** & **25**, Recipe **13** (self-contained `CONNECTOR` cloning with explicit error guard), empty `Проверка человеком` checklist in `test-log.md`, and track preview PNGs in `docs/preview/` (`templates-overview.png`, `track-*.png`).

### Verification Audit (Before -> After in `X5s743ne0xaIgKKMMCRaTz`)
- `Components` (`8:3`): `rawFills: 0 -> 0`, `rawStrokes: 2 -> 2` (`102:495`, `102:496`), `unstyledTexts: 0 -> 0`, `unboundSpacing: 62 -> 62`, `overflows: 0 -> 0`.
- `Templates` (`1:37`): `rawFills: 0 -> 0`, `rawStrokes: 0 -> 0`, `unstyledTexts: 0 -> 0`, `unboundSpacing: 32 -> 32` (`TopAppBar`), `overflows: 0 -> 0`; **new layers (headers, 16 `Card` annotations, 33 `CONNECTOR`s): `0` raw fills, `0` raw strokes, `0` unstyled text, `0` unbound spacing, `0` overflows**; `33` prototype reactions, `0` broken links, `flowStartingPoints` preserved (`11:15`, `18:382`).
- `Tests` (`14:2`): `rawFills: 0 -> 0`, `rawStrokes: 0 -> 0`, `unstyledTexts: 0 -> 0`, `unboundSpacing: 38 -> 38` (`TopAppBar`), `overflows: 0 -> 0`.

## [1.4.2] - 2026-11-28

### Fixed
- **`X5s743ne0xaIgKKMMCRaTz` (`15 / Lesson AI` `46:521` & `Test 11 / Lesson AI Open` `20:185`):** set `layoutSizingHorizontal = "FILL"` (`343 px`) on `AI Prompt Chip` (`46:539`, `20:197`) to eliminate text overflow (`"Why does range(3) stop at 2?"`).
- **Main File Overflow Scan:** scanned all 16 `Templates` (`1:37`) and all 28 `Tests` (`14:2`) frames in `X5s743ne0xaIgKKMMCRaTz` (`0` remaining overflows) and re-exported `docs/preview/15-lesson-ai.png`.
- **Version Sync:** bumped version to `1.4.2` across `README.md`, `SUBMISSION.md`, `plugin.json`, `marketplace.json`, `SKILL.md`, `recipes.md`, `flows.md`, and `changelog.md`.

## [1.4.1] - 2026-11-28

### Added
- **Rule 23 (`SKILL.md`):** set `layoutSizingHorizontal = "FILL"` on `AI Prompt Chip` (`18:318` defaults to fixed `180 px`) and keep chip prompts to one concise line.
- **Recipe 12 (`references/recipes.md`):** added text-overflow check (`n.width > parent.width` / `maxInner`) to the screen audit script.
- **`USAGE.md`:** 1-page designer guide covering installation, `/brace-ds`, 3 ready prompts, capabilities/limitations, and prototype wiring.
- **Requirements & Node ID Guidance:** documented access requirement for `X5s743ne0xaIgKKMMCRaTz` in `README.md` and `SUBMISSION.md`, and node-ID lookup note in `references/screens.md`.
- **`docs/preview/` & `README.md` Preview Section:** exported 16 template PNGs and 6 blind run PNGs directly from Figma.

### Fixed
- **`03 / Lesson AI` (`1:307` in `bFnesb69aNT1RpI2kXj55c`):** fixed `AI Prompt Chip` (`1:325`) text overflow by setting `layoutSizingHorizontal = "FILL"` (`343 px`).
- **`README.md`:** removed `"not tested by author"` under Claude Code and removed the `"Кратко на русском"` section.

## [1.4.0] - 2026-11-28

### Added
- **Rules 19–22 (`SKILL.md`):** modal-over-real-background (`BackgroundScreen` + `bg/overlay`), `TopAppBar` title / `BottomTabBar` tab consistency, `Checkout` promo `Toast` above CTA + `Expiry`/`CVC` fields, and `setReactionsAsync` prototype wiring for multi-screen flows.
- **Recipes 10–11 (`references/recipes.md`):** self-contained `BackgroundScreen` modal overlay and `setReactionsAsync` (`actions: [...]`) snippets.
- **`SUBMISSION.md`** and rewritten **`README.md`** (EN primary + short RU block, verified `agy plugin install`).
- **6-screen blind run (`Brace v1.4.0 Blind Run`, `bFnesb69aNT1RpI2kXj55c`):** `Plans`, `Quiz Result`, `Lesson AI`, `Skeleton`, `Dashboard`, `Certificate` with `0` audit defects and screenshot verification.
- **Clean install verification:** isolated `.agents/skills/brace-ds/` workspace test (`HLo5UGGt1xr4hHHYdbg0RG`) + `agy plugin install` verification.

### Fixed
- **Templates (`X5s743ne0xaIgKKMMCRaTz` `1:37`):** rebuilt `13 / Exit Modal` (`46:466`) over cloned `BackgroundScreen` + `bg/overlay`, aligned `06 / Empty State` (`11:151`) `TopAppBar` title to `Practice`, moved `Toast` above CTA and added `Expiry`/`CVC` inputs on `11 / Checkout` (`46:396`), and added `Language` row + `Sign Out` button on `12 / Settings` (`46:428`).
- **Prototype Flows (`references/flows.md`):** wired and verified `33` reactions across all 16 templates in `X5s743ne0xaIgKKMMCRaTz` (`0` broken links).

## [1.3.0] - 2026-11-28

### Added
- `references/flows.md`: draft prototype navigation map across all 16 templates (marked planned, unverified).
- Antigravity installation section in `README.md` (`.agents/skills/brace-ds/`, `~/.gemini/config/skills/brace-ds/`, `agy plugin install`), plus reserved tokens list and note that Claude Code CLI was not tested by the author.
- New 6-screen blind run in `Brace v1.3.0 Blind Run` (`jzINbRSxiH3oHDsoNyicWd`) with zero audit defects.

### Fixed
- Wrapped `Card` + `ProgressBar` in `CourseGroup` (`space/xs`) on `02 / Course List` (`11:32`) and verified `02 / Course Catalog` (`1:332` in `zEKTDW52GxOIzrHZxxJyTO`).
- Stretched `Heatmap` (`23:462`) with `SPACE_BETWEEN` across full `WeeklyActivity` width on `07 / Profile` (`11:180`).
- Fixed nested instance labels on `10 / Delete Account Modal` (`2:629` -> `2:631`) and `EmptyState` (`2:506`, `2:537`) in `ONxeQLa5r1EXiN5gSDHU6g`; updated Rule 15 (`SKILL.md`) and `recipes.md` to use `findAll` + `await getMainComponentAsync()` instead of sync `mainComponent`.
- Made all 9 snippets in `references/recipes.md` fully self-contained and executed them in `ONxeQLa5r1EXiN5gSDHU6g`.

## [1.2.3] - 2026-11-28

### Added
- Ran full 5-screen designer walkthrough in fresh Figma file `Brace Designer Walkthrough` (`zEKTDW52GxOIzrHZxxJyTO`) using only the installed `brace-ds` plugin.
- Added Rules 17 (`ProfileHeader` & `WeeklyActivity`) and 18 (`CourseGroup` with `space/xs` for `Card` + `ProgressBar`) to `SKILL.md`.
- Added Recipe 9 (`CourseGroup`) to `references/recipes.md` and walkthrough notes to `references/test-log.md`.

## [1.2.2] - 2026-11-28

### Fixed
- Exposed nested instances (`Badge`, `PrimaryButton`, `SecondaryButton` on `ModalDialog` `45:42`; `ActionButton` on `EmptyState` `45:64`) via `isExposedInstance = true` and updated `Doc / ModalDialog` and `Doc / EmptyState`.
- Removed duplicate `"75% complete"` from `02 / Course List` (`11:32`) first card `Meta`; aligned `"This week"` and `Heatmap` inside `WeeklyActivity` on `07 / Profile` (`11:180`).
- Deleted unused `height/button-sm` (`VariableID:8:65`) and `size/button-sm` (`VariableID:8:34`); updated `tokens.md` and `keys.md`.
- Rewrote `references/recipes.md` with self-contained screen skeleton and verified `exposedInstances`, `Input` Helper/Trailing, and `Heading`/`ProgressBar` snippets in `ONxeQLa5r1EXiN5gSDHU6g`.
- Added Rule 16 (never build from raw frames or detach when component/variant is missing) and updated Rule 15 in `SKILL.md`; added `Test 27` (`58:797`), `Test 28` (`58:812`), and node ID `4:284` to `test-log.md`.

## [1.2.1] - 2026-11-28

### Fixed
- Removed 3 unreferenced properties (`Badge Label`, `Primary Label`, `Secondary Label`) from `ModalDialog` (`45:42`) so all 24 public components publish cleanly (`CURRENT`), and synced `references/keys.md`.
- Verified **69 / 69** live library imports in empty sandbox file `Brace Test Sandbox` (`ONxeQLa5r1EXiN5gSDHU6g`) with 0 errors.
- Ran 10 blind screen tests + `320 px` check in `ONxeQLa5r1EXiN5gSDHU6g` (9/10 zero-edit pass); added Rule 15 to `SKILL.md` for overriding nested `ModalDialog` instances.

## [1.2.0] - 2026-11-28

### Added
- **New components:** `Heading` (`45:41`), `ModalDialog` (`45:42`), `SkeletonBlock` (`45:63`), `EmptyState` (`45:64`), `Avatar` (`45:78`), `StatusBar` (`45:79`), `HomeIndicator` (`45:85`) + individual `Doc / ...` cards.
- **New references:** `references/screens.md` (16 template screens) and `references/recipes.md` (verified Plugin API snippets).
- **Regression tests:** `Test 21`–`Test 26` (`46:868`–`46:926`) on `Tests` page (`14:2`).
- **Foundations:** full 32-token `Colors` grid, `Typography` (8 styles), and `Spacing & Radius` visual samples on `Foundations` (`8:2`).

### Fixed
- **Critical `keys.md` fix:** corrected `BottomTabBar` `COMPONENT_SET` key from `c2dd36271cefe7dd66fb044467a42158727d905d` (which was the `Active=Courses` variant key) to `99b5ea9fb8532b27c726c10831804fc3fcdb7df3`.
- **Legacy cleanup:** prefixed `Controls/Button/Primary` (`1:33`) and `Controls/Button/Secondary` (`1:35`) in `Archive/sandbox` as `.legacy/Button/*` and renamed `Tab` (`9:146`) to `.Tab` so internal/legacy components are excluded from publishing.
- **Component refinements:** removed 9 unused `Button Size=sm` variants; added `State=Disabled`, `Helper`, `Show Helper`, `Trailing Icon`, `Show Trailing Icon` to `Input`; added `Complete` (`status/success`) to `ProgressBar` (default `accent/primary`); bound `Switch` padding to `space/xs`; switched `Practice` tab icon to `Code / Terminal`.
- **Templates:** added `StatusBar`/`HomeIndicator` to all `Templates`, updated `01 / Login` (Forgot password, Create account, Heading, Password Eye), `02 / Course List` (attached ProgressBar), `06 / Empty State` (`EmptyState`), `07 / Profile` (`Avatar` + `This week` label), and promoted `10 / Sign Up`–`15 / Lesson AI` from `Tests`.

## [1.1.1] - 2026-11-27

### Fixed
- Converted `BottomTabBar` (`32:80`) to `COMPONENT_SET` (`Active=Courses|Practice|Profile`) and updated `02`, `06`, `07`, and `Check/320` screens.
- Redrew `Brand / Google` (`23:410`) as centered linear `G` with `SCALE` constraints; verified on `01 / Login`.
- Updated `Input State=Default` border to `border/strong`, improved `Button State=Disabled` visibility with `text/disabled` on `bg/elevated`, and set `bg/overlay` to `#0A0D11B8` (72% alpha).
- Bound `gap`/`padding` in `23:511` and `23:542` to `space/*`; fixed `Archive` text `1:31` and added inventory counting method in `Read me` (`4:5`).
- Added 4 regression tests (`Test 17`–`Test 20`), expanded `tokens.md` contrast table to 22 pairs, and added rules 10–11 to `SKILL.md`.

## [1.1.0] - 2026-11-27

### Changed
- Standardized product naming across Figma (`Cover`, `Read me`) and plugin repository to **Brace**.
- Switched `Theme` (`Dark` only) to Obsidian (`#0E1116`) / Electric Lime (`#B8F34A`) / Soft Violet (`#A58FFF`) palette and verified all 18 WCAG 2.1 contrast pairs programmatically (`>= 4.5:1` text, `>= 3.0:1` borders).
- Removed legacy variable collections (`1:2`, `1:15`) and 18 unused primitives (`slate/*`, `indigo/*`, etc.).
- Added `Tabs/Toggle`, `List item`, `Heatmap`, 6 Lucide icons (18 total), `Colors`/`Typography`/`Spacing & Radius` sections on `Foundations`, and 12 individual component documentation cards on `Components`.
- Rebuilt `01 / Login` (GitHub/Google OAuth + `TopAppBar`), `04 / Quiz` (`Option Card`), `07 / Profile` (`Heatmap` component), and `09 / Plans` (`Tabs/Toggle`), plus 4 new tests (`Test 13`–`Test 16`).
- Reset git history to a clean single root commit on `main` using `NurikBM@users.noreply.github.com`.

## [1.0.0] - 2026-11-27

### Changed
- Initial mobile design system aligned with `S1yLTTLnRo0xlNJjWY6hxq` inventory.
