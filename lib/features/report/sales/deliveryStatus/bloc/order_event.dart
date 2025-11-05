import '../order_model.dart';

abstract class OrderEvent {}

class FetchOrdersEvent extends OrderEvent {}

class FilterOrdersEvent extends OrderEvent {
  final OrderFilterType filterType;

  FilterOrdersEvent(this.filterType);
}