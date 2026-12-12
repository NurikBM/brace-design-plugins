---
name: brace-ds
description: "v1.10.1 — Design system skill for Brace (coding school mobile app, iOS & Android, 375x812, Dark theme only, EN): flow, секция, сценарий по брифу. Use when building, updating, or reviewing mobile screens in Figma for Brace: школа программирования, вход, онбординг, дашборд, каталог курсов, урок, квиз, оплата, профиль, модалки, формы, пустые состояния."
---

# Brace — Mobile Design System Skill

- **Figma System & Icons File Key:** `X5s743ne0xaIgKKMMCRaTz`
- **Source Web Reference File Key (Read-Only):** `S1yLTTLnRo0xlNJjWY6hxq`

## Железные правила

1. **Никаких сырых HEX и чисел:** всегда привязывай цвета, отступы и радиусы к переменным из `Theme` и `Spacing & Sizing`, потому что иначе ломается сетка 4 px и контраст (известное исключение базы: `TopAppBar` имеет фиксированный `paddingTop/Bottom = 6 px` — `unboundSpacing`: `Components 62`, `Templates 36`, `Tests 48`; компоненты не менять, во всех новых слоях `unboundSpacing = 0`).
2. **Не используй `Primitives` напрямую:** бери только семантические токены `Theme`, потому что `Primitives` скрыты от публикации.
3. **Не детачь компоненты и не используй `.`-компоненты / `Archive/sandbox`:** бери только публичные компоненты (запрещены `.Tab`, `.legacy/*` и всё из `Archive/sandbox`).
4. **Соблюдай тач-зону ≥ 44 px:** используй `Button` (`md` 44 px / `lg` 52 px), `Input` (48 px), `Checkbox`/`Switch`/`Tabs/Toggle` (44 px), `List item` (56 px) и `BottomTabBar` (48 px).
5. **Всегда ставь `StatusBar` (47 px) сверху и `HomeIndicator` (34 px) снизу на экранах `375×812`:** исключение — модальные оверлеи (`bg/overlay`); `BottomTabBar` и `HomeIndicator` не должны перекрываться.
6. **Используй `Heading`, `ModalDialog`, `EmptyState`, `SkeletonBlock` и `Avatar` вместо сырых конструкций:** не верстай заголовки, модалки, пустые состояния, скелетоны и аватары вручную.
7. **Всегда ставь `layoutSizingVertical = "HUG"` на `Heading`, `Card`, `TopAppBar`, `Code Window`, `Option Card`, `ModalDialog`, `EmptyState`:** длинный текст не должен обрезаться на `320 px`.
8. **Максимум 1 Primary CTA на экран:** для второстепенных действий бери `Secondary` или `Ghost`.
9. **Используй суффиксные ключи свойств и `await inst.getMainComponentAsync()` при вызове `setProperties`:** читай `componentPropertyDefinitions` через асинхронный `getMainComponentAsync()`, иначе API выбросит ошибку.
10. **Передавай иконку в `Button` и `Input` через `Show Icon=true` / `Show Trailing Icon=true` + instance swap:** иначе иконка останется скрытой.
11. **`ProgressBar` по умолчанию `accent/primary`, `Complete=true` → `status/success`:** не привязывай к прогрессу произвольные цвета и не оставляй висящих подписей между карточками.
12. **Для модального оверлея используй `bg/overlay` (`#0A0D11B8`):** не задавай прозрачность чёрного вручную.
13. **Выравнивай табличные строки через фиксированную ширину колонки и `FILL`:** в списках без Data Table задавай короткой левой колонке ширину `40 px`, а основной `FILL`.
14. **Используй нейтральные или вымышленные данные:** `student@brace.edu`, `Aliya Nurgalieva` — без реальных персональных данных.
15. **В `ModalDialog` и `EmptyState` меняй тексты кнопок и бейджа через вложенные инстансы (`findAll(n => n.type === "INSTANCE")` + `await getMainComponentAsync()`):** обращайся по имени слоя (`Badge`, `PrimaryButton`, `SecondaryButton`, `ActionButton`), так как `exposedInstances` может быть пустым на старых инстансах.
16. **Если нужного компонента, варианта или свойства нет, не собирай его из фреймов и не детачь:** скажи, чего не хватает, и предложи ближайший существующий компонент, потому что иначе макет расходится с библиотекой.
17. **В `Profile` группируй `Avatar (64)` + `Card` в `ProfileHeader` (`HORIZONTAL`, `space/md`), а `Heatmap` с подписью `This week` оборачивай в `WeeklyActivity` (`bg/surface`):** так профиль остаётся выровненным по ширине контента.
18. **Группируй `Card` и связанный `ProgressBar` в вертикальный контейнер с `space/xs`:** иначе при общем отступе `space/md` прогресс-бар визуально «висит» между двумя карточками.
19. **Строй модальный экран поверх реального экрана-фона:** подкладывай копию родительского экрана (`BackgroundScreen`) и слой `bg/overlay` (`#0A0D11B8`), а не пустой `bg/canvas`.
20. **Согласовывай заголовок `TopAppBar` с активной вкладкой `BottomTabBar`:** например, при `Active=Practice` заголовок экрана — `Practice`, а не `Saved`.
21. **На экране `Checkout` ставь промо-`Toast` выше основной CTA-кнопки и включай поля `Expiry` / `CVC`:** пользователь должен видеть скидку и полную форму карты до нажатия оплаты.
22. **При сборке многоэкранных сценариев привязывай переходы через `setReactionsAsync` (`actions: [...]`):** используй `SMART_ANIMATE` (`EASE_OUT`, `0.25s`) и `BACK` на `TopAppBar`.
23. **Задавай `layoutSizingHorizontal = "FILL"` для `AI Prompt Chip` и следи за длиной текста:** компонент имеет фиксированную ширину `180 px` по умолчанию, поэтому длинный текст (больше ~20 символов) выходит за границы; ставь `FILL` на экране и держи подсказку в одну короткую строку (иначе переноси подробный текст в `Card`).
24. **Строй единую статичную карту `Flow Map` (`178:47`) и кликабельные сценарии на `Templates` (`1:37`) по дорожкам, кодам, `Heading`-заголовкам и живым стрелкам `CONNECTOR` ([references/arrows.md](references/arrows.md)):** `«Далее:»` допустим **только как текстовый дубль**, а не замена стрелки. На `Flow Map` все экраны показаны миниатюрами (`0.5×`) без прототипных реакций (Figma API не поддерживает межстраничные `NAVIGATE`), переходы ядра выделены `Theme / accent/primary` (`6 px`), вне ядра — `Theme / border/strong` (`2 px`), `0` пересечений через экраны. Кликабельный прототип ядра (`Core Flow (E2E)`) и альтернативных состояний (`Alt · *`) живёт на одной странице `Templates` (`1:37`). Шапку секции (`Level=H1`) и заголовки дорожек (`Level=H2`, `Дорожка <буква> · <название>`) собирай **только инстансами `Heading`**; фреймы новых дорожек фич называй `<Раздел> / <код> · <название> · тёмная` с едиными сквозными данными (`Python Fundamentals`, `Lesson 4: Functions`, `75%`). Проверяй пересечения функцией `findConnectorOverlaps` из [references/arrows.md](references/arrows.md).
25. **Подкрепляй новые визуальные решения записью в `references/benchmarks.md` и апрувом человека:** ИИ не меняет шаблоны и не выбирает паттерны «по вкусу» без референса в `benchmarks.md` (`[ИИ-гипотеза, требует апрува]`) и явного «ок» от человека.
26. **В квизах используй `Option Card` (`Result=None|Success|Error`), `Feedback Banner` и `Button State=Disabled` до выбора:** на стартовом `04 / Quiz` кнопка `Submit` неактивна при невыбранном ответе; на `16 / Quiz Feedback` неверный выбор отмечается `Result=Error`, верный — `Result=Success`, а пояснение выводится через `Feedback Banner` над `Continue`.
27. **`Settings` всегда достижим из `Profile`, а рядом с CTA оплаты указывай снятие риска:** в `07 / Profile` включай `Show Trailing Action=true` с `Navigation / Settings` (`NAVIGATE -> 12 / Settings`), а на `Plans`/`Checkout` под кнопкой добавляй спокойную `Caption`-строку снятия риска без выдуманных цен и сроков.
28. **Перед сборкой экранов фичи читай `features/<фича>/brief.md` и схему в FigJam:** бери коды экранов, сценарии, «Когда:» и подписи переходов из брифа и доски (`get_figjam`). Если брифа или схемы нет — предложи сначала запустить скилл `brace-brainstorm` и не собирай секцию по одному названию фичи.

## Продуктовые правила (из UX Research)

1. **Никаких upsell-кнопок на экране урока:** экран `Lesson` сфокусирован на коде и квизе.
2. **OAuth выше формы входа:** на `Login` и `Sign Up` кнопки GitHub и Google стоят над Email/Password.
3. **Онбординг с прогрессом, «Назад» и «Пропустить»:** показывай `ProgressBar`, `Back` в `TopAppBar` и `Ghost` «Skip for now».
4. **SkeletonBlock вместо пустого экрана загрузки:** используй `SkeletonBlock` (`Height=80|120`).
5. **AI Prompt Chips на экране урока:** добавляй готовые чипы подсказок (`AI Prompt Chip`).
6. **Полная стоимость продления внутри карточки тарифа:** пиши цену продления и условия отмены прямо в `Card`.
7. **В квизах используй `Option Card`, а не `Button`:** варианты ответа содержат заголовок и пояснение.

## Каталог: что когда брать

| Задача | Компонент | Вариант по умолчанию |
|---|---|---|
| Главная кнопка | `Button` | `Variant=Primary, Size=lg, State=Default` |
| Второстепенное действие / OAuth | `Button` | `Variant=Secondary, Size=md, State=Default` |
| Заголовок экрана / секции | `Heading` | `Level=H1` (`Title`, `Show Subtitle`) |
| Поле ввода (и пароль с `Eye`) | `Input` | `State=Default` (`Helper`, `Show Trailing Icon`) |
| Выбор цели / ответа квиза | `Option Card` | `Selected=False, Result=None` (`Success|Error`, `Title`, `Subtitle`) |
| Шапка экрана / безопасные зоны | `TopAppBar` / `StatusBar` / `HomeIndicator` | `Show Back=true`, `Show Trailing Action=false` (`Trailing Icon`) / `47 px` / `34 px` |
| Нижняя навигация | `BottomTabBar` | `Active=Courses` (`Courses|Practice|Profile`) |
| Карточка курса / плана | `Card` | `Title`, `Subtitle`, `Meta` |
| Модалка / пустое состояние / загрузка | `ModalDialog` / `EmptyState` / `SkeletonBlock` | `Show Badge=true` / `Action / Search` (+ `ActionButton`) / `Height=120` |
| Разбор ответа квиза | `Feedback Banner` | `Tone=Success|Error` (`Title`, `Body`, ширина `FILL`) |
| Аватар / стрик | `Avatar` / `Heatmap` | `Size=64` (`Initials`) / 7 дней |
| Код / ИИ-чип | `Code Window` / `AI Prompt Chip` | `Body/Code` 14/24 / `Label` |
| Статус / прогресс | `Badge` / `ProgressBar` | `Tone=Accent` / `Complete=false` |
| Чекбокс / тумблер / тоггл / строка | `Checkbox` / `Switch` / `Tabs/Toggle` / `List item` | `Checked=False` / `On=True` / `First` / `Show Chevron=true` |
| Уведомление / разделитель | `Toast` / `Divider` | `Message` / `1 px border/default` |

## Размеры

- Базовый экран: **375 × 812** (проверка на **320 px**). `StatusBar` = 47 px, `HomeIndicator` = 34 px.
- Отступы: `space/lg` (**16 px**), `space/xl` (**24 px**). Радиусы: `sm` 8, `md` 12, `lg` 16, `full` 9999.
- Текстовые стили: `Display` (28/36), `H1` (24/32), `H2` (18/24), `H3` (16/24), `Body` (16/24), `Body/Code` (14/24), `Label` (14/20), `Caption` (12/16).

## Чего в системе нет

- Таблиц данных (Data Table) — заменяются `Card` или строками `Auto Layout`.
- Светлой темы (`Light`) и десктопных сайдбаров (`Header/App` 1440 px адаптирован в `TopAppBar` + `BottomTabBar`).
- Локальных одиночных блоков вроде `Card/Completion` (1 экран — остаётся локальным).

## Порядок работы

1. Для новой фичи сначала прочитай `features/<фича>/brief.md` и доску FigJam (`get_figjam` по `Rule 28`); если брифа нет — предложи запустить `brace-brainstorm`.
2. Открой `screens.md` и выбери ближайший эталон.
3. Сверь ключи в `keys.md`, `tokens.md`, `icons.md` и паттерны в `recipes.md` / `arrows.md` (если в песочнице прямой `import*ByKeyAsync` токена вроде `text/secondary` не сработал, проверь `search_design_system` и используй `text/primary`/`text/muted` либо встроенную иконку инстанса).
4. Собери экран `375 × 812` со `StatusBar` + `TopAppBar` + `Content` (`FILL`) + `HomeIndicator` и проверь на `320 px` (`0` сырых значений и переполнений).

## Справочники

| Файл | Когда открывать |
|---|---|
| [references/keys.md](references/keys.md) | Перед вставкой любого компонента (`nodeId`, `key`, свойства `Label#...`) |
| [references/tokens.md](references/tokens.md) | При привязке цветов `Theme`, `Spacing & Sizing` и текстовых стилей |
| [references/icons.md](references/icons.md) | Когда нужна иконка Lucide 24×24 (`nodeId` и `key`) |
| [references/screens.md](references/screens.md) | Перед созданием нового экрана — выбрать эталон из `Templates` (`24` экрана) |
| [references/states-matrix.md](references/states-matrix.md) | Матрица `24 × 8` (экран × состояние: ссылки, `N/A`, открытые вопросы) |
| [references/recipes.md](references/recipes.md) | При написании JS-скриптов `use_figma` |
| [references/flows.md](references/flows.md) | Статичная карта `Flow Map` (`32` стрелки), кликабельный прототип `Templates` (`64` реакции, `Core Flow (E2E)`) |
| [references/arrows.md](references/arrows.md) | Правила `Flow Map`, клонирование `CONNECTOR` (`«Далее:»` только дубль), `0` пересечений |
| [references/accessibility.md](references/accessibility.md) | Аудит контраста WCAG 2.1 (`229` текстов) и зон нажатия (`≥ 44×44 px`) |
| [references/components-matrix.md](references/components-matrix.md) | Матрица `25` публичных компонентов и сводка покрытия состояний |
| [references/benchmarks.md](references/benchmarks.md) | Скриншоты и паттерны конкурентов (`References` `109:648`), гипотезы для следующих версий |
| [references/test-log.md](references/test-log.md) | Для проверки истории багов и регрессионных тестов |
| [references/changelog.md](references/changelog.md) | Для сверки текущей версии и изменений |
