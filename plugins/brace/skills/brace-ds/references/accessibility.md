# Brace — Accessibility Audit (`v1.10.1`)

Аудит выполнен программно через Figma Plugin API по всем **18** шаблонам страницы `Templates` (`1:37`, файл `X5s743ne0xaIgKKMMCRaTz`) без изменения токенов, компонентов и ключей.

## Метод

- **Контраст текста (WCAG 2.1):** для каждого видимого узла `TEXT` вычислена эффективная заливка текста (по привязанной переменной `Theme` с переходом по `VARIABLE_ALIAS`) и фон ближайшего предка с видимой сплошной заливкой (`SOLID`). Полупрозрачные слои (например `bg/overlay` `#0A0D11B8`, 72% alpha) композитились поверх родительского фона. Порог: **`4.5:1`** для обычного текста и **`3.0:1`** для крупного (`>= 24 px` или `>= 18.66 px` полужирный `Bold`/`Semi Bold`).
- **Зоны нажатия (`Touch Targets`):** для всех интерактивных узлов с реакциями, а также экземпляров `Button`, `List item`, `BottomTabBar`, `Switch`, `Checkbox`, `Tabs/Toggle`, `Option Card`, `AI Prompt Chip` и кнопок `TopAppBar` (`BackButton`, `TrailingButton`) проверен минимальный размер **`44 × 44 px`**.

## Сводка чисел

- **Проверено текстовых узлов (`TEXT`):** `229`
- **Прошли порог WCAG 2.1 (`PASS`):** `227`
- **Ниже порога (`FAIL`):** `2`
- **Фон не определён:** `0`
- **Нарушения зон нажатия (`< 44 × 44 px`):** `0`

## Нарушения и решения

| Экран | Узел | Проблема | Замер | Решение |
|---|---|---|---|---|
| `04 / Quiz` (`11:97`) | `I23:560;9:37` (`Submit Answer`) | Текст `Button State=Disabled` (`text/disabled` на `bg/elevated`) ниже порога `4.5:1` | `3.48:1` | **Известное ограничение:** WCAG 2.1 SC 1.4.3 освобождает неактивные (`Disabled`) элементы от требования контраста; токен `text/disabled` и компонент `Button` без `«подтверждаю»` не меняются. |
| `17 / Cheat Sheet` (`144:642`) | `I145:79;9:37` (`Submit Answer`) | Тот же неактивный `Button` на затемнённом фоновом экране `BackgroundScreen` | `3.48:1` | **Известное ограничение:** то же состояние `Button State=Disabled` на фоновом слое. |

## Полная таблица текстовых узлов (`229` проверок)

| Экран | Узел | Текст (≤30) | Пара токенов | Контраст | Статус |
|---|---|---|---|---|---|
| `01 / Login` | `I46:232;45:80` | 9:41 | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `01 / Login` | `I23:506;9:137` | Sign In | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `01 / Login` | `I46:240;45:39` | Welcome back | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `01 / Login` | `I23:512;9:53` | Continue with GitHub | `text/primary / bg/elevated` | `13.10:1` | `PASS` |
| `01 / Login` | `I23:518;9:53` | Continue with Google | `text/primary / bg/elevated` | `13.10:1` | `PASS` |
| `01 / Login` | `I23:524;9:125` | Email | `text/secondary / bg/canvas` | `12.20:1` | `PASS` |
| `01 / Login` | `I23:524;9:127` | student@brace.edu | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `01 / Login` | `I23:528;9:121` | Password | `text/secondary / bg/canvas` | `12.20:1` | `PASS` |
| `01 / Login` | `I23:528;9:123` | •••••••••••• | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `01 / Login` | `I23:532;9:29` | Sign In | `text/on-accent / accent/primary` | `14.37:1` | `PASS` |
| `01 / Login` | `I46:245;9:89` | Forgot password? | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `01 / Login` | `I46:250;9:89` | New here? Create account | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `02 / Course List` | `I46:254;45:80` | 9:41 | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `02 / Course List` | `I11:33;9:137` | My Courses | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `02 / Course List` | `I11:40;9:112` | Active Track | `text/primary / accent/soft` | `10.22:1` | `PASS` |
| `02 / Course List` | `I11:42;9:164` | Python Fundamentals | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `02 / Course List` | `I11:42;9:165` | 12 lessons • Variables, loops, | `text/secondary / bg/surface` | `11.12:1` | `PASS` |
| `02 / Course List` | `I11:42;9:166` | Module 1 of 4 • In progress | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `02 / Course List` | `I11:46;9:168` | 75% complete | `text/muted / bg/canvas` | `6.13:1` | `PASS` |
| `02 / Course List` | `I11:50;9:164` | Algorithms & Data Structures | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `02 / Course List` | `I11:50;9:165` | 16 lessons • Arrays, trees, an | `text/secondary / bg/surface` | `11.12:1` | `PASS` |
| `02 / Course List` | `I11:50;9:166` | Module 2 of 4 • Unlocked | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `02 / Course List` | `I11:54;9:148;9:141` | Courses | `text/primary / accent/soft` | `10.22:1` | `PASS` |
| `02 / Course List` | `I11:54;9:153;9:145` | Practice | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `02 / Course List` | `I11:54;9:158;9:145` | Profile | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `03 / Lesson` | `I46:262;45:80` | 9:41 | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `03 / Lesson` | `I11:79;9:137` | Lesson 4: Functions | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `03 / Lesson` | `I11:85;9:168` | Lesson 4 of 12 | `text/muted / bg/canvas` | `6.13:1` | `PASS` |
| `03 / Lesson` | `I46:270;45:36` | Defining Functions in Python | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `03 / Lesson` | `I46:270;45:37` | Use the def keyword to encapsu | `text/secondary / bg/canvas` | `12.20:1` | `PASS` |
| `03 / Lesson` | `I18:330;18:324` | functions.py | `text/muted / bg/elevated` | `5.03:1` | `PASS` |
| `03 / Lesson` | `I18:330;18:326` | def greet(name: str) -> str: r | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `03 / Lesson` | `I18:335;18:321` | Explain return type | `text/primary / accent/secondary-soft` | `12.55:1` | `PASS` |
| `03 / Lesson` | `I11:93;9:29` | Start Quiz | `text/on-accent / accent/primary` | `14.37:1` | `PASS` |
| `04 / Quiz` | `I46:273;45:80` | 9:41 | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `04 / Quiz` | `I23:537;9:137` | Quick Check | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `04 / Quiz` | `I23:543;9:168` | Question 2 of 5 | `text/muted / bg/canvas` | `6.13:1` | `PASS` |
| `04 / Quiz` | `I23:547;9:164` | What does return do? | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `04 / Quiz` | `I23:547;9:165` | Select the most accurate state | `text/secondary / bg/surface` | `11.12:1` | `PASS` |
| `04 / Quiz` | `I23:547;9:166` | 10 XP | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `04 / Quiz` | `I23:551;18:315` | Exits function and sends value | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `04 / Quiz` | `I23:551;18:316` | Terminates execution and retur | `text/secondary / bg/surface` | `11.12:1` | `PASS` |
| `04 / Quiz` | `I23:554;18:315` | Prints value to console | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `04 / Quiz` | `I23:554;18:316` | Outputs text without returning | `text/secondary / bg/surface` | `11.12:1` | `PASS` |
| `04 / Quiz` | `I23:557;18:315` | Loops the function body | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `04 / Quiz` | `I23:557;18:316` | Repeats execution until condit | `text/secondary / bg/surface` | `11.12:1` | `PASS` |
| `04 / Quiz` | `I23:560;9:37` | Submit Answer | `text/disabled / bg/elevated` | `3.48:1` | `FAIL` |
| `05 / Quiz Result` | `I46:281;45:80` | 9:41 | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `05 / Quiz Result` | `I11:130;9:137` | Quiz Complete | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `05 / Quiz Result` | `I11:136;9:114` | Completed • 80% | `text/on-status / status/success` | `10.70:1` | `PASS` |
| `05 / Quiz Result` | `I11:138;9:164` | 4 / 5 Correct Answers | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `05 / Quiz Result` | `I11:138;9:165` | Strong grasp of Python functio | `text/secondary / bg/surface` | `11.12:1` | `PASS` |
| `05 / Quiz Result` | `I11:138;9:166` | Functions module complete | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `05 / Quiz Result` | `144:723` | 5 | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `05 / Quiz Result` | `144:724` | Exercises | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `05 / Quiz Result` | `144:726` | +40 XP | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `05 / Quiz Result` | `144:727` | Earned | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `05 / Quiz Result` | `144:729` | 80% | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `05 / Quiz Result` | `144:730` | Accuracy | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `05 / Quiz Result` | `144:733` | def & Parameters | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `05 / Quiz Result` | `I144:734;9:114` | Passed | `text/on-status / status/success` | `10.70:1` | `PASS` |
| `05 / Quiz Result` | `144:737` | return Statements | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `05 / Quiz Result` | `I144:738;9:118` | Review | `text/on-status / status/error` | `6.28:1` | `PASS` |
| `05 / Quiz Result` | `144:741` | Default Arguments | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `05 / Quiz Result` | `I144:742;9:114` | Passed | `text/on-status / status/success` | `10.70:1` | `PASS` |
| `05 / Quiz Result` | `I11:142;9:29` | Next Lesson | `text/on-accent / accent/primary` | `14.37:1` | `PASS` |
| `05 / Quiz Result` | `I11:146;9:89` | Review Answers | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `06 / Empty State` | `I46:305;45:80` | 9:41 | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `06 / Empty State` | `I11:152;9:137` | Practice | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `06 / Empty State` | `I46:313;45:68` | No saved lessons yet | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `06 / Empty State` | `I46:313;45:69` | Bookmark any lesson while stud | `text/secondary / bg/surface` | `11.12:1` | `PASS` |
| `06 / Empty State` | `I46:313;45:70;9:17` | Browse Courses | `text/on-accent / accent/primary` | `14.37:1` | `PASS` |
| `06 / Empty State` | `I11:167;32:49;9:145` | Courses | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `06 / Empty State` | `I11:167;32:54;9:141` | Practice | `text/primary / accent/soft` | `10.22:1` | `PASS` |
| `06 / Empty State` | `I11:167;32:59;9:145` | Profile | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `07 / Profile` | `I46:325;45:80` | 9:41 | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `07 / Profile` | `I11:181;9:137` | Profile | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `07 / Profile` | `I46:334;45:77` | AN | `text/primary / accent/secondary-soft` | `12.55:1` | `PASS` |
| `07 / Profile` | `I11:187;9:164` | Aliya Nurgalieva | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `07 / Profile` | `I11:187;9:165` | Full-Stack Python Track • Coho | `text/secondary / bg/surface` | `11.12:1` | `PASS` |
| `07 / Profile` | `I11:187;9:166` | 14-day streak • 1,240 XP | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `07 / Profile` | `46:336` | This week | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `07 / Profile` | `I18:347;18:305` | Daily streak reminders | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `07 / Profile` | `I11:191;9:121` | Account Email | `text/secondary / bg/canvas` | `12.20:1` | `PASS` |
| `07 / Profile` | `I11:191;9:123` | student@brace.edu | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `07 / Profile` | `I11:195;9:53` | Sign Out | `text/primary / bg/elevated` | `13.10:1` | `PASS` |
| `07 / Profile` | `I11:199;32:65;9:145` | Courses | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `07 / Profile` | `I11:199;32:70;9:145` | Practice | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `07 / Profile` | `I11:199;32:75;9:141` | Profile | `text/primary / accent/soft` | `10.22:1` | `PASS` |
| `Check / 320px & Long Text` | `I46:297;45:80` | 9:41 | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `Check / 320px & Long Text` | `I11:213;9:137` | Very Long Screen Title For Mob | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `Check / 320px & Long Text` | `I11:219;9:164` | Advanced Asynchronous Programm | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `Check / 320px & Long Text` | `I11:219;9:165` | This is a deliberately long de | `text/secondary / bg/surface` | `11.12:1` | `PASS` |
| `Check / 320px & Long Text` | `I11:219;9:166` | Module 4 of 4 • 100% complete | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `Check / 320px & Long Text` | `I11:223;9:29` | Continue Learning | `text/on-accent / accent/primary` | `14.37:1` | `PASS` |
| `Check / 320px & Long Text` | `I11:227;9:148;9:141` | Courses | `text/primary / accent/soft` | `10.22:1` | `PASS` |
| `Check / 320px & Long Text` | `I11:227;9:153;9:145` | Practice | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `Check / 320px & Long Text` | `I11:227;9:158;9:145` | Profile | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `08 / Onboarding` | `I46:337;45:80` | 9:41 | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `08 / Onboarding` | `I18:352;9:137` | Your Goal | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `08 / Onboarding` | `I18:358;9:168` | Step 1 of 3 | `text/muted / bg/canvas` | `6.13:1` | `PASS` |
| `08 / Onboarding` | `I46:345;45:36` | What do you want to build? | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `08 / Onboarding` | `I18:363;18:312` | Backend Engineering | `text/primary / accent/soft` | `10.22:1` | `PASS` |
| `08 / Onboarding` | `I18:363;18:313` | Python, FastAPI, PostgreSQL | `text/secondary / accent/soft` | `7.82:1` | `PASS` |
| `08 / Onboarding` | `I18:366;18:315` | Data & AI Track | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `08 / Onboarding` | `I18:366;18:316` | Pandas, SQL, ML basics | `text/secondary / bg/surface` | `11.12:1` | `PASS` |
| `08 / Onboarding` | `I18:369;18:315` | Interview Prep | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `08 / Onboarding` | `I18:369;18:316` | Algorithms and system design | `text/secondary / bg/surface` | `11.12:1` | `PASS` |
| `08 / Onboarding` | `I18:372;9:29` | Continue | `text/on-accent / accent/primary` | `14.37:1` | `PASS` |
| `08 / Onboarding` | `I18:377;9:89` | Skip for now | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `09 / Plans` | `I46:289;45:80` | 9:41 | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `09 / Plans` | `I18:383;9:137` | Choose Plan | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `09 / Plans` | `I23:572;23:452` | Monthly | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `09 / Plans` | `I23:572;23:454` | Annual (-35%) | `text/primary / bg/elevated` | `13.10:1` | `PASS` |
| `09 / Plans` | `I18:389;9:112` | Most Popular | `text/primary / accent/soft` | `10.22:1` | `PASS` |
| `09 / Plans` | `I18:391;9:164` | Pro Annual • $79/year | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `09 / Plans` | `I18:391;9:165` | Unlimited tracks, AI code ment | `text/secondary / bg/surface` | `11.12:1` | `PASS` |
| `09 / Plans` | `I18:391;9:166` | Renews at $79/year • Cancel an | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `09 / Plans` | `144:748` | Unlimited Python & Backend tra | `text/secondary / bg/canvas` | `12.20:1` | `PASS` |
| `09 / Plans` | `144:752` | AI Code Mentor hints in every  | `text/secondary / bg/canvas` | `12.20:1` | `PASS` |
| `09 / Plans` | `144:756` | Offline lesson & quiz practice | `text/secondary / bg/canvas` | `12.20:1` | `PASS` |
| `09 / Plans` | `144:760` | Verified completion certificat | `text/secondary / bg/canvas` | `12.20:1` | `PASS` |
| `09 / Plans` | `I18:395;9:29` | Start 7-Day Free Trial | `text/on-accent / accent/primary` | `14.37:1` | `PASS` |
| `09 / Plans` | `144:761` | Cancel anytime • Switch or pau | `text/muted / bg/canvas` | `6.13:1` | `PASS` |
| `10 / Sign Up` | `I46:349;45:80` | 9:41 | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `10 / Sign Up` | `I46:355;9:137` | Create Account | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `10 / Sign Up` | `I46:361;9:53` | Continue with GitHub | `text/primary / bg/elevated` | `13.10:1` | `PASS` |
| `10 / Sign Up` | `I46:368;9:129` | Email | `text/secondary / bg/canvas` | `12.20:1` | `PASS` |
| `10 / Sign Up` | `I46:368;9:131` | invalid@ | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `10 / Sign Up` | `I46:368;44:386` | Enter a valid email address | `status/error / bg/canvas` | `6.28:1` | `PASS` |
| `10 / Sign Up` | `I46:376;9:121` | Password | `text/secondary / bg/canvas` | `12.20:1` | `PASS` |
| `10 / Sign Up` | `I46:376;9:123` | •••••••• | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `10 / Sign Up` | `I46:383;18:297` | Accept Terms & Privacy | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `10 / Sign Up` | `I46:389;9:29` | Create Account | `text/on-accent / accent/primary` | `14.37:1` | `PASS` |
| `11 / Checkout` | `I46:397;45:80` | 9:41 | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `11 / Checkout` | `I46:403;9:137` | Checkout | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `11 / Checkout` | `I46:409;9:164` | Pro Annual • $79/year | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `11 / Checkout` | `I46:409;9:165` | 7-day free trial, then $79/yea | `text/secondary / bg/surface` | `11.12:1` | `PASS` |
| `11 / Checkout` | `I46:409;9:166` | Cancel anytime in Profile | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `11 / Checkout` | `I46:413;9:121` | Card Number | `text/secondary / bg/canvas` | `12.20:1` | `PASS` |
| `11 / Checkout` | `I46:413;9:123` | 4242 •••• •••• 4242 | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `11 / Checkout` | `I69:484;9:121` | Expiry | `text/secondary / bg/canvas` | `12.20:1` | `PASS` |
| `11 / Checkout` | `I69:484;9:123` | 12/28 | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `11 / Checkout` | `I69:491;9:121` | CVC | `text/secondary / bg/canvas` | `12.20:1` | `PASS` |
| `11 / Checkout` | `I69:491;9:123` | ••• | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `11 / Checkout` | `I46:424;18:329` | Promo code applied (-20%) | `text/primary / status/success-subtle` | `11.53:1` | `PASS` |
| `11 / Checkout` | `I46:420;9:29` | Start Free Trial | `text/on-accent / accent/primary` | `14.37:1` | `PASS` |
| `11 / Checkout` | `144:762` | Cancel anytime in Settings bef | `text/muted / bg/canvas` | `6.13:1` | `PASS` |
| `12 / Settings` | `I46:429;45:80` | 9:41 | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `12 / Settings` | `I46:435;9:137` | Settings | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `12 / Settings` | `I46:441;23:458` | Notifications | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `12 / Settings` | `I46:441;23:459` | Push and streak alerts | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `12 / Settings` | `I46:448;23:458` | Subscription | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `12 / Settings` | `I46:448;23:459` | Pro Annual • Active | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `12 / Settings` | `I69:498;23:458` | Language | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `12 / Settings` | `I69:498;23:459` | English (EN) | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `12 / Settings` | `I46:454;23:458` | Privacy Policy | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `12 / Settings` | `I46:454;23:459` | Data protection and 2FA | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `12 / Settings` | `I144:767;23:458` | Terms of Service | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `12 / Settings` | `I144:767;23:459` | Usage and license terms | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `12 / Settings` | `I144:773;23:458` | Restore Subscription | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `12 / Settings` | `I144:773;23:459` | Sync App Store / Play receipt | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `12 / Settings` | `I46:460;18:309` | Offline lesson sync | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `12 / Settings` | `I69:504;9:53` | Sign Out | `text/primary / bg/elevated` | `13.10:1` | `PASS` |
| `12 / Settings` | `I144:779;9:53` | Delete Account | `status/error / status/error-subtle` | `5.30:1` | `PASS` |
| `12 / Settings` | `144:783` | Brace v1.6.0 | `text/muted / bg/canvas` | `6.13:1` | `PASS` |
| `13 / Exit Modal` | `I69:454;45:80` | 9:41 | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `13 / Exit Modal` | `I69:455;9:137` | Lesson 4: Functions | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `13 / Exit Modal` | `I69:457;9:168` | Lesson 4 of 12 | `text/muted / bg/canvas` | `6.13:1` | `PASS` |
| `13 / Exit Modal` | `I69:458;45:36` | Defining Functions in Python | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `13 / Exit Modal` | `I69:458;45:37` | Use the def keyword to encapsu | `text/secondary / bg/canvas` | `12.20:1` | `PASS` |
| `13 / Exit Modal` | `I69:459;18:324` | functions.py | `text/muted / bg/elevated` | `5.03:1` | `PASS` |
| `13 / Exit Modal` | `I69:459;18:326` | def greet(name: str) -> str: r | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `13 / Exit Modal` | `I69:460;18:321` | Explain return type | `text/primary / accent/secondary-soft` | `12.55:1` | `PASS` |
| `13 / Exit Modal` | `I69:461;9:29` | Start Quiz | `text/on-accent / accent/primary` | `14.37:1` | `PASS` |
| `13 / Exit Modal` | `I69:464;45:43;9:116` | Unsaved progress | `text/on-status / status/warning` | `12.29:1` | `PASS` |
| `13 / Exit Modal` | `I69:464;45:45` | Leave this quiz? | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `13 / Exit Modal` | `I69:464;45:46` | Your current answers will not  | `text/secondary / bg/surface` | `11.12:1` | `PASS` |
| `13 / Exit Modal` | `I69:464;45:47;9:17` | Stay in Quiz | `text/on-accent / accent/primary` | `14.37:1` | `PASS` |
| `13 / Exit Modal` | `I69:464;45:52;9:89` | Exit Anyway | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `14 / Skeleton` | `I46:485;45:80` | 9:41 | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `14 / Skeleton` | `I46:491;9:137` | My Courses | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `14 / Skeleton` | `I46:506;9:148;9:141` | Courses | `text/primary / accent/soft` | `10.22:1` | `PASS` |
| `14 / Skeleton` | `I46:506;9:153;9:145` | Practice | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `14 / Skeleton` | `I46:506;9:158;9:145` | Profile | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `15 / Lesson AI` | `I46:522;45:80` | 9:41 | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `15 / Lesson AI` | `I46:528;9:137` | AI Mentor | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `15 / Lesson AI` | `I46:534;18:324` | loop.py | `text/muted / bg/elevated` | `5.03:1` | `PASS` |
| `15 / Lesson AI` | `I46:534;18:326` | for i in range(3): print(i) | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `15 / Lesson AI` | `I46:539;18:321` | Why does range(3) stop at 2? | `text/primary / accent/secondary-soft` | `12.55:1` | `PASS` |
| `15 / Lesson AI` | `I46:543;9:164` | AI Mentor Reply | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `15 / Lesson AI` | `I46:543;9:165` | range(3) generates 0, 1, 2 bec | `text/secondary / bg/surface` | `11.12:1` | `PASS` |
| `15 / Lesson AI` | `I46:543;9:166` | Instant hint | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `16 / Quiz Feedback` | `I144:590;45:80` | 9:41 | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `16 / Quiz Feedback` | `I144:591;9:137` | Quick Check | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `16 / Quiz Feedback` | `I144:593;9:168` | Question 2 of 5 | `text/muted / bg/canvas` | `6.13:1` | `PASS` |
| `16 / Quiz Feedback` | `I144:594;9:164` | What does return do? | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `16 / Quiz Feedback` | `I144:594;9:165` | Select the most accurate state | `text/secondary / bg/surface` | `11.12:1` | `PASS` |
| `16 / Quiz Feedback` | `I144:594;9:166` | 10 XP | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `16 / Quiz Feedback` | `I144:595;143:937` | Exits function and sends value | `text/primary / status/success-subtle` | `11.53:1` | `PASS` |
| `16 / Quiz Feedback` | `I144:595;143:938` | Terminates execution and retur | `text/secondary / status/success-subtle` | `8.82:1` | `PASS` |
| `16 / Quiz Feedback` | `I144:596;143:940` | Prints value to console | `text/primary / status/error-subtle` | `13.46:1` | `PASS` |
| `16 / Quiz Feedback` | `I144:596;143:941` | Outputs text without returning | `text/secondary / status/error-subtle` | `10.29:1` | `PASS` |
| `16 / Quiz Feedback` | `I144:597;18:315` | Loops the function body | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `16 / Quiz Feedback` | `I144:597;18:316` | Repeats execution until condit | `text/secondary / bg/surface` | `11.12:1` | `PASS` |
| `16 / Quiz Feedback` | `I144:632;143:955` | Not quite right | `text/primary / status/error-subtle` | `13.46:1` | `PASS` |
| `16 / Quiz Feedback` | `I144:632;143:956` | return exits the function and  | `text/secondary / status/error-subtle` | `10.29:1` | `PASS` |
| `16 / Quiz Feedback` | `I144:598;9:29` | Continue | `text/on-accent / accent/primary` | `14.37:1` | `PASS` |
| `17 / Cheat Sheet` | `I145:71;45:80` | 9:41 | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `17 / Cheat Sheet` | `I145:72;9:137` | Quick Check | `text/primary / bg/canvas` | `15.96:1` | `PASS` |
| `17 / Cheat Sheet` | `I145:74;9:168` | Question 2 of 5 | `text/muted / bg/canvas` | `6.13:1` | `PASS` |
| `17 / Cheat Sheet` | `I145:75;9:164` | What does return do? | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `17 / Cheat Sheet` | `I145:75;9:165` | Select the most accurate state | `text/secondary / bg/surface` | `11.12:1` | `PASS` |
| `17 / Cheat Sheet` | `I145:75;9:166` | 10 XP | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `17 / Cheat Sheet` | `I145:76;18:315` | Exits function and sends value | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `17 / Cheat Sheet` | `I145:76;18:316` | Terminates execution and retur | `text/secondary / bg/surface` | `11.12:1` | `PASS` |
| `17 / Cheat Sheet` | `I145:77;18:315` | Prints value to console | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `17 / Cheat Sheet` | `I145:77;18:316` | Outputs text without returning | `text/secondary / bg/surface` | `11.12:1` | `PASS` |
| `17 / Cheat Sheet` | `I145:78;18:315` | Loops the function body | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `17 / Cheat Sheet` | `I145:78;18:316` | Repeats execution until condit | `text/secondary / bg/surface` | `11.12:1` | `PASS` |
| `17 / Cheat Sheet` | `I145:79;9:37` | Submit Answer | `text/disabled / bg/elevated` | `3.48:1` | `FAIL` |
| `17 / Cheat Sheet` | `I144:682;45:39` | Functions Cheat Sheet | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `17 / Cheat Sheet` | `I144:685;23:458` | def greet(name): | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `17 / Cheat Sheet` | `I144:685;23:459` | Defines a reusable function bl | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `17 / Cheat Sheet` | `I144:691;23:458` | return value | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `17 / Cheat Sheet` | `I144:691;23:459` | Exits function and returns res | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `17 / Cheat Sheet` | `I144:697;23:458` | print(value) | `text/primary / bg/surface` | `14.54:1` | `PASS` |
| `17 / Cheat Sheet` | `I144:697;23:459` | Writes output to console, retu | `text/muted / bg/surface` | `5.58:1` | `PASS` |
| `17 / Cheat Sheet` | `I144:703;9:53` | Close | `text/primary / bg/elevated` | `13.10:1` | `PASS` |
