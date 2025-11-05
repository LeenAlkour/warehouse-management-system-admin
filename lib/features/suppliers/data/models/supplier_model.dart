import 'package:equatable/equatable.dart';
import '../../domain/entities/supplier.dart';

class SupplierModel extends Equatable {
  final int? id;
  final String? name;
  final String? phone;
  final String? email;
  final String? address;
  final String? type;
  final String? typeLabel;
  final bool? isActive;
  final String? createdAt;
  final String? updatedAt;
  final String? deletedAt;

  const SupplierModel({
    this.id,
    this.name,
    this.phone,
    this.email,
    this.address,
    this.type,
    this.typeLabel,
    this.isActive,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  factory SupplierModel.fromJson(Map<String, dynamic> json) {
    return SupplierModel(
      id: json['id'],
      name: json['name'],
      phone: json['phone'],
      email: json['email'],
      address: json['address'],
      type: json['type'],
      typeLabel: json['type_label'],
      isActive: json['is_active'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      deletedAt: json['deleted_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'phone': phone,
      'email': email,
      'address': address,
      'type': type,
    };
  }

  SupplierEntity toEntity() {
    return SupplierEntity(
      id: id,
      name: name,
      type: type,
      address: address,
      email: email,
      phone: phone,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    phone,
    email,
    address,
    type,
    typeLabel,
    isActive,
    createdAt,
    updatedAt,
    deletedAt,
  ];
}
