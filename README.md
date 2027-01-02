# c4report

Материалы доклада **C4 + Structurizr** и демо-модель «Система заказов».

## Просмотр диаграмм (Structurizr local)

```bash
docker compose up -d
```

Открыть [http://localhost:8080](http://localhost:8080). Точка входа: [workspace.dsl](workspace.dsl); фрагменты подключаются через `!include`:

```text
workspace.dsl          # !docs, !adrs, сборка model/views
model/
  archetypes.dsl       # External, Database, HTTPS
  landscape.dsl        # orders + payments
  containers.dsl       # web, api, db, компоненты
  context.dsl          # клиент и связи с периметра
views/
  styles.dsl
  c4-views.dsl         # SystemContext, Containers, Components-API, Code-API
docs/                  # Markdown (!docs)
decisions/             # ADR (!adrs)
```

Порядок `!include` в `model {}` важен: **archetypes → landscape → containers → context** (не `!include` на всю папку: `context.dsl` ссылается на `orders.web`).

Карта тем для доклада: [docs/structurizr-teaching-map.md](docs/structurizr-teaching-map.md).

**Демо на сцене:** [docs/live-demo.md](docs/live-demo.md) — провалиться внутрь (double-click), на C3 без периметра с C2. Закладка: `http://localhost:8080/workspace/1/diagrams#SystemContext`.

Экспорт в Mermaid / PlantUML (для слайдов или GitHub):

```bash
docker run --rm --user "$(id -u):$(id -g)" \
  -v "$PWD:/usr/local/structurizr" structurizr/structurizr export \
  -w /usr/local/structurizr/workspace.dsl -f mermaid -o /usr/local/structurizr/diagrams
```

Готовые файлы: [diagrams/](diagrams/).

## Модульность и enterprise

Ключевое слово [`!include`](https://docs.structurizr.com/dsl/includes) подставляет файл, каталог или URL. В этом репозитории — **модульный монорепозиторий**: одна команда, одна модель, разбиение по слоям `model/` и `views/`. При росте удобны тонкие агрегаторы (`model/core.dsl`, `model/external.dsl`) со списком подключаемых файлов.

| Подход | Когда уместен |
|--------|----------------|
| Модульный монорепозиторий (`!include`) | Продукт в одном git, средний ландшафт, доклад и демо |
| Workspace на команду (`configuration { scope softwaresystem }`) | Несколько команд: свой `workspace.dsl` у сервиса, публикация на Structurizr Server (`push`) |
| Каталог систем + `workspace extends` | Крупная организация: общий [system catalog](https://docs.structurizr.com/workspaces/enterprise) (только `softwareSystem`), детали своей системы через `!element` |
| Один uber-workspace со сотнями `!include` из всех репозиториев | Антипаттерн: масштаб, порядок зависимостей в императивном DSL, единая точка отказа |

Для повторяющихся фрагментов внутри контейнера см. [Shared components](https://docs.structurizr.com/dsl/cookbook/shared-components/). Альтернатива разбиению по слоям — по доменам: `model/domains/<имя>/`, связи между доменами в корневом `workspace.dsl`.

## MCP в Cursor

Конфигурация: [.cursor/mcp.json](.cursor/mcp.json). После правок перезагрузите серверы: **Settings → MCP**.

### Structurizr

Удалённый сервер [mcp.structurizr.com](https://mcp.structurizr.com/mcp).  
Документация: [Structurizr MCP](https://docs.structurizr.com/ai/mcp).

### Google Slides ([@a1-x-tech/mcp-google-slides](https://github.com/A1-x-Tech/mcp-google-slides))

Локальный stdio-сервер через `npx`, Google Cloud на старте **не нужен** (встроенный OAuth).

**Подключение:**

1. **Settings → MCP** → перезагрузить **google-slides** (должен стать зелёным).
2. В чате агента: «подключи Google Slides» — агент вызовет `start_login`, даст ссылку на согласие Google; редирект поймает `127.0.0.1` на этой машине.
3. Токены сохраняются в `~/.config/mcp-google-slides/credentials.json`.

Дек доклада: `1oOdnmWSJX4y8ARGkAA5AZYTyxapuJpT6YvPWlZwHzjs` ([редактор](https://docs.google.com/presentation/d/1oOdnmWSJX4y8ARGkAA5AZYTyxapuJpT6YvPWlZwHzjs/edit)).

Комментарии и экспорт PDF/PPTX на **чужих** деках с встроенным клиентом могут не работать — тогда свой OAuth через `setup_instructions` / `set_client` в [документации пакета](https://github.com/A1-x-Tech/mcp-google-slides).

## Документация доклада

- [example-order-system.md](docs/example-order-system.md) — описание примера
- [structurizr-teaching-map.md](docs/structurizr-teaching-map.md) — тема доклада → файл → UI
- [structurizr-teaching-notes.md](docs/structurizr-teaching-notes.md) — тезисы, файлы и как это работает (кратко)
- [talk-detailed.md](docs/talk-detailed.md) — поинты по блокам
- [talk-slides.md](docs/talk-slides.md) — слайды
- [presentation-style.md](docs/presentation-style.md) — фоны, шрифты, цвета, правила вёрстки
- [presentation-image-generation.md](docs/presentation-image-generation.md) — правила GenerateImage (тип A/B, палитра, промпты)