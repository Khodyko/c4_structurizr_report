workspace "Система заказов" "Демо для доклада C4 + Structurizr" {

    !identifiers hierarchical

    model {
        customer = person "Клиент" "Оформляет и отслеживает заказы"
        support = person "Оператор поддержки" "Сопровождает заказы"

        orders = softwareSystem "Система заказов" "Оформление и сопровождение заказов интернет-магазина" {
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

        payments = softwareSystem "Платёжный шлюз" "Приём оплаты" {
            tags "External"
        }
        wms = softwareSystem "Склад (WMS)" "Резерв и остатки" {
            tags "External"
        }
        delivery = softwareSystem "Служба доставки" "Создание отгрузки" {
            tags "External"
        }
        notifications = softwareSystem "Сервис уведомлений" "SMS, email, push" {
            tags "External"
        }

        customer -> orders.web "Оформляет и просматривает заказы" "HTTPS"
        support -> orders.web "Сопровождает заказы" "HTTPS"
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
    }

    views {
        systemContext orders "SystemContext" "Диаграмма контекста: Система заказов" {
            include *
            autoLayout lr
        }

        container orders "Containers" "Контейнеры: Система заказов" {
            include *
            autoLayout lr
        }

        component orders.api "Components-API" "Компоненты Order API" {
            include *
            autoLayout lr
        }

        styles {
            element "Element" {
                shape RoundedBox
            }
            element "Person" {
                shape Person
            }
            element "External" {
                background #999999
                color #ffffff
            }
            element "Database" {
                shape Cylinder
            }
            element "Message Broker" {
                shape Pipe
            }
        }
    }
}