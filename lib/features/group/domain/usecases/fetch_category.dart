import 'package:admin/core/error/failures.dart';
import 'package:admin/features/group/domain/entities/category_entity.dart';

import 'package:dartz/dartz.dart';

import '../repositories/category_repository.dart';

class FetchCategory {
  final CategoryRepository repository;

  FetchCategory(this.repository);

  Future<Either<Failure, List<CategoryEntity>>> call() {
    return repository.fetchCategory();
  }
}
