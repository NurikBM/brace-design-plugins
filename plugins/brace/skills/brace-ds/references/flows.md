# Brace — Prototype Flows (Draft)

> **Статус: запланировано, не проверено (черновик для будущей версии).**

## Карта переходов между 16 шаблонами (`Templates` `1:37`)

```text
01 / Login (11:15)
  ├── [New here? Create account] ──▶ 10 / Sign Up (46:348) ──▶ 08 / Onboarding (18:351)
  └── [Sign In / OAuth] ──────────▶ 02 / Course List (11:32)
                                        ├── [Card: Python] ──▶ 03 / Lesson (11:78)
                                        │                        ├── [AI Chip] ──▶ 15 / Lesson AI (46:521)
                                        │                        ├── [Back] ─────▶ 13 / Exit Modal (46:466, Overlay)
                                        │                        └── [Start Quiz] ▶ 04 / Quiz (11:97) ──▶ 05 / Quiz Result (11:129)
                                        ├── [Tab: Practice] ▶ 06 / Empty State (11:151)
                                        ├── [Tab: Profile]  ▶ 07 / Profile (11:180) ──▶ 12 / Settings (46:428)
                                        └── [Loading]       ▶ 14 / Skeleton (46:484)
09 / Plans (18:382) ──▶ 11 / Checkout (46:396)
```

## Правила реакций Figma Prototype (запланировано)

- **Стандартные переходы (`navigate-to`):** `trigger: ON_CLICK`, `action: NODE`, `navigation: NAVIGATE`, `transition: { type: "SMART_ANIMATE", easing: { type: "EASE_OUT" }, duration: 0.25 }`.
- **Модалки (`overlay`):** `13 / Exit Modal` (`46:466`) открывается через `navigation: OVERLAY`, `overlayRelativePosition: CENTER`, без дублирования `StatusBar`/`HomeIndicator`.
- **Кнопка «Назад» (`BackButton` в `TopAppBar`):** `action: BACK` для возврата по стеку навигации.
