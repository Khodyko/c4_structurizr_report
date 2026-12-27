# Справочник программных систем ландшафта

orders = softwareSystem "Система заказов" "Оформление и сопровождение заказов интернет-магазина"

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