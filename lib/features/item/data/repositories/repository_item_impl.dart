import 'package:admin/core/error/failures.dart';
import 'package:admin/features/item/data/datasources/remote_data_source.dart';
import 'package:admin/features/item/data/models/item_model.dart';
import 'package:admin/features/item/data/models/unit_model.dart';
import 'package:admin/features/item/domain/entities/item_entity.dart';
import 'package:admin/features/item/domain/entities/unit_entities.dart';
import 'package:admin/features/item/domain/repositories/repository.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../network_info.dart';

typedef AddOrUpdateOrDelete = Future<Unit> Function();

class RepositoryImpl extends Repository {
  final RemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;


  RepositoryImpl({required this.remoteDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, Unit>> addItem(ItemEntities item) async {
    ItemModel itemModel = ItemModel(
      name: item.name,
      image: item.image,
      categoryId: item.categoryId,
      description: item.description,
      totalAvailableQuantity: item.totalAvailableQuantity,
      code: item.code,
      baseUnitId: item.baseUnitId,
      minimumStockLevel: item.minimumStockLevel,
      maximumStockLevel: item.maximumStockLevel,
      storageConditions: item.storageConditions,
      barcode: item.barcode,
      sellingPrice: item.sellingPrice,
      supplierId: item.supplierId,
    );
    return await _getMessage(() {
      return remoteDataSource.addItem(itemModel);
    });
  }

  @override
  Future<Either<Failure, Unit>> addUnit(UnitEntities unit) async {
    UnitModel unitModel = UnitModel(name: unit.name, type: unit.type);
    return await _getMessage(() {
      return remoteDataSource.addUnit(unitModel);
    });

  }

  @override
  Future<Either<Failure, List<ItemEntities>>> getAllItems() async {
    try {
      final remoteItems = await remoteDataSource.getAllItems();
      return Right(remoteItems);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<UnitEntities>>> getAllUnits() async {
    try {
      final remoteUnits = await remoteDataSource.getUnits();
      return Right(remoteUnits as List<UnitEntities>);
    } on ServerException {
      return Left(ServerFailure());
    }
  }


  Future<Either<Failure, Unit>> _getMessage(
    AddOrUpdateOrDelete addOrUpdateOrDelete,
  ) async {
    try {
      await addOrUpdateOrDelete();
      return const Right(unit);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, ItemEntities>> getOneItem(int itemId) async {
    try {
      final remoteItem = await remoteDataSource.getOneItem(itemId);
      return Right(remoteItem);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteItem(int id)async {
    return await _getMessage(() {
      return remoteDataSource.deleteOneItem(id);
    });
  }
}
