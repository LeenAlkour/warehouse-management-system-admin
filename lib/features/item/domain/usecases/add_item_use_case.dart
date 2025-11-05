import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/item_entity.dart';
import '../repositories/repository.dart';

class AddItemUseCase {
  final Repository repository;

  AddItemUseCase(this.repository);

  Future<Either<Failure, Unit>> call(ItemEntities item) async {
    return await repository.addItem(item);
  }
}