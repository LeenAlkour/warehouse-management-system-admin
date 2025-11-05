import 'dart:convert';


class ValidityModel {
  final int purchaseReceiptItemId;
  final int itemId;
  final String itemName;
  final String itemCode;
  final String? expiryDate;
  final int quantityInBatch;
  final String supplierName;
  final List<StorageLocation> storageLocations;

  ValidityModel({
    required this.purchaseReceiptItemId,
    required this.itemId,
    required this.itemName,
    required this.itemCode,
    this.expiryDate,
    required this.quantityInBatch,
    required this.supplierName,
    required this.storageLocations,
  });

  factory ValidityModel.fromRawJson(String str) => ValidityModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ValidityModel.fromJson(Map<String, dynamic> json) => ValidityModel(
    purchaseReceiptItemId: json["purchase_receipt_item_id"] as int? ?? 0,
    itemId: json["item_id"] as int? ?? 0,
    itemName: json["item_name"] as String? ?? '',
    itemCode: json["item_code"] as String? ?? '',
    expiryDate: json["expiry_date"]as String? ?? '',
    quantityInBatch: json["quantity_in_batch"] as int? ?? 0,
    supplierName: json["supplier_name"] as String? ?? '',
    storageLocations: json["storage_locations"] == null
        ? []
        : List<StorageLocation>.from(
        json["storage_locations"]!.map((x) => StorageLocation.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "purchase_receipt_item_id": purchaseReceiptItemId,
    "item_id": itemId,
    "item_name": itemName,
    "item_code": itemCode,
    "expiry_date": expiryDate,
    "quantity_in_batch": quantityInBatch,
    "supplier_name": supplierName,
    "storage_locations": List<dynamic>.from(
        storageLocations.map((x) => x.toJson())),
  };
}

class StorageLocation {
  final int shelfId;
  final String shelfCode;
  final int storedQuantity;

  StorageLocation({
    required this.shelfId,
    required this.shelfCode,
    required this.storedQuantity,
  });

  factory StorageLocation.fromRawJson(String str) =>
      StorageLocation.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StorageLocation.fromJson(Map<String, dynamic> json) => StorageLocation(
    shelfId: json["shelf_id"] as int? ?? 0,
    shelfCode: json["shelf_code"] as String? ?? '',
    storedQuantity: json["stored_quantity"] as int? ?? 0,
  );

  Map<String, dynamic> toJson() => {
    "shelf_id": shelfId,
    "shelf_code": shelfCode,
    "stored_quantity": storedQuantity,
  };
}