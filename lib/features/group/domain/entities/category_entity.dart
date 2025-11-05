import '../../../item/domain/entities/item_entity.dart';

class CategoryEntity {
  final int id;
  final String name;
  final String? code;
  final int? parentId;
  final List<CategoryEntity> children;
  final List<ItemEntities> products;

  const CategoryEntity({
    required this.id,
    required this.name,
    this.code,
    this.parentId,
    required this.children,
    required this.products,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is CategoryEntity &&
        other.id == id &&
        other.name == name &&
        other.code == code &&
        other.parentId == parentId;
  }

  @override
  int get hashCode {
    return id.hashCode ^
    name.hashCode ^
    code.hashCode ^
    parentId.hashCode;
  }

  @override
  String toString() {
    return 'GroupEntity(id: $id, name: $name, code: $code, parentId: $parentId)';
  }

  CategoryEntity copyWith({
    int? id,
    String? name,
    String? code,
    int? parentId,
    List<CategoryEntity>? children,
    List<ItemEntities>? products,
  }) {
    return CategoryEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      code: code ?? this.code,
      parentId: parentId ?? this.parentId,
      children: children ?? this.children,
      products: products ?? this.products,
    );
  }
}