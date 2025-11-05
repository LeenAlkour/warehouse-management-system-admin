

import 'package:equatable/equatable.dart';

import '../../order_settings_model.dart';

abstract class OrdersSettingsState extends Equatable {
  const OrdersSettingsState();
  @override
  List<Object> get props => [];
}

class OrdersSettingsInitialState extends OrdersSettingsState {}

class OrdersSettingsLoadingState extends OrdersSettingsState {}

class OrdersSettingsLoadedState extends OrdersSettingsState {
  final OrderSettingsModel orders;

  const OrdersSettingsLoadedState({required this.orders});

  @override
  List<Object> get props => [orders];
}
class MessageOrdersSettingsState extends OrdersSettingsState {
  final String message;

  const MessageOrdersSettingsState({required this.message});

  // @override
  // List<Object?> get props => [message];
}
class ErrorOrdersSettingsState extends OrdersSettingsState {
  final String message;

  const ErrorOrdersSettingsState({required this.message});

  @override
  List<Object> get props => [message];
}

