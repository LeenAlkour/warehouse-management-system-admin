import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';

import '../../../../network_info.dart';
import '../../domain/entities/notification_entity.dart';
import '../../domain/repositories/notification_repository.dart';
import '../datasources/notification_remote_data_source.dart';
import '../models/notification_model.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  NotificationRepositoryImpl({
    required this.remoteDataSource, required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<NotificationEntity>>> getNotifications() async {
    final result = await remoteDataSource.getNotifications();
    return result.fold(
          (exception) => Left(_mapExceptionToFailure(exception)),
          (models) => Right(models.map(_convertModelToEntity).toList()),
    );
  }

  @override
  Future<Either<Failure, Unit>> markAsRead(int notificationId) async {
    final result = await remoteDataSource.markAsRead(notificationId);
    return result.fold(
          (exception) => Left(_mapExceptionToFailure(exception)),
          (_) => const Right(unit),
    );
  }

  NotificationEntity _convertModelToEntity(NotificationModel model) {
    return NotificationEntity(
      id: model.id,
      senderId: model.senderId,
      receiverId: model.receiverId,
      title: model.title,
      body: model.body,
      data: NotificationDataEntity(
        orderId: model.data.orderId,
        screen: model.data.screen,
      ),
      seen: model.seen,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
    );
  }

  @override
  Future<Either<Failure, Unit>> sendFcmToken(String fcmToken) async {
    try {
      final result = await remoteDataSource.sendFcmToken(fcmToken);
      return result.fold(
            (exception) => Left(_mapExceptionToFailure(exception)),
            (_) => const Right(unit),
      );
    } catch (e) {
      return Left(ServerFailure());
    }
  }
  Failure _mapExceptionToFailure(Exception exception) {
    if (exception is NetworkException) {
      return NetworkFailure();
    } else {
      return ServerFailure();
    }
  }
}