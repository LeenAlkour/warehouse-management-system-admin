class CustomerOrder {
  final int customerId;
  final String customerName;
  final int orderId;
  final String paymentType;
  final double orderTotal;
  final double totalInstallmentsPaid;
  final double remainingBalance;

  CustomerOrder({
    required this.customerId,
    required this.customerName,
    required this.orderId,
    required this.paymentType,
    required this.orderTotal,
    required this.totalInstallmentsPaid,
    required this.remainingBalance,
  });

  factory CustomerOrder.fromJson(Map<String, dynamic> json) {
    return CustomerOrder(
      customerId: json['customer_id'],
      customerName: json['customer_name'],
      orderId: json['order_id'],
      paymentType: json['payment_type'],
      orderTotal: double.parse(json['order_total'].toString()),
      totalInstallmentsPaid: double.parse(json['total_installments_paid'].toString()),
      remainingBalance: double.parse(json['remaining_balance'].toString()),
    );
  }
}