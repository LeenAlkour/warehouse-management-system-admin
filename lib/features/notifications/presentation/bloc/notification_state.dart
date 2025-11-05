
import '../../../../imports.dart';
import '../../domain/entities/notification_entity.dart';

enum NotificationStatus { initial, loading, success, failure, sendingFcmToken, fcmTokenError, fcmTokenSent }

class NotificationState extends Equatable {
  final NotificationStatus status;
  final List<NotificationEntity> notifications;
  final String? errorMessage;

  const NotificationState({
    this.status = NotificationStatus.initial,
    this.notifications = const [],
    this.errorMessage,
  });

  NotificationState copyWith({
    NotificationStatus? status,
    List<NotificationEntity>? notifications,
    String? errorMessage,
  }) {
    return NotificationState(
      status: status ?? this.status,
      notifications: notifications ?? this.notifications,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, notifications, errorMessage];
}
enum FcmStatus {
  initial,
  loading,
  success,
  failure,
  sendingFcmToken,
  fcmTokenSent,
  fcmTokenError,
}