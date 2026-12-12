# Brace — Arrows & Flow Map Rules (`arrows.md`, `v1.10.0`)

> Канонический справочник по страницам `Flow Map` (`178:47`), `Templates` (`1:37`), `Feature · Practice` (`176:35`) и раскладке стрелок `CONNECTOR` в `X5s743ne0xaIgKKMMCRaTz`.

## Главный принцип (`Flow Map` vs `Templates`)

1. **`«Далее:»` допустим ТОЛЬКО как текстовый дубль, а не замена стрелки.** Полная карта всех переходов живёт на странице **`Flow Map`** (`178:47` в `X5s743ne0xaIgKKMMCRaTz`) и в FigJam ([FSnmPb83JJXK1OjSTTprmu](https://www.figma.com/board/FSnmPb83JJXK1OjSTTprmu)): все `24` уникальных экрана показаны миниатюрами (`0.5×`), а все переходы нарисованы живыми клонированными `CONNECTOR`-стрелками с подписью действия пользователя и **`0` пересечений через экраны**.
2. **Выделение ядра на `Flow Map`:**
   - Стрелки ядра («Закрепление после ошибки»: `А1/А3 → Б1 → Б2 → Б3 → Б3.1 → Б4 → П3.0 → П3 → П4 → Б2`) красятся токеном **`Theme / accent/primary`** (`strokeWeight = 4`).
   - Все вспомогательные стрелки вне ядра красятся нейтральным токеном **`Theme / border/strong`** (`strokeWeight = 2`).
3. **На `Templates` (`1:37`) и в секциях фич (`Feature · Practice` `176:35`):** рисуются короткие `STRAIGHT`-стрелки с `0` пересечений (`RIGHT → LEFT`), а `Далее:` в карточке-аннотации `Card` и общая `Легенда` лишь дублируют дальние/возвратные переходы в помощь читателю макета 1:1.
4. **Шапка секции и заголовки дорожек:** собираются **только инстансами `Heading`** (`Level=H1` для шапки секции с описанием сверху слева, `Level=H2` для заголовка дорожки `Дорожка <буква> · <название>`), никогда сырыми `TEXT`-слоями.
5. **Формат имени фреймов экранов в новых секциях фич:** `<Раздел> / <код> · <название> · тёмная` (например, `Практика / П3.0 · Lesson Save (Default) · тёмная`).

## Правила клонирования `CONNECTOR`

1. **`figma.createConnector()` недоступен в Figma Design Plugin API:** всегда клонируй готовый образец `CONNECTOR` из `Components` (`102:495`, `102:496`, `127:148`). Если образца нет — скрипт обязан упасть с понятной ошибкой (`No CONNECTOR template found`).
2. **Параметры каждой стрелки:** `connectorLineType = "STRAIGHT"`, `connectorStartStrokeCap = "NONE"`, `connectorEndStrokeCap = "ARROW_LINES"`.
3. **Цвет и текст:** для `Flow Map` обводка ядра привязана к `Theme / accent/primary` (`strokeWeight = 4`), вне ядра — к `Theme / border/strong` (`strokeWeight = 2`); для локальных секций (`Templates`, `Feature · Practice`) — `Theme / accent/secondary` (`strokeWeight = 4`). Подпись (`a.text.characters`) формулируется словами пользователя («Нажал «Save to Practice»»), шрифт `Inter Regular 12`, заливка текста — `Theme / text/primary`, плашка `textBackground` — `Theme / bg/surface`.
4. **Имя слоя:** `Ядро · <подпись>` для стрелок ядра и `Стрелка · <подпись>` для прочих переходов.
5. **Критерий приёмки (`0` пересечений):** `findConnectorOverlaps(...)` по `absoluteBoundingBox` обязан возвращать `[]` относительно всех не-конечных экранов (и аннотаций/заголовков в секциях). Если стрелка пересекает экран — перекомпонуйте экраны, а не прячьте переход в текст.

## Запасной вариант (только для пустых тестовых файлов без `CONNECTOR`)

В изолированном пустом файле без вставленного `CONNECTOR` допустим временный `Line` (`4 px`, `accent/secondary`) + `Caption`-подпись с обязательной пометкой в отчёте; в основном файле `X5s743ne0xaIgKKMMCRaTz` запасной вариант запрещён — всегда используются живые образцы `102:495`/`102:496`/`127:148`.

## Каноническая проверка пересечений (`findConnectorOverlaps`)

```js
function findConnectorOverlaps(page, screenNodes) {
  const boxesOverlap = (a, b) =>
    a && b && a.x < b.x + b.width && a.x + a.width > b.x && a.y < b.y + b.height && a.y + a.height > b.y;
  const hits = [];
  for (const conn of page.children.filter(c => c.type === "CONNECTOR")) {
    const s = conn.connectorStart?.endpointNodeId, e = conn.connectorEnd?.endpointNodeId;
    for (const scr of screenNodes) {
      if (scr.id === s || scr.id === e) continue;
      if (boxesOverlap(conn.absoluteBoundingBox, scr.absoluteBoundingBox)) {
        hits.push({ conn: conn.name, screen: scr.name });
      }
    }
  }
  return hits;
}
```
