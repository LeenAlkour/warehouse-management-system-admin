class OrderResponse {
  final bool success;
  final String filterType;
  final List<Order> data;

  OrderResponse({
    required this.success,
    required this.filterType,
    required this.data,
  });

  factory OrderResponse.fromJson(Map<String, dynamic> json) {
    return OrderResponse(
      success: json['success'] ?? false,
      filterType: json['filter_type'] ?? 'all',
      data: (json['data'] as List)
          .map((item) => Order.fromJson(item))
          .toList(),
    );
  }
}
// models/order_model.dart
enum OrderFilterType {
  all('الكل'),
  received('المستلمة'),
  notReceived('غير المستلمة');

  final String arabicName;
  const OrderFilterType(this.arabicName);

  static OrderFilterType fromString(String value) {
    switch (value) {
      case 'received':
        return OrderFilterType.received;
      case 'not_received':
        return OrderFilterType.notReceived;
      default:
        return OrderFilterType.all;
    }
  }
}
class Order {
  final int orderId;
  final int customerId;
  final String customerName;
  final double invoiceAmount;
  final String status;
  final String paymentType;
  final DateTime date;
  final String orderType;

  Order({
    required this.orderId,
    required this.customerId,
    required this.customerName,
    required this.invoiceAmount,
    required this.status,
    required this.paymentType,
    required this.date,
    required this.orderType,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      orderId: json['order_id'] ?? 0,
      customerId: json['customer_id'] ?? 0,
      customerName: json['customer_name'] ?? '',
      invoiceAmount: double.parse(json['invoice_amount'] ?? '0.0'),
      status: json['status'] ?? '',
      paymentType: json['payment_type'] ?? '',
      date: DateTime.parse(json['date'] ?? DateTime.now().toString()),
      orderType: json['order_type'] ?? '',
    );
  }
}