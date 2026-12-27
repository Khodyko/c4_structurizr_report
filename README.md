# c4report

Материалы доклада **C4 + Structurizr** и демо-модель «Система заказов».

## Просмотр диаграмм (Structurizr local)

```bash
docker compose up -d
```

Открыть [http://localhost:8080](http://localhost:8080). Точка входа модели: [workspace.dsl](workspace.dsl) (`landscape.dsl`, `context.dsl`, `container.dsl`, `styles.dsl`).

**Демо на сцене:** [docs/live-demo.md](docs/live-demo.md) — провалиться внутрь (double-click), на C3 без периметра с C2. Закладка: `http://localhost:8080/workspace/1/diagrams#SystemContext`.

Экспорт в Mermaid / PlantUML (для слайдов или GitHub):

```bash
docker run --rm --user "$(id -u):$(id -g)" \
  -v "$PWD:/usr/local/structurizr" structurizr/structurizr export \
  -w /usr/local/structurizr/workspace.dsl -f mermaid -o /usr/local/structurizr/diagrams
```

Готовые файлы: [diagrams/](diagrams/).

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
- [talk-detailed.md](docs/talk-detailed.md) — поинты по блокам
- [talk-slides.md](docs/talk-slides.md) — слайды
- [presentation-style.md](docs/presentation-style.md) — фоны, шрифты, цвета, правила вёрстки