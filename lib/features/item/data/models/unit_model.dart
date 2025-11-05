import 'package:admin/features/item/domain/entities/unit_entities.dart';

class UnitModel extends UnitEntities{
  const UnitModel({ super.id, required super.name, required super.type});
  factory UnitModel.fromJson(Map<String, dynamic> json) => UnitModel(
    id: json["id"],
    name: json["name"],
    type: json["type"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "type": type,
  };
  UnitEntities toEntity() {
    return UnitEntities(
      id: id,
      name: name,
      type: type,
    );
  }

}


