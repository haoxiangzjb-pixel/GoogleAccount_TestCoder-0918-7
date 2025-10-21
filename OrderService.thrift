namespace java com.example.orderservice
namespace py order_service
namespace cpp order_service

// Тип статуса заказа
enum OrderStatus {
    PENDING = 1,
    CONFIRMED = 2,
    PROCESSING = 3,
    SHIPPED = 4,
    DELIVERED = 5,
    CANCELLED = 6
}

// Структура товара в заказе
struct OrderItem {
    1: i32 productId,
    2: string name,
    3: i32 quantity,
    4: double price
}

// Структура заказа
struct Order {
    1: i64 orderId,
    2: string customerName,
    3: string customerEmail,
    4: list<OrderItem> items,
    5: double totalAmount,
    6: OrderStatus status,
    7: i64 createdAt,
    8: i64 updatedAt
}

// Исключение для ошибок сервиса
exception OrderException {
    1: string message,
    2: i32 errorCode
}

// Основной сервис заказов
service OrderService {
    // Создать новый заказ
    i64 createOrder(1: string customerName, 2: string customerEmail, 3: list<OrderItem> items) throws (1: OrderException ex),
    
    // Получить информацию о заказе по ID
    Order getOrder(1: i64 orderId) throws (1: OrderException ex),
    
    // Обновить статус заказа
    bool updateOrderStatus(1: i64 orderId, 2: OrderStatus status) throws (1: OrderException ex),
    
    // Получить список всех заказов клиента
    list<Order> getOrdersByCustomer(1: string customerEmail) throws (1: OrderException ex),
    
    // Получить все заказы с определенным статусом
    list<Order> getOrdersByStatus(1: OrderStatus status) throws (1: OrderException ex),
    
    // Отменить заказ
    bool cancelOrder(1: i64 orderId) throws (1: OrderException ex)
}