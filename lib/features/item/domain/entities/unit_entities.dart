import 'package:equatable/equatable.dart';

class UnitEntities extends Equatable {
  final int? id;
  final String? name;
  final String? type;

  const UnitEntities({this.id,  this.name,  this.type});
  @override
  List<Object?> get props => [id, name, type];
}
