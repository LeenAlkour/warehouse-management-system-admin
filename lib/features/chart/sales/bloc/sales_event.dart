
import '../../../../imports.dart';

abstract class SalesEvent extends Equatable {
  const SalesEvent();

  @override
  List<Object> get props => [];
}

class LoadSalesData extends SalesEvent {
  final DateTime? startDate;
  final DateTime? endDate;

  const LoadSalesData({this.startDate, this.endDate});

  @override
  List<Object> get props => [startDate ?? '', endDate ?? ''];
}