
import 'package:admin/features/unit/model/unit_item_model.dart';

abstract class UnitsState {}

class UnitsInitial extends UnitsState {}

class UnitsLoading extends UnitsState {}

class UnitsLoaded extends UnitsState {
  final List<ItemUnit> itemUnits;

  UnitsLoaded(this.itemUnits);
}

class UnitsError extends UnitsState {
  final String message;

  UnitsError(this.message);
}

class UnitAdded extends UnitsState {
  final ItemUnit itemUnit;

  UnitAdded(this.itemUnit);
}

class UnitDeleted extends UnitsState {
  final int unitId;

  UnitDeleted(this.unitId);
}