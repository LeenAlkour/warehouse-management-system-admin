import 'package:admin/features/item/domain/repositories/repository.dart' show Repository;
import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/item_entity.dart';

class GetOneItemUseCase {
  final Repository repository;

  GetOneItemUseCase( this.repository);
  Future<Either<Failure, ItemEntities>> call(int itemId) async {

    return await repository.getOneItem(itemId );
  }

}