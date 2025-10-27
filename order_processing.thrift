namespace java com.example.order
namespace py order_service
namespace cpp order_service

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
  1: i32 product_id,
  2: string product_name,
  3: i32 quantity,
  4: double price
}

// Structure for an order
struct Order {
  1: i64 order_id,
  2: string customer_id,
  3: list<OrderItem> items,
  4: double total_amount,
  5: string currency,
  6: string shipping_address,
  7: OrderStatus status,
  8: i64 created_at,
  9: i64 updated_at
}

// Structure for order creation request
struct CreateOrderRequest {
  1: string customer_id,
  2: list<OrderItem> items,
  3: string shipping_address,
  4: string currency
}

// Structure for order response
struct OrderResponse {
  1: bool success,
  2: string message,
  3: Order order
}

// Exception for order-related errors
exception OrderException {
  1: string message,
  2: i32 error_code
}

// Main service definition
service OrderService {
  // Create a new order
  OrderResponse create_order(1: CreateOrderRequest request) throws (1: OrderException ex),
  
  // Get order by ID
  OrderResponse get_order(1: i64 order_id) throws (1: OrderException ex),
  
  // Update order status
  bool update_order_status(1: i64 order_id, 2: OrderStatus status) throws (1: OrderException ex),
  
  // Cancel an order
  bool cancel_order(1: i64 order_id) throws (1: OrderException ex),
  
  // Get all orders for a customer
  list<Order> get_orders_by_customer(1: string customer_id) throws (1: OrderException ex),
  
  // Health check method
  bool ping()
}