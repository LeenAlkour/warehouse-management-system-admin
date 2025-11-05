

import '../../../../../imports.dart';
import '../../customer_model.dart';

abstract class ReportEvent extends Equatable {
  const ReportEvent();

  @override
  List<Object> get props => [];
}

class FetchReportCustomers extends ReportEvent {}

class SelectReportCustomer extends ReportEvent {
  final ReportCustomer reportCustomer;

  const SelectReportCustomer(this.reportCustomer);

  @override
  List<Object> get props => [reportCustomer];
}

class FilterReportCustomers extends ReportEvent {
  final bool filterActiveOnly;
  final int? minPoints;

  const FilterReportCustomers({
    this.filterActiveOnly = false,
    this.minPoints,
  });

  @override
  List<Object> get props => [filterActiveOnly, minPoints ?? 0];
}