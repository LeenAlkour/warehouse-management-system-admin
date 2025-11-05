import 'package:equatable/equatable.dart';

import '../../../item/domain/entities/item_entity.dart';
import '../../../item/domain/entities/unit_entities.dart';
import '../../../suppliers/domain/entities/supplier.dart';

class PendingOrderEntity extends Equatable {
  final int? id;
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
  final SupplierEntity? supplier;
  final List<PurchaseItemEntity>? purchaseItems;

  const PendingOrderEntity({
     this.id,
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

  @override
  List<Object?> get props => [id];
}



class PurchaseItemEntity extends Equatable {
  final int? id;
  final int? purchaseOrderId;
  final int? itemId;
  final int? unitId;
  final double? quantity;
  final double? price;
  final ItemEntities? item;
  final UnitEntities? unit;

  const PurchaseItemEntity({
     this.id,
     this.purchaseOrderId,
     this.itemId,
     this.unitId,
     this.quantity,
     this.price,
     this.item,
     this.unit,
  });

  @override
  List<Object?> get props => [id];
}



