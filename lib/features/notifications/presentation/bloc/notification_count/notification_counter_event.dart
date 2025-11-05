// lib/bloc/notification/notification_event.dart
import 'package:equatable/equatable.dart';

abstract class CounterNotificationEvent extends Equatable {
  const CounterNotificationEvent();

  @override
  List<Object> get props => [];
}

class IncrementNotification extends CounterNotificationEvent {}

class ResetNotification extends CounterNotificationEvent {}