import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../repositories/notification_repository.dart';

class SendFcmToken {
  final NotificationRepository repository;

  SendFcmToken(this.repository);

  Future<Either<Failure, void>> call(String fcmToken) async {
    return await repository.sendFcmToken(fcmToken);
  }
}