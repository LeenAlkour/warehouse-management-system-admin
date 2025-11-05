import 'package:admin/features/item/domain/entities/item_entity.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../network_info.dart';
import '../../domain/entities/category_entity.dart';
import '../../domain/repositories/category_repository.dart';
import '../datasources/tree_remote_data_source.dart';
import 'package:dartz/dartz.dart';

class TreeRepositoryImpl implements CategoryRepository {
  final TreeRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  TreeRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<CategoryEntity>>> fetchCategory() async {
    {
      if (await networkInfo.isConnected) {
        try {
          final remoteTree = await remoteDataSource.fetchCategory();
          return Right(remoteTree.cast<CategoryEntity>());
        } catch (e) {
          return Left(ServerFailure());
        }
      } else {
        return Left(NetworkFailure());
      }
    }
  }

  @override
  Future<Either<Failure, CategoryEntity>> addSubCategoryOrCategory(
    int parentId,
    String name,
  ) async {
    {
      if (await networkInfo.isConnected) {
        try {
          final remoteTree = await remoteDataSource.addSubCategoryOrCategory(
            parentId,
            name,
          );
          return Right(remoteTree as CategoryEntity);
        } catch (e) {
          return Left(ServerFailure());
        }
      } else {
        return Left(NetworkFailure());
      }
    }
  }
}
