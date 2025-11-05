import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:animated_tree_view/animated_tree_view.dart';

import 'category_state.dart';
import '../../../item/data/models/item_model.dart';
import '../../data/models/group_model.dart';
import '../../domain/entities/category_entity.dart';
import '../../domain/usecases/add_sub_category_or_category.dart';
import '../../domain/usecases/fetch_category.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/strings/failures.dart';

import 'category_event.dart';

class CategoryTreeBloc extends Bloc<CategoryEvent, CategoryState> {
  final AddSubCategoryOrCategory addSubCategoryOrCategory;
  final FetchCategory fetchCategory;

  CategoryTreeBloc({
    required this.addSubCategoryOrCategory,
    required this.fetchCategory,
  }) : super(CategoryTreeInitial()) {
    on<LoadCategoryTree>(_onLoadCategoryTree);
    on<AddCategoryTree>(_onAddCategoryTree);
  }
  Future<void> _onAddCategoryTree(
      AddCategoryTree event,
      Emitter<CategoryState> emit,
      ) async {
    final result = await addSubCategoryOrCategory(event.parentId,event.group);
    result.fold(
            (failure) => emit(AddCategoryTreeNotSuc( message: _mapFailureToMessage(failure))),
            (child)=>emit(AddCategoryTreeNotSuc( message: "تم اضافة مادة بنجاح")));}


Future<void> _onLoadCategoryTree(
    LoadCategoryTree event,
    Emitter<CategoryState> emit,
    ) async {
  emit(CategoryTreeLoading());
  try {
    final result = await fetchCategory();

    result.fold(
          (failure) =>
          emit(CategoryTreeError(message: _mapFailureToMessage(failure))),
          (categories) {
        final res = _buildTreeFromData(categories);
        emit(CategoryTreeLoaded(treeRoot: res));
      },
    );
  } catch (e) {
    throw e;
    emit(CategoryTreeError(message: 'فشل في تحميل البيانات: $e'));
  }
}


String _mapFailureToMessage(Failure failure) {
  switch (failure.runtimeType) {
    case ServerFailure _:
      return SERVER_FAILURE_MESSAGE;
    case NetworkFailure _:
      return OFFLINE_FAILURE_MESSAGE;
    default:
      return "حدث خطأ غير متوقع. حاول لاحقًا.";
  }
}

TreeNode<dynamic> _buildTreeFromData(List<CategoryEntity> data) {
  TreeNode<dynamic> rootNode = TreeNode<dynamic>.root();
  TreeNode<dynamic> addCatNode = TreeNode<dynamic>(
    key: 'addCatNode',
    data: {'type': 'addCatNode','id': -1 },
  );
  for (var categoryData in data) {
    TreeNode<dynamic> categoryNode = TreeNode<dynamic>(
      key: 'category${categoryData.id}',
      data: {'type': 'category', 'data': categoryData},
    );

    TreeNode<dynamic> addCatNode = TreeNode<dynamic>(
      key: 'addCatNode${categoryData.id}',
      data: {'type': 'addCatNode','id': categoryData.id },
    );

    print(categoryData.products);
    categoryData.children.isNotEmpty
        ? _addChildrenToNode(categoryNode, categoryData.children)
        : _addChildrenToNodePr(categoryNode, categoryData.products);
    categoryNode.add(addCatNode);
    rootNode.add(categoryNode);
  }
  rootNode.add(addCatNode);
  return rootNode;
}

void _addChildrenToNode(TreeNode<dynamic> parentNode, List<dynamic>? children) {
  if (children == null) return;

  for (var child in children) {
    if (child.code=='') {
      TreeNode<dynamic> childNode = TreeNode<dynamic>(
        key: 'category_${child.id}',
        data: {'type': 'category', 'data': child},
      );
      TreeNode<dynamic> addProductNode = TreeNode<dynamic>(
        key: 'addProductNode${child.id}',
        data: {'type': 'addProductNode','id': child.id},
      );
      TreeNode<dynamic> addCatNode = TreeNode<dynamic>(
        key: 'addCatNode${child.id}',
        data: {'type': 'addCatNode','id': child.id },
      );
      parentNode.add(childNode);

      if(child.children.isNotEmpty) {
        _addChildrenToNode(childNode, child.children);
        childNode.add(addCatNode);
      }


      else if(child.products.isNotEmpty)
      {_addChildrenToNode(childNode, child.products);
      childNode.add(addProductNode);
      }else  {_addChildrenToNode(childNode, child.products);
      childNode.add(addProductNode);
      _addChildrenToNode(childNode, child.children);
      childNode.add(addCatNode);
      }
    } else {
      TreeNode<dynamic> productNode = TreeNode<dynamic>(
        key: 'product_${child.id}',
        data: {'type': 'product', 'data': child},
      );
      parentNode.add(productNode);
    }
    // هذا منتج
  }
}

void _addChildrenToNodePr(
    TreeNode<dynamic> parentNode,
    List<dynamic>? children,
    ) {
  if (children == null) return;

  for (var child in children) {
    // هذه مجموعة
    TreeNode<dynamic> productNode = TreeNode<dynamic>(
      key: 'product_${child.id}',
      data: {'type': 'product', 'data': child},
    );
    parentNode.add(productNode);
  }
}}
