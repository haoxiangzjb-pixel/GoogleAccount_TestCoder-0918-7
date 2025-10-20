namespace java com.example.orderservice
namespace cpp order_service

// Типы данных для заказа
struct Order {
  1: i32 id,
  2: string customerName,
  3: string customerEmail,
  4: list<OrderItem> items,
  5: double totalAmount,
  6: string status,
  7: i64 createdAt
}

struct OrderItem {
  1: i32 productId,
  2: string productName,
  3: i32 quantity,
  4: double price
}

struct CreateOrderRequest {
  1: string customerName,
  2: string customerEmail,
  3: list<OrderItem> items
}

struct CreateOrderResponse {
  1: bool success,
  2: i32 orderId,
  3: string message
}

struct GetOrderRequest {
  1: i32 orderId
}

struct GetOrderResponse {
  1: bool success,
  2: Order order,
  3: string message
}

struct UpdateOrderStatusRequest {
  1: i32 orderId,
  2: string newStatus
}

struct UpdateOrderStatusResponse {
  1: bool success,
  2: string message
}

exception OrderException {
  1: string message
}

// Сервис для обработки заказов
service OrderService {
  // Создать новый заказ
  CreateOrderResponse createOrder(1: CreateOrderRequest request) throws (1: OrderException ex),
  
  // Получить информацию о заказе
  GetOrderResponse getOrder(1: GetOrderRequest request) throws (1: OrderException ex),
  
  // Обновить статус заказа
  UpdateOrderStatusResponse updateOrderStatus(1: UpdateOrderStatusRequest request) throws (1: OrderException ex),
  
  // Получить все заказы клиента
  list<Order> getCustomerOrders(1: string customerEmail) throws (1: OrderException ex),
  
  // Получить все заказы
  list<Order> getAllOrders() throws (1: OrderException ex)
}