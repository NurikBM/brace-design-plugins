# Brace — Reference Screens (Templates `1:37`)

Rule: **Always assemble a new screen by cloning or following the nearest reference template below.**
For exact copy, spacing, and layout structure, **open the matching reference template by its `Node ID`** in `X5s743ne0xaIgKKMMCRaTz`.
All screens (except modal overlays) include `StatusBar` (`47 px`) at the top and `HomeIndicator` (`34 px`) at the bottom, within a `375 × 812` Dark frame.

| Screen | Node ID | Purpose | Key Components Used |
|---|---|---|---|
| `01 / Login` | `11:15` | Sign in with OAuth & email | `StatusBar`, `TopAppBar`, `Heading (H2)`, `Button` (OAuth + Primary + Ghost), `Divider`, `Input` (Focused + Password with Trailing Icon), `HomeIndicator` |
| `02 / Course List` | `11:32` | Active tracks & progress | `StatusBar`, `TopAppBar`, `Badge`, `Card`, `ProgressBar` (under active card), `BottomTabBar (Courses)`, `HomeIndicator` |
| `03 / Lesson` | `11:78` | Lesson theory & code | `StatusBar`, `TopAppBar`, `ProgressBar`, `Heading (H1)`, `Code Window`, `AI Prompt Chip`, `Button (Primary lg)`, `HomeIndicator` |
| `04 / Quiz` | `11:97` | Multiple-choice check | `StatusBar`, `TopAppBar`, `ProgressBar`, `Card`, `Option Card` x3, `Button (Primary lg)`, `HomeIndicator` |
| `05 / Quiz Result` | `11:129` | Completion summary | `StatusBar`, `TopAppBar`, `Badge (Success)`, `Card`, `Button (Primary + Ghost)`, `HomeIndicator` |
| `06 / Empty State` | `11:151` | Practice empty state | `StatusBar`, `TopAppBar (Practice)`, `EmptyState`, `BottomTabBar (Practice)`, `HomeIndicator` |
| `07 / Profile` | `11:180` | Student profile & streak | `StatusBar`, `TopAppBar`, `Avatar (64)`, `Card`, `Heatmap`, `Switch`, `Input`, `Button`, `BottomTabBar (Profile)`, `HomeIndicator` |
| `08 / Onboarding` | `18:351` | Goal selection | `StatusBar`, `TopAppBar`, `ProgressBar`, `Heading (H1)`, `Option Card` x3, `Button (Primary + Ghost)`, `HomeIndicator` |
| `09 / Plans` | `18:382` | Subscription plans | `StatusBar`, `TopAppBar`, `Tabs/Toggle`, `Badge`, `Card` (with renewal price), `Button`, `HomeIndicator` |
| `10 / Sign Up` | `46:348` | Registration with errors | `StatusBar`, `TopAppBar`, `Button` (GitHub OAuth), `Divider`, `Input` (Error+Helper & Password), `Checkbox`, `Button`, `HomeIndicator` |
| `11 / Checkout` | `46:396` | Payment & promo toast | `StatusBar`, `TopAppBar`, `Card`, `Input` (Card + Expiry/CVC), `Toast` (above CTA), `Button`, `HomeIndicator` |
| `12 / Settings` | `46:428` | Account settings rows | `StatusBar`, `TopAppBar`, `List item` (Language + Profile/Security), `Switch`, `Button (Secondary Sign Out)`, `HomeIndicator` |
| `13 / Exit Modal` | `46:466` | Confirmation modal | `BackgroundScreen` (cloned `03 / Lesson`), `bg/overlay` (`#0A0D11B8`), `ModalDialog` |
| `14 / Skeleton` | `46:484` | Loading state | `StatusBar`, `TopAppBar`, `SkeletonBlock (120/80)`, `BottomTabBar (Courses)`, `HomeIndicator` |
| `15 / Lesson AI` | `46:521` | AI mentor in lesson | `StatusBar`, `TopAppBar`, `Code Window`, `AI Prompt Chip`, `Card`, `HomeIndicator` |
| `Check / 320px & Long Text` | `11:212` | 320px overflow check | `StatusBar`, `TopAppBar`, `Card`, `Button`, `BottomTabBar (Courses)`, `HomeIndicator` |
