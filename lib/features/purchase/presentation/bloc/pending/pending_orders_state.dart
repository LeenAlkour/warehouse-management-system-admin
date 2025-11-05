part of 'pending_orders_bloc.dart';

abstract class PendingOrdersState extends Equatable {
  const PendingOrdersState();

  @override
  List<Object> get props => [];
}

class PendingOrdersInitial extends PendingOrdersState {}

class PendingOrdersLoading extends PendingOrdersState {}

class PendingOrdersLoaded extends PendingOrdersState {
  final List<PendingOrderEntity> orders;

  const PendingOrdersLoaded(this.orders);

  @override
  List<Object> get props => [orders];
}

class PendingOrdersError extends PendingOrdersState {
  final String message;

  const PendingOrdersError(this.message);

  @override
  List<Object> get props => [message];
}