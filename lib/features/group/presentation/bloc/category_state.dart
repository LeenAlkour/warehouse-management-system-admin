
import 'package:animated_tree_view/tree_view/tree_node.dart';
import 'package:equatable/equatable.dart';

abstract class CategoryState extends Equatable {
  const CategoryState();

  @override
  List<Object> get props => [];
}

class CategoryTreeInitial extends CategoryState {}

class CategoryTreeLoading extends CategoryState {}
class AddCategoryTreeSuc extends CategoryState {}
class AddCategoryTreeNotSuc extends CategoryState {
  final String message;
  const AddCategoryTreeNotSuc({required this.message});

  @override
  List<Object> get props => [message];
}

class CategoryTreeLoaded extends CategoryState {
  final TreeNode<dynamic> treeRoot;

  const CategoryTreeLoaded({required this.treeRoot});

  @override
  List<Object> get props => [treeRoot];
}

class CategoryTreeError extends CategoryState {
  final String message;

  const CategoryTreeError({required this.message});

  @override
  List<Object> get props => [message];
}