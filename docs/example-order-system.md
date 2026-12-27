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

## Демо в Structurizr Lite

Запуск и пошаговый сценарий: [live-demo.md](live-demo.md).

Кратко: старт с **System Context**, double-click **Система заказов** → **Order API**, назад клавишей **`b`**.

Views в `workspace.dsl` ужаты для ощущения «окна внутрь»: на **Containers** и **Components-API** нет внешних систем (они только на C1).

---

## Артефакты в репозитории

| Файл | Роль |
|------|------|
| `workspace.dsl` | Модель и views |
| `diagrams/` | Экспорт Mermaid и C4-PlantUML (SystemContext, Containers, Components-API) |
| `img/image.png` | Плохая схема (всё на одном листе, те же сущности) |
| `img/simon-brown-workshop-sketch.jpg` | Фото схемы с воркшопа (Financial Risk System); источник: Simon Brown, *Visualising Software Architecture*, гл. 3.5 |
| `img/gallery-*.jpg` | Шесть антипаттернов гл. 3.5 (превью Leanpub): shopping-list, boxes-and-no-lines, functional-view, airline-route-map, generically-true, choose-your-own-adventure |
| `drawio/c1-context-legend.drawio` | Легенда элементов C1 (фирменный синий `#2666C7`, связи `#EB3366`) |
| `presentation/c1-context-legend.png` | Экспорт легенды на слайд `c4_slide_c1_legend` |
| `drawio/c2-containers-legend.drawio` | Легенда элементов C2 (фирменный `#2666C7`) |
| `presentation/c2-containers-legend.png` | Экспорт на слайд `c4_slide_c2_containers` |
| `drawio/c3-components-legend.drawio` | Легенда C3: компонент `#85BBF0`, граница контейнера, периметр C1/C2 |
| `presentation/c3-components-legend.png` | Экспорт на слайд `SLIDES_API803840701_0` (после C2) |
| `drawio/c4-code-legend.drawio` | Справочник UML Class: класс, интерфейс, пакет + 6 типов связей |
| `presentation/c4-code-legend.png` | Экспорт на слайд `SLIDES_API177644840_0` (после C3) |
| `docker compose up` | Structurizr local на :8080 |
| `.cursor/mcp.json` | MCP Structurizr для Cursor |

structurizr-java и репозиторий сервиса — за рамками доклада.