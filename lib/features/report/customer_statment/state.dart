import 'model.dart';

abstract class CustomerOrdersState {}

class CustomerOrdersInitial extends CustomerOrdersState {}

class CustomerOrdersLoading extends CustomerOrdersState {}

class CustomerOrdersLoaded extends CustomerOrdersState {
  final List<CustomerOrder> orders;

  CustomerOrdersLoaded(this.orders);
}

class CustomerOrdersError extends CustomerOrdersState {
  final String message;

  CustomerOrdersError(this.message);
}