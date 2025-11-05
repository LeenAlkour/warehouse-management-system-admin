import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/unit_entities.dart';
import '../repositories/repository.dart';

class AddUnitUseCase {
  final Repository repository;

  AddUnitUseCase(this.repository);

  Future<Either<Failure, Unit>> call(UnitEntities unit) async {
    return await repository. addUnit( unit);
  }
}