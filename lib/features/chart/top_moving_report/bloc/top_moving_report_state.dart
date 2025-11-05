// bloc/top_moving_report_state.dart

import '../top_moving_report_model.dart';

abstract class WarehouseState {}

class WarehouseInitial extends WarehouseState {}

class WarehouseLoading extends WarehouseState {}

class WarehouseLoaded extends WarehouseState {
  final WarehouseResponse warehouseResponse;

  WarehouseLoaded(this.warehouseResponse);
}

class WarehouseError extends WarehouseState {
  final String message;

  WarehouseError(this.message);
}