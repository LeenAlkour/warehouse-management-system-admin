import 'package:admin/features/item/domain/entities/item_entity.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/unit_entities.dart';

abstract class Repository {
  Future<Either<Failure, List<ItemEntities>>> getAllItems();
  Future<Either<Failure, ItemEntities>> getOneItem(int itemId);
  Future<Either<Failure, List<UnitEntities>>> getAllUnits();
  Future<Either<Failure, Unit>> addItem(ItemEntities item);
  Future<Either<Failure, Unit>> deleteItem(int id);
  Future<Either<Failure, Unit>> addUnit(UnitEntities unit);
}
