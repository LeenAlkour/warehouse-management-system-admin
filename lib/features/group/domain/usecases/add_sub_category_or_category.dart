import 'package:admin/features/group/domain/entities/category_entity.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../repositories/category_repository.dart';

class AddSubCategoryOrCategory {
  final CategoryRepository repository;
  AddSubCategoryOrCategory(this.repository);
  Future<Either<Failure, CategoryEntity>> call(int parentId,String name) {
    return repository.addSubCategoryOrCategory(parentId,name);
}}