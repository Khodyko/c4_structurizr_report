# Пример для доклада: «Система заказов»

Гипотетический продукт для C4 и Structurizr DSL. **Исходного кода нет** — только модель (`workspace.dsl`) и плохая схема для слайдов.

---

## Назначение

Интернет-магазин: оформление и сопровождение заказа до передачи в доставку.

**В модели:** жизненный цикл заказа, интеграции, внутренняя структура API.  
**Вне модели:** каталог товаров, биллинг, полная админка.

---

## C1 — Context

| Элемент | Тип |
|---------|-----|
| Клиент | person |
| Оператор поддержки | person |
| Система заказов | software system (наша) |
| Платёжный шлюз | external |
| Склад (WMS) | external |
| Служба доставки | external |
| Сервис уведомлений | external |

Примеры подписей на связях: оформляет заказ, оплачивает, резервирует товар, создаёт доставку, шлёт уведомление.

---

## C2 — Containers

Внутри **Системы заказов**:

| Контейнер | Технология |
|-----------|------------|
| Веб-приложение | HTTPS, UI для клиента и поддержки |
| Order API | Spring Boot, JSON/HTTPS |
| PostgreSQL | Заказы, статусы |
| Redis | Кэш статуса заказа, идемпотентность |
| Kafka | События заказа |

Связи: клиент и оператор → Web → API; API → PostgreSQL, Redis, Kafka; API → внешние системы (HTTP/API).

Container ≠ Docker. Деплой в модель не включаем.

---

## C3 — Components (только Order API)

| Компонент | Назначение |
|-----------|------------|
| OrderController | REST |
| OrderApplicationService | Сценарии заказа |
| OrderRepository | PostgreSQL |
| OrderCacheAccess | Redis |
| OrderEventPublisher | Kafka |
| IntegrationGateway | Исходящие вызовы: оплата, склад, доставка, уведомления |

Остальные контейнеры на C3 не раскрываем.

---

## C4 — Code

Не моделируем. При необходимости — IDE / UML отдельно.

---

## Артефакты в репозитории

| Файл | Роль |
|------|------|
| `workspace.dsl` | Модель и views |
| `diagrams/` | Экспорт Mermaid и C4-PlantUML (SystemContext, Containers, Components-API) |
| `img/image.png` | Плохая схема (всё на одном листе, те же сущности) |
| `docker compose up` | Structurizr local на :8080 |
| `.cursor/mcp.json` | MCP Structurizr для Cursor |

structurizr-java и репозиторий сервиса — за рамками доклада.