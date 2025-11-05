abstract class PurchaseOrderState {}

class CreatePurchaseOrderInitial extends PurchaseOrderState {}

class CreatePurchaseOrderLoading extends PurchaseOrderState {}

class CreatePurchaseOrderSuccess extends PurchaseOrderState {}

class CreatePurchaseOrderFailure extends PurchaseOrderState {
  final String error;
  CreatePurchaseOrderFailure(this.error);
}