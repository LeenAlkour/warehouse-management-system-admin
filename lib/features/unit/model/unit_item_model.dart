
import '../../item/data/models/unit_model.dart';

class ItemUnit {
  final int? id;
  final int itemId;
  final int unitId;
  final double conversionFactor;
  final bool isDefault;
  final double sellingPrice;
  final UnitModel? unit;

  ItemUnit({
     this.id,
    required this.itemId,
    required this.unitId,
    required this.conversionFactor,
    required this.isDefault,
    required this.sellingPrice,
     this.unit,
  });

  factory ItemUnit.fromJson(Map<String, dynamic> json) {
    return ItemUnit(
      id: json['id'],
      itemId: json['item_id'],
      unitId: json['unit_id'],
      conversionFactor: double.parse(json['conversion_factor'].toString()),
      isDefault: json['is_default'] == 1,
      sellingPrice: double.parse(json['selling_price'].toString()),
      unit: UnitModel.fromJson(json['unit']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
     if(id!=null) 'id': id,
      'item_id': itemId.toString(),
      'unit_id': unitId.toString(),
      'conversion_factor': conversionFactor.toString(),
      'is_default': isDefault ? 1.toString() : 0.toString(),
      'selling_price': sellingPrice.toString(),
      if(unit!=null) 'unit': unit?.toJson(),
    };
  }
}

class UnitsResponse {
  final bool success;
  final List<ItemUnit> data;

  UnitsResponse({
    required this.success,
    required this.data,
  });

  factory UnitsResponse.fromJson(Map<String, dynamic> json) {
    return UnitsResponse(
      success: json['success'],
      data: (json['data'] as List)
          .map((item) => ItemUnit.fromJson(item))
          .toList(),
    );
  }
}