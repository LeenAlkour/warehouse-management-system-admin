import 'package:equatable/equatable.dart';

class SupplierEntity extends Equatable {
  final int? id;
  final String? name;
  final String? phone;
  final String? email;
  final String? address;
  final String? type;

  const SupplierEntity({
     this.id,
     this.name,
     this.phone,
     this.email,
     this.address,
     this.type,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    phone,
    email,
    address,
    type,
  ];
}