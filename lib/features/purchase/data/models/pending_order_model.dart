import 'package:admin/features/item/data/models/item_model.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import '../../../suppliers/data/models/supplier_model.dart';
import '../../../item/data/models/unit_model.dart';
import '../../domain/entities/pending_order_entity.dart';

class PendingOrderModel extends Equatable {
  final int? id;
  final int? supplierId;
  final String? poNumber;
  final DateTime? orderDate;
  final DateTime? expectedDeliveryDate;
  final String? receiptStatus;
  final String? receiptDate;
  final String? receiptNumber;
  final String? orderNotes;
  final String? receiptNotes;
  final double? totalAmount;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final SupplierModel? supplier;
  final List<PurchaseItemModel>? purchaseItems;

  const PendingOrderModel({
    this.id,
    this.supplierId,
    this.poNumber,
    this.orderDate,
    this.expectedDeliveryDate,
    this.receiptStatus,
    this.receiptDate,
    this.receiptNumber,
    this.orderNotes,
    this.receiptNotes,
    this.totalAmount,
    this.createdAt,
    this.updatedAt,
    this.supplier,
    this.purchaseItems,
  });

  factory PendingOrderModel.fromJson(Map<String, dynamic> json) {
    return PendingOrderModel(
      id: json['id'],
      supplierId: json['supplier_id'],
      poNumber: json['po_number'],
      orderDate: json['order_date'] != null ? DateTime.parse(json['order_date']) : null,
      expectedDeliveryDate: json['expected_delivery_date'] != null
          ? DateTime.parse(json['expected_delivery_date'])
          : null,
      receiptStatus: json['receipt_status'],
      receiptDate: json['receipt_date'],
      receiptNumber: json['receipt_number'],
      orderNotes: json['order_notes'],
      receiptNotes: json['receipt_notes'],
      totalAmount: json['total_amount'] != null
          ? double.parse(json['total_amount'].toString())
          : null,
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at']) : null,
      updatedAt: json['updated_at'] != null ? DateTime.parse(json['updated_at']) : null,
      supplier: json['supplier'] != null ? SupplierModel.fromJson(json['supplier']) : null,
      purchaseItems: json['purchase_items'] != null
          ? List<PurchaseItemModel>.from(
          json['purchase_items'].map((x) => PurchaseItemModel.fromJson(x)))
          : null,
    );
  }

  PendingOrderEntity toEntity() {
    return PendingOrderEntity(
      id: id,
      poNumber: poNumber,
      orderDate: orderDate,
      expectedDeliveryDate: expectedDeliveryDate,
      receiptStatus: receiptStatus,
      receiptDate: receiptDate,
      receiptNumber: receiptNumber,
      orderNotes: orderNotes,
      receiptNotes: receiptNotes,
      totalAmount: totalAmount,
      createdAt: createdAt,
      updatedAt: updatedAt,
      supplier: supplier?.toEntity(),
      purchaseItems: purchaseItems?.map((item) => item.toEntity()).toList(),
    );
  }

  @override
  List<Object?> get props => [
    id,
    supplierId,
    poNumber,
    orderDate,
    expectedDeliveryDate,
    receiptStatus,
    receiptDate,
    receiptNumber,
    orderNotes,
    receiptNotes,
    totalAmount,
    createdAt,
    updatedAt,
    supplier,
    purchaseItems,
  ];
}

class PurchaseItemModel extends Equatable {
  final int? id;
  final int? purchaseOrderId;
  final int? itemId;
  final int? unitId;
  final double? quantity;
  final double? price;
  final ItemModel? item;
  final UnitModel? unit;

  const PurchaseItemModel({
    this.id,
    this.purchaseOrderId,
    this.itemId,
    this.unitId,
    this.quantity,
    this.price,
    this.item,
    this.unit,
  });

  factory PurchaseItemModel.fromJson(Map<String, dynamic> json) {
    return PurchaseItemModel(
      id: json['id'],
      purchaseOrderId: json['purchase_order_id'],
      itemId: json['item_id'],
      unitId: json['unit_id'],
      quantity: json['quantity'] != null
          ? double.parse(json['quantity'].toString())
          : null,
      price: json['price'] != null
          ? double.parse(json['price'].toString())
          : null,
      item: json['item'] != null ? ItemModel.fromJson(json['item']) : null,
      unit: json['unit'] != null ? UnitModel.fromJson(json['unit']) : null,
    );
  }

  PurchaseItemEntity toEntity() {
    return PurchaseItemEntity(
      id: id,
      itemId: itemId,
      purchaseOrderId: purchaseOrderId,
      quantity: quantity,
      price: price,
      unitId: unitId,
      item: item?.toEntity(),
      unit: unit?.toEntity(),
    );
  }

  @override
  List<Object?> get props => [
    id,
    purchaseOrderId,
    itemId,
    unitId,
    quantity,
    price,
    item,
    unit,
  ];
}