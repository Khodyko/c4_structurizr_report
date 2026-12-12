# c4report

Материалы доклада **C4 + Structurizr** и демо-модель «Система заказов».

## Просмотр диаграмм (Structurizr local)

```bash
docker compose up -d
```

Открыть [http://localhost:8080](http://localhost:8080). Модель: [workspace.dsl](workspace.dsl).

Экспорт в Mermaid / PlantUML (для слайдов или GitHub):

```bash
docker run --rm --user "$(id -u):$(id -g)" \
  -v "$PWD:/usr/local/structurizr" structurizr/structurizr export \
  -w /usr/local/structurizr/workspace.dsl -f mermaid -o /usr/local/structurizr/diagrams
```

Готовые файлы: [diagrams/](diagrams/).

## MCP Structurizr (Cursor)

В проекте: [.cursor/mcp.json](.cursor/mcp.json) — удалённый сервер [mcp.structurizr.com](https://mcp.structurizr.com/mcp).

После изменения конфигурации перезагрузите MCP в Cursor (Settings → MCP).

Документация: [Structurizr MCP](https://docs.structurizr.com/ai/mcp).

## Документация доклада

- [example-order-system.md](docs/example-order-system.md) — описание примера
- [talk-detailed.md](docs/talk-detailed.md) — поинты по блокам
- [talk-slides.md](docs/talk-slides.md) — слайды