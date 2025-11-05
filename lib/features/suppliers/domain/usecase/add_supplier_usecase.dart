
import 'package:dartz/dartz.dart';

import '../../../../../core/error/failures.dart';
import '../entities/supplier.dart';
import '../repositories/supplier_repository.dart';

class AddSupplierUseCase {
  final SupplierRepository repository;

  AddSupplierUseCase(this.repository);

  Future<Either<Failure, SupplierEntity>> call(SupplierEntity provider) async {
    return await repository.addSupplier(provider);
  }
}