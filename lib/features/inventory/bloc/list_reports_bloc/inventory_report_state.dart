

import 'package:equatable/equatable.dart';

import '../../model/inventory_report_model.dart';

abstract class InventoryReportState extends Equatable {
  const InventoryReportState();

  @override
  List<Object> get props => [];
}

class InitialInventoryReportState extends InventoryReportState {}

class LoadingInventoryReportState extends InventoryReportState {}

class LoadedInventoryReportState extends InventoryReportState {
  final List<InventoryModel> reports;

  const LoadedInventoryReportState({required this.reports});

  @override
  List<Object> get props => [reports];
}
class RequestSuccess extends InventoryReportState {}
class RequestFailed extends InventoryReportState {}

class ErrorInventoryReportState extends InventoryReportState {
  final String message;

  const ErrorInventoryReportState({required this.message});

  @override
  List<Object> get props => [message];
}