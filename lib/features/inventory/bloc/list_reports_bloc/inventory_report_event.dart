

import 'package:equatable/equatable.dart';

import '../../model/inventory_report_model.dart';

abstract class InventoryReportEvent extends Equatable {
  const InventoryReportEvent();

  @override
  List<Object> get props => [];
}

class LoadInventoryReportEvent extends InventoryReportEvent {
  final String? status;
  const LoadInventoryReportEvent({this.status});
  @override
  List<Object> get props => [?status];
}
class RequestInventoryReportEvent extends InventoryReportEvent {
  final InventoryModel request;

  const RequestInventoryReportEvent(this.request);

  @override
  List<Object> get props => [request];
}