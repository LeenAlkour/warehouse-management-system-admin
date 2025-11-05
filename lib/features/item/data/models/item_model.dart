import 'dart:io';
import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import '../../domain/entities/item_entity.dart';

class ItemModel extends ItemEntities  {
  final DateTime? updatedAt;
  final DateTime? createdAt;
  dynamic _image;

  ItemModel({
    int? id,
    String? name,
    dynamic image,
    String? categoryId,
    String? description,
    String? totalAvailableQuantity,
    String? code,
    String? baseUnitId,
    String? minimumStockLevel,
    String? maximumStockLevel,
    StorageConditions? storageConditions,
    String? barcode,
    String? sellingPrice,
    String? baseUnitName,
    String? supplierName,
    String? supplierId,
    this.updatedAt,
    this.createdAt,
  }) : _image = image,
        super(
        id: id,
        name: name,
        code: code,
        description: description,
        categoryId: categoryId,
        baseUnitId: baseUnitId,
        supplierId: supplierId,
        minimumStockLevel: minimumStockLevel,
        maximumStockLevel: maximumStockLevel,
        storageConditions: storageConditions,
        totalAvailableQuantity: totalAvailableQuantity,
        barcode: barcode,
        sellingPrice: sellingPrice,
        image: image is String ? image : null,
        baseUnitName: baseUnitName,
        supplierName: supplierName,
      );

  String? get imagePath {
    if (_image == null) return null;
    if (_image is String) return _image;
    if (_image is File) return (_image as File).path;
    if (_image is XFile) return (_image as XFile).path;
    return null;
  }

  dynamic get image => _image;

  set image(dynamic img) {
    _image = img;
  }

  Future<http.MultipartFile?> get imageMultipart async {
    if (_image == null) return null;

    if (_image is String) return null;

    if (_image is File) {
      final file = _image as File;
      return http.MultipartFile.fromBytes(
        'image',
        await file.readAsBytes(),
        filename: file.path.split('/').last,
      );
    }

    if (_image is XFile) {
      final xFile = _image as XFile;
      return http.MultipartFile.fromBytes(
        'image',
        await xFile.readAsBytes(),
        filename: xFile.name,
      );
    }

    if (_image is http.MultipartFile) {
      return _image;
    }

    return null;
  }

  factory ItemModel.fromJson(Map<String, dynamic> json) => ItemModel(
    id: json["id"] as int?,
    name: json["name"]?.toString(),
    image: json["image"]?.toString(),
    baseUnitName: json["base_unit_name"]?.toString(),
    supplierName: json["supplier_name"]?.toString(),
    categoryId: json["category_id"]?.toString(),
    supplierId: json["supplier_id"]?.toString(),
    description: json["description"]?.toString(),
    totalAvailableQuantity: json["Total_Available_Quantity"]?.toString(),
    code: json["code"]?.toString(),
    baseUnitId: json["base_unit_id"]?.toString(),
    minimumStockLevel: json["minimum_stock_level"]?.toString(),
    maximumStockLevel: json["maximum_stock_level"]?.toString(),
    storageConditions: json["storage_conditions"] != null
        ? StorageConditions(
      temperature: json["storage_conditions"]["temperature"] != null
          ? Temperature(
        min: json["storage_conditions"]["temperature"]["min"]
            ?.toString(),
        max: json["storage_conditions"]["temperature"]["max"]
            ?.toString(),
      )
          : null,
      environment: json["storage_conditions"]["environment"] != null
          ? Environment(
        requiresVentilation:
        json["storage_conditions"]["environment"]["requires_ventilation"]
            ?.toString(),
        requiresShade:
        json["storage_conditions"]["environment"]["requires_shade"]
            ?.toString(),
        requiresDarkness:
        json["storage_conditions"]["environment"]["requires_darkness"]
            ?.toString(),
      )
          : null,
    )
        : null,
    barcode: json["barcode"]?.toString(),
    sellingPrice: json["selling_price"]?.toString(),
    updatedAt: json["updated_at"] != null
        ? DateTime.tryParse(json["updated_at"])
        : null,
    createdAt: json["created_at"] != null
        ? DateTime.tryParse(json["created_at"])
        : null,
  );

  Future<Map<String, dynamic>> toJson({bool forApi = false}) async {
    final jsonMap = {
      "id": id,
      "name": name,
      "base_unit_name": baseUnitName,
      "supplier_name": supplierName,
      "category_id": categoryId,
      "supplier_id": supplierId,
      "description": description,
      "Total_Available_Quantity": totalAvailableQuantity,
      "code": code,
      "base_unit_id": baseUnitId,
      "minimum_stock_level": minimumStockLevel,
      "maximum_stock_level": maximumStockLevel,
      "storage_conditions": storageConditions != null
          ? {
        "temperature": storageConditions!.temperature != null
            ? {
          "min": storageConditions!.temperature!.min,
          "max": storageConditions!.temperature!.max,
        }
            : null,
        "environment": storageConditions!.environment != null
            ? {
          "requires_ventilation":
          storageConditions!.environment!.requiresVentilation,
          "requires_shade":
          storageConditions!.environment!.requiresShade,
          "requires_darkness":
          storageConditions!.environment!.requiresDarkness,
        }
            : null,
      }
          : null,
      "barcode": barcode,
      "selling_price": sellingPrice,
      "updated_at": updatedAt?.toIso8601String(),
      "created_at": createdAt?.toIso8601String(),
    };

    if (!forApi) {
      jsonMap["image"] = imagePath;
    }

    return jsonMap;
  }

  // تحويل من Entity إلى Model
  factory ItemModel.fromEntity(ItemEntities entity) {
    return ItemModel(
      id: entity.id,
      name: entity.name,
      image: entity.image,
      baseUnitName: entity.baseUnitName,
      supplierName: entity.supplierName,
      categoryId: entity.categoryId,
      supplierId: entity.supplierId,
      description: entity.description,
      totalAvailableQuantity: entity.totalAvailableQuantity,
      code: entity.code,
      baseUnitId: entity.baseUnitId,
      minimumStockLevel: entity.minimumStockLevel,
      maximumStockLevel: entity.maximumStockLevel,
      storageConditions: entity.storageConditions,
      barcode: entity.barcode,
      sellingPrice: entity.sellingPrice,
    );
  }

  // تحويل من Model إلى Entity
  ItemEntities toEntity() {
    return ItemEntities(
      id: id,
      name: name,
      image: image is String ? image : null,
      baseUnitName: baseUnitName,
      supplierName: supplierName,
      categoryId: categoryId,
      supplierId: supplierId,
      description: description,
      totalAvailableQuantity: totalAvailableQuantity,
      code: code,
      baseUnitId: baseUnitId,
      minimumStockLevel: minimumStockLevel,
      maximumStockLevel: maximumStockLevel,
      storageConditions: storageConditions,
      barcode: barcode,
      sellingPrice: sellingPrice,
    );
  }

  // copyWith method لتحديث الخصائص
  ItemModel copyWith({
    int? id,
    String? name,
    dynamic image,
    String? categoryId,
    String? description,
    String? totalAvailableQuantity,
    String? code,
    String? baseUnitId,
    String? minimumStockLevel,
    String? maximumStockLevel,
    StorageConditions? storageConditions,
    String? barcode,
    String? sellingPrice,
    String? baseUnitName,
    String? supplierName,
    String? supplierId,
    DateTime? updatedAt,
    DateTime? createdAt,
  }) {
    return ItemModel(
      id: id ?? this.id,
      name: name ?? this.name,
      image: image ?? _image,
      categoryId: categoryId ?? this.categoryId,
      description: description ?? this.description,
      totalAvailableQuantity: totalAvailableQuantity ?? this.totalAvailableQuantity,
      code: code ?? this.code,
      baseUnitId: baseUnitId ?? this.baseUnitId,
      minimumStockLevel: minimumStockLevel ?? this.minimumStockLevel,
      maximumStockLevel: maximumStockLevel ?? this.maximumStockLevel,
      storageConditions: storageConditions ?? this.storageConditions,
      barcode: barcode ?? this.barcode,
      sellingPrice: sellingPrice ?? this.sellingPrice,
      baseUnitName: baseUnitName ?? this.baseUnitName,
      supplierName: supplierName ?? this.supplierName,
      supplierId: supplierId ?? this.supplierId,
      updatedAt: updatedAt ?? this.updatedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    _image,
    categoryId,
    description,
    totalAvailableQuantity,
    code,
    baseUnitId,
    minimumStockLevel,
    maximumStockLevel,
    storageConditions,
    barcode,
    sellingPrice,
    baseUnitName,
    supplierName,
    supplierId,
    updatedAt,
    createdAt,
  ];

  @override
  bool get stringify => true;
}