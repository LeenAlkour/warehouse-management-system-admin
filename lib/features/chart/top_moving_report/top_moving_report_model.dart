// models/top_moving_report_model.dart
class WarehouseResponse {
  final bool status;
  final List<WarehouseItem> data;

  WarehouseResponse({
    required this.status,
    required this.data,
  });

  factory WarehouseResponse.fromJson(Map<String, dynamic> json) {
    return WarehouseResponse(
      status: json['status'] ?? false,
      data: (json['data'] as List)
          .map((item) => WarehouseItem.fromJson(item))
          .toList(),
    );
  }
}

class WarehouseItem {
  final int itemId;
  final String itemName;
  final double totalQuantity;

  WarehouseItem({
    required this.itemId,
    required this.itemName,
    required this.totalQuantity,
  });

  factory WarehouseItem.fromJson(Map<String, dynamic> json) {
    return WarehouseItem(
      itemId: json['id'] ?? 0,
      itemName: json['name'] ?? '',
      totalQuantity: double.parse(json['total_quantity'] ?? '0.0'),
    );
  }
}