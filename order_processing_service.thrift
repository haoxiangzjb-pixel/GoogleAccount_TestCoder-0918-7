namespace java com.example.order
namespace py order_service
namespace go order
namespace php OrderService

// Enum for order status
enum OrderStatus {
  PENDING = 0,
  CONFIRMED = 1,
  PROCESSING = 2,
  SHIPPED = 3,
  DELIVERED = 4,
  CANCELLED = 5
}

// Structure for an order item
struct OrderItem {
  1: required i32 productId,
  2: required string productName,
  3: required i32 quantity,
  4: required double price
}

// Structure for an order
struct Order {
  1: required i64 orderId,
  2: required string customerId,
  3: required list<OrderItem> items,
  4: required double totalAmount,
  5: required string currency,
  6: required i64 createdAt,
  7: optional i64 updatedAt,
  8: optional string shippingAddress,
  9: optional string billingAddress,
  10: optional string notes,
  11: optional OrderStatus status = OrderStatus.PENDING
}

// Structure for response
struct OrderResponse {
  1: required bool success,
  2: optional string message,
  3: optional Order order
}

// Exception for order-related errors
exception OrderException {
  1: required string message,
  2: optional i32 errorCode
}

// Service definition
service OrderService {
  // Create a new order
  OrderResponse createOrder(1: Order order) throws (1: OrderException ex),
  
  // Get order by ID
  OrderResponse getOrder(1: i64 orderId) throws (1: OrderException ex),
  
  // Update an existing order
  OrderResponse updateOrder(1: Order order) throws (1: OrderException ex),
  
  // Cancel an order
  OrderResponse cancelOrder(1: i64 orderId) throws (1: OrderException ex),
  
  // Change order status
  OrderResponse updateOrderStatus(1: i64 orderId, 2: OrderStatus status) throws (1: OrderException ex),
  
  // Get all orders for a customer
  list<Order> getOrdersByCustomer(1: string customerId) throws (1: OrderException ex),
  
  // Get all orders with a specific status
  list<Order> getOrdersByStatus(1: OrderStatus status) throws (1: OrderException ex),
  
  // Get all orders
  list<Order> getAllOrders() throws (1: OrderException ex)
}