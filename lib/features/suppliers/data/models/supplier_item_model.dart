import '../../domain/entities/item_supplier_entity.dart';

class SupplierItemModel {
  final int? id;
  final String? name;
  final String? code;
  final dynamic description;
  final int? categoryId;
  final int? baseUnitId;
  final String? minimumStockLevel;
  final dynamic maximumStockLevel;
  final dynamic storageConditions;
  final String? weightPerUnit;
  final dynamic volumePerUnit;
  final String? averageCost;
  final dynamic lastPurchasePrice;
  final int? supplierId;
  final dynamic barcode;
  final dynamic createdAt;
  final dynamic updatedAt;
  final dynamic deletedAt;

  SupplierItemModel({
    this.id,
    this.name,
    this.code,
    this.description,
    this.categoryId,
    this.baseUnitId,
    this.minimumStockLevel,
    this.maximumStockLevel,
    this.storageConditions,
    this.weightPerUnit,
    this.volumePerUnit,
    this.averageCost,
    this.lastPurchasePrice,
    this.supplierId,
    this.barcode,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });
  ItemSupplierEntity toEntity() {
    return ItemSupplierEntity(
id: id,
      name: name!,
      description: description,
      averageCost: averageCost,
      barcode: barcode,
      baseUnitId: baseUnitId,
      categoryId: categoryId,
      code: code,
      lastPurchasePrice: lastPurchasePrice,
      maximumStockLevel: maximumStockLevel,
      minimumStockLevel: minimumStockLevel,
      storageConditions: storageConditions,
      supplierId: supplierId,
      volumePerUnit: volumePerUnit,
      weightPerUnit: weightPerUnit,
    );
  }

  factory SupplierItemModel.fromJson(Map<String, dynamic> json) =>
      SupplierItemModel(
        id: json["id"],
        name: json["name"],
        code: json["code"],
        description: json["description"],
        categoryId: json["category_id"],
        baseUnitId: json["base_unit_id"],
        minimumStockLevel: json["minimum_stock_level"],
        maximumStockLevel: json["maximum_stock_level"],
        storageConditions: json["storage_conditions"],
        weightPerUnit: json["weight_per_unit"],
        volumePerUnit: json["volume_per_unit"],
        averageCost: json["average_cost"],
        lastPurchasePrice: json["last_purchase_price"],
        supplierId: json["supplier_id"],
        barcode: json["barcode"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        deletedAt: json["deleted_at"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "code": code,
    "description": description,
    "category_id": categoryId,
    "base_unit_id": baseUnitId,
    "minimum_stock_level": minimumStockLevel,
    "maximum_stock_level": maximumStockLevel,
    "storage_conditions": storageConditions,
    "weight_per_unit": weightPerUnit,
    "volume_per_unit": volumePerUnit,
    "average_cost": averageCost,
    "last_purchase_price": lastPurchasePrice,
    "supplier_id": supplierId,
    "barcode": barcode,
    "created_at": createdAt,
    "updated_at": updatedAt,
    "deleted_at": deletedAt,
  };
}
