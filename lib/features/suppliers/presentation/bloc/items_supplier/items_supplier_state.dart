
import 'package:equatable/equatable.dart';

import '../../../domain/entities/item_supplier_entity.dart';

abstract class ItemsSupplierState extends Equatable {
  @override
  List<Object> get props => [];
}

class ItemInitial extends ItemsSupplierState {}

class ItemLoading extends ItemsSupplierState {}

class ItemLoaded extends ItemsSupplierState {
  final List<ItemSupplierEntity> items;

  ItemLoaded({required this.items});

  @override
  List<Object> get props => [items];
}
class ItemDeleted extends ItemsSupplierState {
  final int Id;

  ItemDeleted(this.Id);
}
class ItemError extends ItemsSupplierState {
  final String message;

  ItemError({required this.message});

  @override
  List<Object> get props => [message];
}