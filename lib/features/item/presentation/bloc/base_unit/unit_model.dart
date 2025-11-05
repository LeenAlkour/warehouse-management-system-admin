class UnitModel {
  final int id;
  final String name;
  final String type;

  UnitModel({required this.id, required this.name, required this.type});

  factory UnitModel.fromJson(Map<String, dynamic> json) {
    return UnitModel(
      id: json['id'],
      name: json['name'],
      type: json['type'],
    );
  }
}
