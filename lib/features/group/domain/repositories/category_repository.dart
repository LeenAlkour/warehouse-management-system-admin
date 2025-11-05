import '../../../../core/error/failures.dart';
import '../../../item/domain/entities/item_entity.dart';
import '../entities/category_entity.dart';
import 'package:dartz/dartz.dart';

abstract class CategoryRepository {
  Future<Either<Failure, List<CategoryEntity>>> fetchCategory();
  Future<Either<Failure, CategoryEntity>> addSubCategoryOrCategory(
    int parentId,
    String name,
  );
}
