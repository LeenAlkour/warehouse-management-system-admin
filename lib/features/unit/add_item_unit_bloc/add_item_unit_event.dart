
import '../model/unit_item_model.dart';

abstract class AddItemUnitEvent {}

class SubmitAddUnitEvent extends AddItemUnitEvent {
  final ItemUnit addUnitRequest;

  SubmitAddUnitEvent(this.addUnitRequest);
}

class ResetAddUnitEvent extends AddItemUnitEvent {}