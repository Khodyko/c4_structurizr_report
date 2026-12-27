workspace "Система заказов" "Демо для доклада C4 + Structurizr" {

    !identifiers hierarchical
    !docs docs
    !adrs decisions

    model {
        !include model/archetypes.dsl
        !include model/landscape.dsl
        !include model/containers.dsl
        !include model/context.dsl
    }

    views {
        !include views/styles.dsl
        !include views/c4-views.dsl
    }
}