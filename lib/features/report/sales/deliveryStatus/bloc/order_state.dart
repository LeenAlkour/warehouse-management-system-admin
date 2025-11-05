import '../order_model.dart';

abstract class OrderState {}

class OrderInitial extends OrderState {}

class OrderLoading extends OrderState {}

class OrderLoaded extends OrderState {
  final OrderResponse orderResponse;
  final OrderFilterType currentFilter;

  OrderLoaded(this.orderResponse, {this.currentFilter = OrderFilterType.all});
}

class OrderError extends OrderState {
  final String message;

  OrderError(this.message);
}