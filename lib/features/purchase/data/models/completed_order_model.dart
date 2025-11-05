import 'package:equatable/equatable.dart';
import '../../../suppliers/data/models/supplier_model.dart';
import '../../domain/entities/completed_order_entity.dart';

class CompletedOrderModel extends Equatable {
  final int? orderId;
  final String? poNumber;
  final String? receiptNumber;
  final String? orderDate;
  final String? receiptDate;
  final String? status;
  final SupplierModel? supplier;
  final int? totalItems;
  final double? totalAmount;

  const CompletedOrderModel({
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

  factory CompletedOrderModel.fromJson(Map<String, dynamic> json) {
    return CompletedOrderModel(
      orderId: json['order_id'],
      poNumber: json['po_number'],
      receiptNumber: json['receipt_number'],
      orderDate: json['order_date'],
      receiptDate: json['receipt_date'],
      status: json['status'],
      supplier: json['supplier'] != null ? SupplierModel.fromJson(json['supplier']) : null,
      totalItems: json['total_items'],
      totalAmount: json['total_amount'] != null
          ? (json['total_amount'] is num ? json['total_amount'].toDouble() : double.tryParse(json['total_amount'].toString()))
          : null,
    );
  }

  CompletedOrderEntity toEntity() {
    return CompletedOrderEntity(
      orderId: orderId,
      poNumber: poNumber,
      receiptNumber: receiptNumber,
      orderDate: orderDate,
      receiptDate: receiptDate,
      status: status,
      supplier: supplier?.toEntity(),
      totalItems: totalItems,
      totalAmount: totalAmount,
    );
  }

  @override
  List<Object?> get props => [
    orderId,
    poNumber,
    receiptNumber,
    orderDate,
    receiptDate,
    status,
    supplier,
    totalItems,
    totalAmount,
  ];
}