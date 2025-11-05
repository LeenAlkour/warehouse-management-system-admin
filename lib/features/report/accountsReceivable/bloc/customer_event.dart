
import '../../../../imports.dart';

abstract class CustomerEvent extends Equatable {
  const CustomerEvent();

  @override
  List<Object> get props => [];
}

class FetchCustomersEvent extends CustomerEvent {}

class FilterCustomersEvent extends CustomerEvent {
  final CustomerFilterType filterType;

  const FilterCustomersEvent(this.filterType);

  @override
  List<Object> get props => [filterType];
}

enum CustomerFilterType {
  all,
  hasBalance,
  noBalance,
}