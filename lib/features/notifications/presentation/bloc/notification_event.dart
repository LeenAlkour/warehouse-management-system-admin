
import '../../../../imports.dart';

abstract class NotificationEvent extends Equatable {
  const NotificationEvent();

  @override
  List<Object> get props => [];
}

class LoadNotifications extends NotificationEvent {}

class MarkNotificationAsReadEvent extends NotificationEvent {
  final int notificationId;

  const MarkNotificationAsReadEvent(this.notificationId);

  @override
  List<Object> get props => [notificationId];
}
class SendFcmTokenEvent extends NotificationEvent {
  final String fcmToken;

  const SendFcmTokenEvent(this.fcmToken);

  @override
  List<Object> get props => [fcmToken];
}