# Контейнеры, компоненты и связи внутри «Системы заказов»

!element orders {
    web = container "Веб-приложение" "UI для клиента и поддержки" "HTTPS"
    api = container "Order API" "Сценарии заказа" "Spring Boot" {
        controller = component "OrderController" "REST API" "Spring MVC"
        appService = component "OrderApplicationService" "Сценарии заказа" "Java"
        repository = component "OrderRepository" "Доступ к PostgreSQL" "Spring Data JDBC"
        cacheAccess = component "OrderCacheAccess" "Кэш статусов и идемпотентность" "Spring Data Redis"
        eventPublisher = component "OrderEventPublisher" "Публикация событий заказа" "Spring Kafka"
        integration = component "IntegrationGateway" "Исходящие интеграции" "Java"
    }
    db = container "PostgreSQL" "Заказы и статусы" "PostgreSQL" {
        tags "Database"
    }
    cache = container "Redis" "Кэш статуса заказа" "Redis" {
        tags "Database"
    }
    broker = container "Kafka" "События заказа" "Apache Kafka" {
        tags "Message Broker"
    }
}

orders.web -> orders.api "Вызывает API" "JSON/HTTPS"

orders.api -> orders.db "Читает и пишет" "SQL/TCP"
orders.api -> orders.cache "Читает и пишет кэш" "Redis protocol"
orders.api -> orders.broker "Публикует события" "Kafka protocol"

orders.api -> payments "Инициирует оплату" "HTTPS"
orders.api -> wms "Резервирует товар" "HTTPS"
orders.api -> delivery "Создаёт доставку" "HTTPS"
orders.api -> notifications "Запрашивает уведомления" "HTTPS"

orders.api.controller -> orders.api.appService "Использует"
orders.api.appService -> orders.api.repository "Использует"
orders.api.appService -> orders.api.cacheAccess "Использует"
orders.api.appService -> orders.api.eventPublisher "Использует"
orders.api.appService -> orders.api.integration "Использует"

orders.api.repository -> orders.db "SQL"
orders.api.cacheAccess -> orders.cache "Redis protocol"
orders.api.eventPublisher -> orders.broker "Kafka protocol"

orders.api.integration -> payments "Оплата" "HTTPS"
orders.api.integration -> wms "Склад" "HTTPS"
orders.api.integration -> delivery "Доставка" "HTTPS"
orders.api.integration -> notifications "Уведомления" "HTTPS"