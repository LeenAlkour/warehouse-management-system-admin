class PaymentData {
  final String paymentType;
  final double totalSales;
  final int ordersCount;

  PaymentData({
    required this.paymentType,
    required this.totalSales,
    required this.ordersCount,
  });

  factory PaymentData.fromJson(Map<String, dynamic> json) {
    return PaymentData(
      paymentType: json['payment_type'] ?? '',
      totalSales: double.parse(json['total_sales']?.toString() ?? '0.0'),
      ordersCount: json['orders_count'] ?? 0,
    );
  }
}

class PaymentResponse {
  final bool success;
  final List<PaymentData> data;

  PaymentResponse({
    required this.success,
    required this.data,
  });

  factory PaymentResponse.fromJson(Map<String, dynamic> json) {
    return PaymentResponse(
      success: json['success'] ?? false,
      data: (json['data'] as List<dynamic>?)
          ?.map((item) => PaymentData.fromJson(item))
          .toList() ?? [],
    );
  }
}