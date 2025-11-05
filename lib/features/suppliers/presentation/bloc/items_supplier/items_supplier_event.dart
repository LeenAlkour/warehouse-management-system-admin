import 'package:equatable/equatable.dart';

 class ItemsSupplierEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class LoadItemsEvent extends ItemsSupplierEvent {
  final int supplierId;
  final int? categoryId;

  LoadItemsEvent({
    required this.supplierId,
    this.categoryId,
  });

  @override
  List<Object> get props => [supplierId, if (categoryId != null) categoryId!];
}
class DeleteSupplierItemsEvent extends ItemsSupplierEvent {
  final int Id;

  DeleteSupplierItemsEvent(this.Id);
}