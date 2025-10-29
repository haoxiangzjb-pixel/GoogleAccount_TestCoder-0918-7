namespace java com.example.order
namespace py order_service

// Define an order item
struct OrderItem {
    1: i32 productId,
    2: string productName,
    3: i32 quantity,
    4: double price
}

// Define an order
struct Order {
    1: i64 orderId,
    2: string customerName,
    3: string customerEmail,
    4: list<OrderItem> items,
    5: double totalAmount,
    6: string status,
    7: i64 createdAt
}

// Define exceptions
exception OrderNotFoundException {
    1: string message
}

exception InvalidOrderException {
    1: string message
}

// Define the service
service OrderService {
    // Create a new order
    i64 createOrder(1: Order order) throws (1: InvalidOrderException e),
    
    // Get an order by ID
    Order getOrder(1: i64 orderId) throws (1: OrderNotFoundException e),
    
    // Update an order
    bool updateOrder(1: i64 orderId, 2: Order order) throws (1: OrderNotFoundException e, 2: InvalidOrderException e),
    
    // Delete an order
    bool deleteOrder(1: i64 orderId) throws (1: OrderNotFoundException e),
    
    // List all orders
    list<Order> listOrders(),
    
    // Change order status
    bool updateOrderStatus(1: i64 orderId, 2: string status) throws (1: OrderNotFoundException e)
}