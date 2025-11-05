import 'package:admin/features/purchase/domain/entities/completed_order_entity.dart';
import 'package:admin/features/purchase/domain/entities/pending_order_entity.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../network_info.dart';
import '../../domain/repositories/order_repository.dart';
import '../datasource/order_remote_data_source.dart';
import '../models/completed_order_model.dart';
import '../models/pending_order_model.dart';

class OrderRepositoryImpl implements OrderRepository {
  final OrderRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  OrderRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<CompletedOrderEntity>>>
  getCompletedOrders() async {
    if (await networkInfo.isConnected) {
      try {
        final orders = await remoteDataSource.getCompletedOrders();
        return Right(orders.map((model) => model.toEntity()).toList());
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, List<PendingOrderEntity>>> getPendingOrders() async {
    if (await networkInfo.isConnected) {
      try {
        final orders = await remoteDataSource.getPendingOrders();

        return Right(orders.map((model) => model.toEntity()).toList());
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(NetworkFailure());
    }
  }


}
