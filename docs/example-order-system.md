# Пример для доклада: «Система заказов» (минимальная модель)

Учебный домен для C4 и Structurizr DSL. Исходного кода нет — только текст модели в git.

## Назначение

Клиент оформляет заказ через веб; Order API сохраняет данные и инициирует оплату во внешнем шлюзе.

## C1 — Context

| Элемент | Тип |
|---------|-----|
| Клиент | person |
| Система заказов | software system (наша) |
| Платёжный шлюз | external (`archetypes.externalSystem`) |

Файлы: [model/landscape.dsl](../model/landscape.dsl), [model/context.dsl](../model/context.dsl).

## C2 — Containers

| Контейнер | Назначение |
|-----------|------------|
| Веб-приложение | UI |
| Order API | Сценарии заказа |
| PostgreSQL | Данные (`archetypes.datastore`, тег Database) |

Файл: [model/containers.dsl](../model/containers.dsl). View: `Containers` в [views/c4-views.dsl](../views/c4-views.dsl).

## C3 — Components (Order API)

| Компонент | Назначение |
|-----------|------------|
| OrderController | REST |
| OrderService | Сценарии |

View: `Components-API` (scope `orders.api`).

## C4 — Code (классы в model)

| Элемент | Назначение |
|---------|------------|
| CreateOrderRequest | DTO тела запроса |
| OrderValidator | Валидация DTO |
| OrderRepository | Сохранение в БД |

View: `Code-API`. На C3 валидатор, DTO и репозиторий скрыты через `exclude` во view.

## Документация и решения

- Markdown: [docs/index.md](index.md), [docs/integration/payment.md](integration/payment.md) — `!docs docs`.
- ADR: [decisions/](../decisions/) — `!adrs decisions`.

## Демо в Structurizr local

```bash
docker compose up -d
```

[http://localhost:8080/workspace/1/diagrams#SystemContext](http://localhost:8080/workspace/1/diagrams#SystemContext)

Сценарий на сцене: [live-demo.md](live-demo.md).