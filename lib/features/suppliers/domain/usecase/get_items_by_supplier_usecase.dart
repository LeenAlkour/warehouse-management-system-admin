import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/item_supplier_entity.dart';
import '../repositories/supplier_repository.dart';

class GetItemsBySupplierUseCase {
  final SupplierRepository repository;

  GetItemsBySupplierUseCase(this.repository);

  Future<Either<Failure, List<ItemSupplierEntity>>> call(int supplierId,int? categoryId) async {
    return await repository.getItemsBySupplier(supplierId, categoryId);
  }
}