part of 'completed_orders_bloc.dart';

abstract class CompletedOrdersEvent extends Equatable {
  const CompletedOrdersEvent();

  @override
  List<Object> get props => [];
}

class LoadCompletedOrders extends CompletedOrdersEvent {}