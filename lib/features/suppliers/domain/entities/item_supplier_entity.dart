import 'package:equatable/equatable.dart';

class ItemSupplierEntity extends Equatable {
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

  const ItemSupplierEntity({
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
  });

  @override
  // TODO: implement props
  List<Object?> get props => [
    name,
    code,
    description,
    categoryId,
    baseUnitId,
    minimumStockLevel,
    maximumStockLevel,
    storageConditions,
    weightPerUnit,
    volumePerUnit,
    averageCost,
    lastPurchasePrice,
    supplierId,
    barcode,
  ];
}
