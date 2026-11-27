---
name: brace-ds
description: "v1.1.1 — Design system skill for Brace (coding school mobile app, iOS & Android, 375x812, Dark theme only, EN). Use when building, updating, or reviewing mobile screens in Figma for Brace: школа программирования, вход, онбординг, дашборд, каталог курсов, урок, квиз, оплата, профиль, модалки, формы, пустые состояния."
---

# Brace — Mobile Design System Skill

- **Figma System & Icons File Key:** `X5s743ne0xaIgKKMMCRaTz`
- **Source Web Reference File Key (Read-Only):** `S1yLTTLnRo0xlNJjWY6hxq`

## Железные правила

1. **Никаких сырых HEX и чисел:** всегда привязывай цвета, отступы и радиусы к переменным из `Theme` и `Spacing & Sizing`, потому что иначе ломается единая сетка 4 px и контраст.
2. **Не используй `Primitives` напрямую:** бери только семантические токены `Theme`, потому что `Primitives` скрыты от публикации.
3. **Не детачь компоненты:** собирай экраны только из инстансов и меняй контент через свойства, потому что детач рвёт обновления библиотеки.
4. **Соблюдай тач-зону ≥ 44 px:** на мобильных экранах используй `Button` размера `md` (44 px) или `lg` (52 px), `Input` (48 px), `Checkbox`/`Switch`/`Tabs/Toggle` (44 px), `List item` (56 px) и `Tab` (48 px), чтобы пользователь не промахивался пальцем.
5. **Всегда ставь `layoutSizingVertical = "HUG"` на `Card`, `TopAppBar`, `Code Window` и `Option Card`:** это гарантирует, что длинные заголовки и код переносятся без обрезки и наезда на ширине 320 px.
6. **Максимум 1 Primary CTA на экран:** для второстепенных действий бери `Secondary` или `Ghost`, чтобы не размывать фокус пользователя.
7. **Используй суффиксные ключи свойств при вызове `setProperties`:** читай `componentPropertyDefinitions` (например, `Label#9:0`, `Title#9:97`) вместо голых имён для TEXT/BOOLEAN/INSTANCE_SWAP, иначе API выбросит ошибку.
8. **Выравнивай табличные строки через фиксированную ширину колонки и `FILL`:** в списках-расписаниях без Data Table задавай короткой левой колонке фиксированную ширину (`40 px`), а основной колонке `FILL`.
9. **Используй нейтральные или вымышленные данные:** для профилей используй `student@brace.edu` и вымышленные имена вроде `Aliya Nurgalieva` — без реальных персональных данных.
10. **Передавай иконку в `Button` через instance swap (`Show Icon=true` + `Icon`):** для отображения иконки обязательно включай `Show Icon#9:28 = true` и передавай `nodeId` иконки из `icons.md` в `Icon#9:56`, иначе иконка останется скрытой.
11. **Используй `bg/overlay` (`#0A0D11B8`) для затемнения под модалкой:** не задавай прозрачность чёрного фона вручную.

## Продуктовые правила (из UX Research)

1. **Никаких upsell-кнопок на экране урока:** экран `Lesson` сфокусирован на коде и квизе, чтобы не отвлекать от обучения.
2. **OAuth выше формы входа:** на `Login` и `Sign Up` кнопки GitHub и Google располагай над полями Email/Password для снижения трения.
3. **Онбординг с прогрессом, «Назад» и «Пропустить»:** всегда показывай `ProgressBar`, кнопку `Back` в `TopAppBar` и `Ghost`-кнопку `Skip for now`, чтобы студент не чувствовал себя запертым.
4. **Skeleton вместо пустого экрана загрузки:** при загрузке данных показывай плейсхолдеры `bg/surface` / `bg/elevated`, а не пустой фон.
5. **AI Prompt Chips на экране урока:** добавляй готовые чипы подсказок (`AI Prompt Chip`), чтобы студент мог задать вопрос ИИ-ментору в один тап.
6. **Полная стоимость продления внутри карточки тарифа:** на `Plans` / `Checkout` пиши цену продления и условия отмены прямо в `Card`, чтобы не было скрытых платежей.
7. **В квизах используй `Option Card`, а не `Button`:** варианты ответа в тестах содержат заголовок и пояснение, поэтому для них берётся `Option Card` (`Selected=True/False`).

## Каталог: что когда брать

| Задача | Компонент | Вариант по умолчанию |
|---|---|---|
| Главная кнопка экрана | `Button` | `Variant=Primary, Size=lg, State=Default` |
| Второстепенное действие / OAuth | `Button` | `Variant=Secondary, Size=md, State=Default` |
| Поле ввода | `Input` | `State=Default` (`Label`, `Value`) |
| Выбор цели / ответа квиза | `Option Card` | `Selected=False` (`Title`, `Subtitle`) |
| Шапка экрана | `TopAppBar` | `Show Back=true` (`Title`) |
| Нижняя навигация | `BottomTabBar` | `Active=Courses` (`Courses|Practice|Profile`) |
| Карточка курса / плана | `Card` | `Title`, `Subtitle`, `Meta` |
| Блок кода | `Code Window` | `Filename`, `Code` (`Body/Code` 14/24) |
| ИИ-подсказка | `AI Prompt Chip` | `Label` |
| Статус / тег | `Badge` | `Tone=Accent` (`Label`) |
| Прогресс | `ProgressBar` | `Label` |
| Чекбокс / переключатель | `Checkbox` / `Switch` | `Checked=False` / `On=True` |
| Переключатель тарифов / режимов | `Tabs/Toggle` | `Active=First` (`First`, `Second`) |
| Строка настроек / меню | `List item` | `Show Chevron=true` (`Title`, `Subtitle`) |
| Полоса активности (стрик) | `Heatmap` | 7 дней (`heatmap/0..3`) |
| Уведомление / разделитель | `Toast` / `Divider` | `Message` / `1 px border/default` |

## Размеры

- Базовый экран: **375 × 812** (обязательная проверка на **320 px**).
- Отступы: `space/lg` (**16 px**) для экранов и карточек; `space/xl` (**24 px**) между секциями.
- Радиусы: `radius/sm` (8 px), `radius/md` (12 px), `radius/lg` (16 px), `radius/full` (9999 px).
- Текстовые стили: `Display` (28/36), `H1` (24/32), `H2` (18/24), `H3` (16/24), `Body` (16/24), `Body/Code` (14/24), `Label` (14/20), `Caption` (12/16).

## Чего в системе нет

- Таблиц данных (Data Table) — на мобильных заменяются `Card` или строками с `Auto Layout`.
- Отдельного компонента `ModalDialog` — собирается из `bg/surface` + `radius/lg` + `Button`.
- Светлой темы (`Light`) и десктопных сайдбаров (`Header/App` 1440 px адаптирован в `TopAppBar` + `BottomTabBar`).
- Локальных одиночных блоков вроде `Card/Completion` (встречается на 1 экране — не выносится в библиотеку).

## Порядок работы

1. Прочитай нужный справочник из таблицы ниже.
2. Создай фрейм `375 × 812` с `Auto Layout` (Vertical) и фоном `Theme / bg/canvas`.
3. Добавь `TopAppBar`, контейнер `Content` (`padding = space/lg`, `gap = space/lg`, `FILL`) и `BottomTabBar` для верхнеуровневых экранов.
4. Меняй свойства инстансов через суффиксные ключи из `componentPropertyDefinitions` (см. правило 7).
5. Проверь экран на `320 px` и убедись, что справа нет сырых HEX/чисел.

## Справочники

| Файл | Когда открывать |
|---|---|
| [references/keys.md](references/keys.md) | Перед вставкой любого компонента или варианта (`nodeId`, `key`, свойства `Label#...`) |
| [references/tokens.md](references/tokens.md) | При привязке цветов `Theme`, отступов `Spacing & Sizing` и текстовых стилей |
| [references/icons.md](references/icons.md) | Когда нужна иконка Lucide 24×24 (`nodeId` и `key`) |
| [references/test-log.md](references/test-log.md) | Для проверки истории багов и добавленных правил |
| [references/changelog.md](references/changelog.md) | Для сверки текущей версии и изменений |
