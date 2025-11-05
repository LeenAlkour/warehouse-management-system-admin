
import '../model/unit_item_model.dart';

abstract class AddItemUnitState {}

class AddUnitInitial extends AddItemUnitState {}

class AddUnitLoading extends AddItemUnitState {}

class AddUnitSuccess extends AddItemUnitState {
  final String Message;

  AddUnitSuccess(this.Message);
}

class AddUnitError extends AddItemUnitState {
  final String errorMessage;

  AddUnitError(this.errorMessage);
}

class AddUnitReset extends AddItemUnitState {}