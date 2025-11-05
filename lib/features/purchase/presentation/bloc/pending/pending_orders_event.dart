part of 'pending_orders_bloc.dart';

abstract class PendingOrdersEvent extends Equatable {
  const PendingOrdersEvent();

  @override
  List<Object> get props => [];
}

class LoadPendingOrders extends PendingOrdersEvent {}