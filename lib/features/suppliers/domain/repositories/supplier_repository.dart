import 'package:dartz/dartz.dart';

import '../../../../../core/error/failures.dart';
import '../entities/item_supplier_entity.dart';
import '../entities/supplier.dart';

abstract class SupplierRepository {
  Future<Either<Failure, List<ItemSupplierEntity>>> getItemsBySupplier(
    int supplierId,
    int? categoryId,
  );
  Future<Either<Failure, List<SupplierEntity>>> getSuppliers();
  Future<Either<Failure, SupplierEntity>> addSupplier(SupplierEntity provider);
  Future<Either<Failure,Unit>> deleteSupplier(int id);
}
