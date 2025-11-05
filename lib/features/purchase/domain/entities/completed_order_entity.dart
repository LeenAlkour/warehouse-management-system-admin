import 'package:equatable/equatable.dart';

import '../../../suppliers/domain/entities/supplier.dart';

class CompletedOrderEntity extends Equatable {
  final int? orderId;
  final String? poNumber;
  final String? receiptNumber;
  final String? orderDate;
  final String? receiptDate;
  final String? status;
  final SupplierEntity? supplier;
  final int? totalItems;
  final double? totalAmount;

  const CompletedOrderEntity({
     this.orderId,
     this.poNumber,
     this.receiptNumber,
     this.orderDate,
     this.receiptDate,
     this.status,
     this.supplier,
     this.totalItems,
     this.totalAmount,
  });

  @override
  List<Object?> get props => [orderId];
}