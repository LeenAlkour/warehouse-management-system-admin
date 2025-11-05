abstract class UnitEvent {}

class FetchUnits extends UnitEvent {}
class AddUnit extends UnitEvent {
  final String name;
  final String type;

  AddUnit({required this.name, required this.type});
}

