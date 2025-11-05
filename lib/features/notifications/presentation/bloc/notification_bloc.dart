import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/notification_entity.dart';
import '../../domain/usecases/get_notifications.dart';
import '../../domain/usecases/mark_notification_as_read.dart';
import '../../domain/usecases/send_fcm_token.dart';
import 'notification_event.dart';
import 'notification_state.dart';


class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  final GetNotifications getNotifications;
  final MarkNotificationAsRead markNotificationAsRead;
  final SendFcmToken sendFcmToken;

  NotificationBloc({
    required this.getNotifications,
    required this.markNotificationAsRead,
    required this.sendFcmToken,
  }) : super(const NotificationState()) {
    on<LoadNotifications>(_onLoadNotifications);
    on<MarkNotificationAsReadEvent>(_onMarkNotificationAsRead);
    on<SendFcmTokenEvent>(_onSendFcmToken);
  }

  FutureOr<void> _onLoadNotifications(
      LoadNotifications event,
      Emitter<NotificationState> emit,
      ) async {
    emit(state.copyWith(status: NotificationStatus.loading));

    final result = await getNotifications();

    result.fold(
          (failure) => emit(state.copyWith(
        status: NotificationStatus.failure,
        errorMessage: _mapFailureToMessage(failure),
      )),
          (notifications) => emit(state.copyWith(
        status: NotificationStatus.success,
        notifications: notifications,
      )),
    );
  }

  FutureOr<void> _onMarkNotificationAsRead(
      MarkNotificationAsReadEvent event,
      Emitter<NotificationState> emit,
      ) async {
    final result = await markNotificationAsRead(event.notificationId);

    result.fold(
          (failure) => emit(state.copyWith(
        errorMessage: _mapFailureToMessage(failure),
      )),
          (_) {
        final updatedNotifications = state.notifications.map((notification) {
          if (notification.id == event.notificationId) {
            return NotificationEntity(
              id: notification.id,
              senderId: notification.senderId,
              receiverId: notification.receiverId,
              title: notification.title,
              body: notification.body,
              data: notification.data,
              seen: true,
              createdAt: notification.createdAt,
              updatedAt: notification.updatedAt,
            );
          }
          return notification;
        }).toList();

        emit(state.copyWith(notifications: updatedNotifications));
      },
    );
  }
  FutureOr<void> _onSendFcmToken(
      SendFcmTokenEvent event,
      Emitter<NotificationState> emit,
      ) async {
    emit(state.copyWith(status: NotificationStatus.sendingFcmToken));

    final result = await sendFcmToken(event.fcmToken);

    result.fold(
          (failure) => emit(state.copyWith(
        status: NotificationStatus.fcmTokenError,

      )),
          (_) => emit(state.copyWith(
        status: NotificationStatus.fcmTokenSent,
      )),
    );
  }
  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure:
        return 'Server error occurred';
      case NetworkFailure:
        return 'No internet connection';
      default:
        return 'Unexpected error occurred';
    }
  }
}