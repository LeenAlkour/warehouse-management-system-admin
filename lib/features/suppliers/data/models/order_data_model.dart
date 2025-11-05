// order_data_model.dart
class OrderData {
  final int supplierId;
  final String expectedDeliveryDate;
  final String orderNotes;
  final List<OrderItem> items;

  OrderData({
    required this.supplierId,
    required this.expectedDeliveryDate,
    required this.orderNotes,
    required this.items,
  });

  Map<String, dynamic> toJson() {
    return {
      'supplier_id': supplierId,
      'expected_delivery_date': expectedDeliveryDate,
      'order_notes': orderNotes,
      'items': items.map((item) => item.toJson()).toList(),
    };
  }

  factory OrderData.fromJson(Map<String, dynamic> json) {
    return OrderData(
      supplierId: json['supplier_id'],
      expectedDeliveryDate: json['expected_delivery_date'],
      orderNotes: json['order_notes'],
      items: (json['items'] as List)
          .map((item) => OrderItem.fromJson(item))
          .toList(),
    );
  }
}

class OrderItem {
  final int itemId;
  final int unitId;
  final int quantity;
  final double price;
  final double unitWeight;

  OrderItem({
    required this.itemId,
    required this.unitId,
    required this.quantity,
    required this.price,
    required this.unitWeight,
  });

  Map<String, dynamic> toJson() {
    return {
      'item_id': itemId,
      'unit_id': unitId,
      'quantity': quantity,
      'price': price,
      'unit_weight': unitWeight,
    };
  }

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      itemId: json['item_id'],
      unitId: json['unit_id'],
      quantity: json['quantity'],
      price: (json['price'] as num).toDouble(),
      unitWeight: (json['unit_weight'] as num).toDouble(),
    );
  }
}