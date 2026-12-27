# Акторы и связи уровня взаимодействия с системой

customer = person "Клиент" "Оформляет заказы"

customer -> orders.web "Оформляет заказ" "HTTPS"
orders.api --https-> payments "Инициирует оплату"