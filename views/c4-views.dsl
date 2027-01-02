# Четыре уровня C4: C1–C3 и component view с классами (Code)

systemContext orders "SystemContext" "C1: кто с кем на периметре" {
    include *
    default
    autoLayout lr
}

container orders "Containers" "C2: только внутренности Системы заказов" {
    //include *
    include orders.web orders.api orders.db
    exclude payments
    exclude customer
    exclude "customer -> orders.web"
    exclude "orders.api -> payments"
    autoLayout lr
}

component orders.api "Components-API" "C3: логические компоненты Order API" {
    include orders.api.controller orders.api.orderService orders.db
    exclude orders.api.orderValidator orders.api.createOrderRequest orders.api.orderRepository
    exclude orders.web payments customer
    exclude "customer -> orders.web"
    exclude "orders.api -> payments"
    autoLayout lr
}

component orders.api "Code-API" "C4: классы и DTO в Order API" {
    include orders.api.controller orders.api.orderValidator orders.api.createOrderRequest orders.api.orderService orders.api.orderRepository orders.db
    exclude orders.web payments customer
    exclude "customer -> orders.web"
    exclude "orders.api -> payments"
    autoLayout lr
}