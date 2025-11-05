import 'package:equatable/equatable.dart';

import '../../../domain/entities/supplier.dart';

abstract class SupplierState extends Equatable {
  @override
  List<Object> get props => [];
}

class Empty extends SupplierState {}

class Loading extends SupplierState {}

class Loaded extends SupplierState {
  final List<SupplierEntity> supplier;

  Loaded({required this.supplier});
}
class Delete extends SupplierState {
  final int Id;

  Delete(this.Id);
}
class Error extends SupplierState {
  final String message;

  Error({required this.message});
}