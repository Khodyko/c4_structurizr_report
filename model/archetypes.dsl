# Переиспользуемые типы: внешние системы, БД, HTTPS-связи

archetypes {
    externalSystem = softwareSystem {
        tags "External"
    }
    datastore = container {
        tags "Database"
    }
    https = -> {
        technology "HTTPS"
    }
}