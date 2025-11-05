
import 'package:dartz/dartz.dart';

import '../../../../../core/error/failures.dart';
import '../entities/supplier.dart';
import '../repositories/supplier_repository.dart';

class DeleteSupplierUsecase {
  final SupplierRepository repository;

  DeleteSupplierUsecase(this.repository);

  Future<Either<Failure, Unit>> call(int id) async {
    return await repository.deleteSupplier(id);
  }
}