# Brace Design System — Designer Guide (`USAGE.md`, `v2.0.1`)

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
- **Вручную (текущий воркспейс):** скопируйте `plugins/brace/skills/` (`product-brainstorming/`, `grilling/`, `idea-to-flow/`, `brace-ds/`) в `.agents/skills/`.
- **Требование:** доступ к единому Figma-файлу **Brace Mobile** (`X5s743ne0xaIgKKMMCRaTz`).

## 2. Как вызвать (цепочка четырёх скиллов по очереди)

1. **Шаг 1 — Брейншторм направлений (`/product-brainstorming`):**
   > `/product-brainstorming` Давай продумаем новую фичу `<feature>` для Brace (школа программирования, mobile + web). Исследуй проблему и предложи несколько направлений до выбора одного.
2. **Шаг 2 — Проверка решений по дереву вопросов (`/grilling`):**
   > `/grilling` Проведи раунды вопросов по выбранному направлению, пока не закроем сценарий, лимиты и все состояния (`empty`, `loading`, `error`).
3. **Шаг 3 — Бриф и схема FigJam (`/idea-to-flow`):**
   > `/idea-to-flow` Преврати согласованные решения в `features/<feature>/brief.md` (с таблицей экранов, кодами и платформами) и схему в FigJam с овалами старт/конец и ромбами решений.
4. **Шаг 4 — Секции и экраны в `X5s743ne0xaIgKKMMCRaTz` (`/brace-ds`):**
   > `/brace-ds` Собери секции и экраны по `features/<feature>/brief.md` и схеме FigJam в `X5s743ne0xaIgKKMMCRaTz`.

## 3. Где что лежит в `X5s743ne0xaIgKKMMCRaTz`

- `Templates` (`1:37`): все `24` уникальных `1×` экрана (`А1–А3`, `Б1–Б4.2`, `Дорожка Д`: `П3.0`, `П3`, `П3.1`, `П4`, `В1–В4.2`, `Г1–Г2`), `64` реакции, стартовые точки `Core Flow (E2E)` (`11:15`) + `3` `Alt · *` старта и `12` коротких `STRAIGHT`-стрелок.
- `Flow Map` (`178:47`): статичная обзорная карта (`24` миниатюры `0.5×`, `32` стрелки `0` пересечений, `0` реакций прототипа).
- `Tests` (`14:2`): `34` регрессионных тест-фрейма (включая `Test 34 / Check 320px & Long Text` `176:862`).

## 4. Защита от преждевременного коммита

Включите локальный замок одной командой:

```powershell
git config core.hooksPath .githooks
```

Хук [.githooks/pre-commit](.githooks/pre-commit) блокирует `git commit`, если в `plugins/brace/skills/brace-ds/references/test-log.md` (`## Проверка человеком`) осталась пустая строка.
