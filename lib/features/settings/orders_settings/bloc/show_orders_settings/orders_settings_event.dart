import 'package:equatable/equatable.dart';

import '../../order_settings_model.dart';

abstract class OrdersSettingsEvent extends Equatable {
  const OrdersSettingsEvent();

  @override
  List<Object> get props => [];
}

class RefreshOrdersSettingsEvent extends OrdersSettingsEvent {
  const RefreshOrdersSettingsEvent();
}

class GetOrdersSettingsEvent extends OrdersSettingsEvent {}

class UpdateOrdersSettingsEvent extends OrdersSettingsEvent {
  final OrderSettingsModel orderSettingsModel;

  const UpdateOrdersSettingsEvent({required this.orderSettingsModel});

  // @override
  // List<Object?> get props => [orderSettingsModel];
}
