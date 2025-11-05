import 'package:equatable/equatable.dart';

import '../../../item/data/models/item_model.dart';
import '../../domain/entities/category_entity.dart';

class GroupModel extends CategoryEntity with EquatableMixin {
  GroupModel({
    required int id,
    required String name,
    String? code,
    int? parentId,
    required List<GroupModel> children,
    required List<ItemModel> products,
  }) : super(
    id: id,
    name: name,
    code: code,
    parentId: parentId,
    children: children,
    products: products,
  );

  factory GroupModel.fromJson(Map<String, dynamic> json) {
    List<GroupModel> childCategories = [];
    List<ItemModel> childProducts = [];

    if (json['child'] != null && json['child'] is List) {
      for (var child in json['child']) {
        if (child.containsKey('child') ||
            (child['child'] is List && (child['child'] as List).isEmpty)) {
          childCategories.add(GroupModel.fromJson(child));
        } else {
          childProducts.add(ItemModel.fromJson(child));
        }
      }
    }

    return GroupModel(
      id: json['id'] as int,
      name: json['name'] as String,
      code: '',
      parentId: json['parent_id'] as int?,
      children: childCategories,
      products: childProducts,
    );
  }





  @override
  List<Object?> get props => [id, name, code, parentId, children, products];

  @override
  bool get stringify => true;
}