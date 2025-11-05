
import 'package:admin/features/unit/model/unit_item_model.dart';

abstract class UnitsEvent {}

class LoadUnitsEvent extends UnitsEvent {
  final int itemId;

  LoadUnitsEvent(this.itemId);
}

class AddUnitEvent extends UnitsEvent {
  final ItemUnit itemUnit;

  AddUnitEvent(this.itemUnit);
}

class DeleteUnitEvent extends UnitsEvent {
  final int itemId;
  final int unitId;

  DeleteUnitEvent(this.itemId, this.unitId);
}

class RefreshUnitsEvent extends UnitsEvent {
  final int itemId;

  RefreshUnitsEvent(this.itemId);
}