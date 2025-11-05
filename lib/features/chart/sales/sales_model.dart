class SalesModel {
  final String period;
  final double totalSales;
  final int ordersCount;

  SalesModel({
    required this.period,
    required this.totalSales,
    required this.ordersCount,
  });

  factory SalesModel.fromJson(Map<String, dynamic> json) {
    return SalesModel(
      period: json['period'],
      totalSales: double.parse(json['total_sales']),
      ordersCount: json['orders_count'],
    );
  }
}

class SalesResponse {
  final bool success;
  final List<SalesModel> data;

  SalesResponse({
    required this.success,
    required this.data,
  });

  factory SalesResponse.fromJson(Map<String, dynamic> json) {
    return SalesResponse(
      success: json['success'],
      data: (json['data'] as List)
          .map((item) => SalesModel.fromJson(item))
          .toList(),
    );
  }
}