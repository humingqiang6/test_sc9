namespace java com.example.order
namespace py order_service
namespace cpp order_service

// Enum for order status
enum OrderStatus {
    PENDING = 1,
    CONFIRMED = 2,
    PROCESSING = 3,
    SHIPPED = 4,
    DELIVERED = 5,
    CANCELLED = 6
}

// Struct for order items
struct OrderItem {
    1: i32 product_id,
    2: string product_name,
    3: i32 quantity,
    4: double price
}

// Struct for order
struct Order {
    1: i64 order_id,
    2: string customer_id,
    3: list<OrderItem> items,
    4: double total_amount,
    5: string currency,
    6: i64 order_date,
    7: OrderStatus status,
    8: string shipping_address
}

// Exception for order not found
exception OrderNotFoundException {
    1: string message
}

// Exception for invalid order
exception InvalidOrderException {
    1: string message
}

// Service definition
service OrderService {
    // Create a new order
    Order create_order(1: Order order) throws (1: InvalidOrderException e),
    
    // Get order by ID
    Order get_order(1: i64 order_id) throws (1: OrderNotFoundException e),
    
    // Update order status
    bool update_order_status(1: i64 order_id, 2: OrderStatus status) throws (1: OrderNotFoundException e),
    
    // Cancel order
    bool cancel_order(1: i64 order_id) throws (1: OrderNotFoundException e),
    
    // List orders for a customer
    list<Order> get_orders_by_customer(1: string customer_id),
    
    // Get all orders
    list<Order> get_all_orders()
}