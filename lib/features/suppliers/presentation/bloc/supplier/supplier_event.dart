import 'package:equatable/equatable.dart';

 class SupplierEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class LoadSuppliersEvent extends SupplierEvent {}

class AddSupplierEvent extends SupplierEvent {
  final String name;
  final String phone;
  final String email;
  final String address;
  final String type;

  AddSupplierEvent({
    required this.name,
    required this.phone,
    required this.email,
    required this.address,
    required this.type,
  });


  @override
  List<Object> get props => [name, phone, email, address, type];
}
class DeleteSupplierEvent extends SupplierEvent {
  final int Id;

  DeleteSupplierEvent(this.Id);
}