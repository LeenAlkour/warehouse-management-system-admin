import 'package:dartz/dartz.dart';

import '../../../../../core/error/failures.dart';

import '../entities/supplier.dart';
import '../repositories/supplier_repository.dart';

class GetSuppliersUseCase {
  final SupplierRepository repository;

  GetSuppliersUseCase(this.repository);

  Future<Either<Failure, List<SupplierEntity>>> call() async {
    return await repository.getSuppliers();
  }
}