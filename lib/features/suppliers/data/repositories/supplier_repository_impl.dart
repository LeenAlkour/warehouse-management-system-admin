import 'package:dartz/dartz.dart';

import '../../../../../core/error/failures.dart';
import '../../../../../network_info.dart';
import '../../domain/entities/item_supplier_entity.dart';
import '../../domain/entities/supplier.dart';
import '../../domain/repositories/supplier_repository.dart';
import '../datasources/supplier_remote_data_source.dart';
import '../models/supplier_model.dart';


class SupplierRepositoryImpl implements SupplierRepository {
  final SupplierRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  SupplierRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<ItemSupplierEntity>>> getItemsBySupplier(
      int supplierId,
        int? categoryId,
      ) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await remoteDataSource.getItemsBySupplier(
          supplierId,
         categoryId,
        );
        return result.fold(
              (failure) => Left(failure),
              (models) => Right(models.map((model) => model.toEntity()).toList()),
        );
      } catch (e) {
        return Left(ServerFailure());
      }
    } else {
      return Left(NetworkFailure());
    }
  }
  @override
  Future<Either<Failure, List<SupplierEntity>>> getSuppliers() async {
    if (await networkInfo.isConnected) {
      try {
        final result = await remoteDataSource.getSuppliers();
        return result.fold(
              (failure) => Left(failure),
              (models) => Right(models.map((model) => model.toEntity()).toList()),
        );
      } catch (e) {
        return Left(ServerFailure());
      }
    } else {
      return Left(NetworkFailure());
    }
  }
  @override
  Future<Either<Failure,Unit>> deleteSupplier(int id) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await remoteDataSource.deleteSupplier(id);
        return result.fold(
              (failure) => Left(failure),
              (models) => Right(unit),
        );
      } catch (e) {
        return Left(ServerFailure());
      }
    } else {
      return Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, SupplierEntity>> addSupplier(SupplierEntity provider) async {
    if (await networkInfo.isConnected) {
      try {
        final providerModel = SupplierModel(
          id: 0, // Ignored by server
          name: provider.name,
          phone: provider.phone,
          email: provider.email,
          address: provider.address,
          type: provider.type,
        );

        final result = await remoteDataSource.addSupplier(providerModel);
        return result.fold(
              (failure) => Left(failure),
              (model) => Right(model.toEntity()),
        );
      } catch (e) {
        return Left(ServerFailure());
      }
    } else {
      return Left(NetworkFailure());
    }
  }
}