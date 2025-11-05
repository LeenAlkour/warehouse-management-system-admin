abstract class CustomerOrdersEvent {}

class LoadCustomerOrders extends CustomerOrdersEvent {
  int id;
  LoadCustomerOrders({required this.id});
}