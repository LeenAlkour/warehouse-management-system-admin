part of 'completed_orders_bloc.dart';

abstract class CompletedOrdersState extends Equatable {
  const CompletedOrdersState();

  @override
  List<Object> get props => [];
}

class CompletedOrdersInitial extends CompletedOrdersState {}

class CompletedOrdersLoading extends CompletedOrdersState {}

class CompletedOrdersLoaded extends CompletedOrdersState {
  final List<CompletedOrderEntity> orders;

  const CompletedOrdersLoaded(this.orders);

  @override
  List<Object> get props => [orders];
}

class CompletedOrdersError extends CompletedOrdersState {
  final String message;

  const CompletedOrdersError(this.message);

  @override
  List<Object> get props => [message];
}