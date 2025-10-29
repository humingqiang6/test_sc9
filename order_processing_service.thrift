// Определение Thrift-сервиса для обработки заказов

namespace java com.example.order
namespace py order_service

// Типы данных для заказа
struct OrderItem {
  1: i32 productId,
  2: string name,
  3: i32 quantity,
  4: double price
}

struct Order {
  1: i32 orderId,
  2: list<OrderItem> items,
  3: string customerEmail,
  4: string shippingAddress,
  5: double totalAmount,
  6: string status,
  7: i64 createdAt
}

// Ответы для операций
struct OrderResponse {
  1: bool success,
  2: string message,
  3: Order order
}

struct OrderListResponse {
  1: bool success,
  2: string message,
  3: list<Order> orders
}

// Определение сервиса
service OrderService {
  // Создать новый заказ
  OrderResponse createOrder(1: Order order),
  
  // Получить заказ по ID
  OrderResponse getOrder(1: i32 orderId),
  
  // Обновить статус заказа
  OrderResponse updateOrderStatus(1: i32 orderId, 2: string status),
  
  // Получить все заказы клиента
  OrderListResponse getOrdersByCustomer(1: string customerEmail),
  
  // Получить все заказы
  OrderListResponse getAllOrders()
}