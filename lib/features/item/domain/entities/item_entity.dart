import 'package:equatable/equatable.dart';

class ItemEntities extends Equatable {
  final String? name;
  final int? id;
  final dynamic image;
  final String? code;
  final String? baseUnitName;
  final String? supplierName;
  final String? description;
  final String? categoryId;
  final String? baseUnitId;
  final String? supplierId;
  final String? minimumStockLevel;
  final String? maximumStockLevel;
  final StorageConditions? storageConditions;
  final String? totalAvailableQuantity;
  final String? barcode;
  final String? sellingPrice;

  ItemEntities({
    this.id,
    this.name,
    this.image,
    this.code,
    this.supplierName,
    this.baseUnitName,
    this.description,
    this.categoryId,
    this.baseUnitId,
    this.supplierId,
    this.minimumStockLevel,
    this.maximumStockLevel,
    this.storageConditions,
    this.totalAvailableQuantity,
    this.barcode,
    this.sellingPrice,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    image,
    code,
    supplierName,
    baseUnitName,
    description,
    categoryId,
    baseUnitId,
    supplierId,
    minimumStockLevel,
    maximumStockLevel,
    storageConditions,
    totalAvailableQuantity,
    barcode,
    sellingPrice,
  ];
}

class StorageConditions {
  final Temperature? temperature;
  final Environment? environment;

  StorageConditions({
    this.temperature,
    this.environment,
  });
}

class Environment {
  final String? requiresVentilation;
  final String? requiresShade;
  final String? requiresDarkness;

  Environment({
    this.requiresVentilation,
    this.requiresShade,
    this.requiresDarkness,
  });
}

class Temperature {
  final String? min;
  final String? max;

  Temperature({
    this.min,
    this.max,
  });
}