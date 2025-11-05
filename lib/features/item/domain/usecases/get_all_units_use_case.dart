import 'package:admin/features/item/domain/entities/unit_entities.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../repositories/repository.dart';

class GetAllUnitsUseCase {
  final Repository repository;

  GetAllUnitsUseCase(this.repository);

Future<Either<Failure, List<UnitEntities>>> call() async {
  return await repository. getAllUnits( );
}}