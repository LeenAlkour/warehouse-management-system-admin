import '../../../data/models/order_data_model.dart';

abstract class PurchaseOrderEvent {}

class SubmitPurchaseOrderEvent extends PurchaseOrderEvent {
  final OrderData orderData;
  SubmitPurchaseOrderEvent(this.orderData);
}