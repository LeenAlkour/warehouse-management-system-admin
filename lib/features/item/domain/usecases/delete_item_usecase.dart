import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/item_entity.dart';
import '../repositories/repository.dart';

class DeleteItemUsecase {
  final Repository repository;

  DeleteItemUsecase(this.repository);

  Future<Either<Failure, Unit>> call(int id) async {
    return await repository.deleteItem(id);
  }
}