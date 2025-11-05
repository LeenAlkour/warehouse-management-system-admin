
import 'package:admin/features/group/domain/entities/category_entity.dart';
import 'package:equatable/equatable.dart';

abstract class CategoryEvent extends Equatable {
  const CategoryEvent();

  @override
  List<Object> get props => [];
}

class LoadCategoryTree extends CategoryEvent {}
class AddCategoryTree extends CategoryEvent {
  String group;
  int parentId;
  AddCategoryTree({required this.group,required this.parentId});
}

class ToggleCategoryExpansion extends CategoryEvent {
  final String nodeKey;

  const ToggleCategoryExpansion(this.nodeKey);

  @override
  List<Object> get props => [nodeKey];
}