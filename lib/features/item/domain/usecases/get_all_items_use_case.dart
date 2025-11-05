import 'package:admin/features/item/domain/entities/item_entity.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/unit_entities.dart';
import '../repositories/repository.dart';

class GetAllItemsUseCase {
  final Repository repository;

  GetAllItemsUseCase(this.repository);

Future<Either<Failure, List<ItemEntities>>> call() async {
  return await repository. getAllItems();
}}