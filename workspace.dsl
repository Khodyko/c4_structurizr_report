workspace "Система заказов" "Демо для доклада C4 + Structurizr" {

    !identifiers hierarchical

    model {
        !include landscape.dsl
        !include container.dsl
        !include context.dsl
    }

    views {
        !include styles.dsl

        systemContext orders "SystemContext" "Диаграмма контекста: Система заказов" {
            include *
            default
            autoLayout lr
        }

        container orders "Containers" "Контейнеры: Система заказов" {
            include orders.web orders.api orders.db orders.cache orders.broker
            exclude payments wms delivery notifications customer support
            exclude "orders.api -> payments"
            exclude "orders.api -> wms"
            exclude "orders.api -> delivery"
            exclude "orders.api -> notifications"
            exclude "customer -> orders.web"
            exclude "support -> orders.web"
            autoLayout lr
        }

        component orders.api "Components-API" "Компоненты Order API" {
            include orders.api.controller orders.api.appService orders.api.repository
            include orders.api.cacheAccess orders.api.eventPublisher orders.api.integration
            include orders.db orders.cache orders.broker
            exclude payments wms delivery notifications customer support orders.web
            exclude "orders.api.integration -> payments"
            exclude "orders.api.integration -> wms"
            exclude "orders.api.integration -> delivery"
            exclude "orders.api.integration -> notifications"
            autoLayout lr
        }
    }
}