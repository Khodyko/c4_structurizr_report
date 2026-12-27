# Контейнеры и компоненты внутри «Системы заказов»

!element orders {
    web = container "Веб-приложение" "UI для клиента" "HTTPS"
    api = container "Order API" "Сценарии заказа" "Spring Boot" {
        controller = component "OrderController" "REST API" "Spring MVC"
        orderValidator = component "OrderValidator" "Валидация запроса" "Java"
        createOrderRequest = component "CreateOrderRequest" "Тело POST /orders" "DTO"
        orderService = component "OrderService" "Сценарии заказа" "Java"
        orderRepository = component "OrderRepository" "Доступ к заказам" "Spring Data JPA"
    }
    db = datastore "PostgreSQL" "Заказы и статусы"
}

orders.web -> orders.api "Вызывает API" "JSON/HTTPS"
orders.api.controller -> orders.api.orderValidator "Валидирует" "CreateOrderRequest"
orders.api.orderValidator -> orders.api.createOrderRequest "Проверяет"
orders.api.controller -> orders.api.orderService "Создаёт заказ" "CreateOrderRequest"
orders.api.orderService -> orders.api.orderRepository "Сохраняет"
orders.api.orderRepository -> orders.db "Читает и пишет" "SQL/TCP"