# Brace Design System — Designer Guide (`USAGE.md`, `v1.10.0`)

## 1. Установка

- **Antigravity CLI:**
  ```bash
  agy plugin install https://github.com/NurikBM/brace-design-plugins
  ```
- **Claude Code:**
  ```text
  /plugin marketplace add NurikBM/brace-design-plugins
  /plugin install brace@brace-design-plugins
  ```
- **Вручную (текущий воркспейс):** скопируйте `plugins/brace/skills/` (`brace-brainstorm/` и `brace-ds/`) в `.agents/skills/`.
- **Требование:** доступ к единому Figma-файлу **Brace Mobile** (`X5s743ne0xaIgKKMMCRaTz`).

## 2. Как вызвать (связка двух скиллов по очереди)

1. **Шаг 1 — Брейншторм, бриф и схема FigJam (`/brace-brainstorm`):**
   > `/brace-brainstorm` Давай продумаем новую фичу `<feature>` для мобильного Brace. Задавай вопросы по одному, согласуй список экранов и запиши `features/<feature>/brief.md` + схему FigJam с овалами старт/конец и ромбами решений.
2. **Шаг 2 — Секция, экраны и карта флоу в `X5s743ne0xaIgKKMMCRaTz` (`/brace-ds`):**
   > `/brace-ds` Собери секцию с экранами и обнови `Flow Map` в `X5s743ne0xaIgKKMMCRaTz` строго по `features/<feature>/brief.md` и схеме FigJam.

## 3. Где что лежит в `X5s743ne0xaIgKKMMCRaTz`

- `Templates` (`1:37`): `20` эталонных экранов (`А1–А3`, `Б1–Б4.2`, `В1–В4.2`, `Г1–Г2`), короткие стрелки `STRAIGHT` и текстовые заметки.
- `Feature · Practice` (`176:35`): `4` уникальных экрана ядра закрепления (`П3.0`, `П3`, `П3.1`, `П4`), без дублей `Г1` и `Б1`.
- `Flow Map` (`178:47`): `24` миниатюры (`0.5×`), `32` стрелки (`7` стрелок ядра `accent/primary`, `25` вспомогательных `border/strong`, `0` пересечений) и единый кликабельный прототип `End-to-End Core Flow`.
- `Tests` (`14:2`): `34` регрессионных тест-фрейма (включая `Test 34 / Check 320px & Long Text` `176:862`).

## 4. Защита от преждевременного коммита

Включите локальный замок одной командой:

```powershell
git config core.hooksPath .githooks
```

Хук [.githooks/pre-commit](.githooks/pre-commit) блокирует `git commit`, если в `plugins/brace/skills/brace-ds/references/test-log.md` (`## Проверка человеком`) осталась пустая строка.
