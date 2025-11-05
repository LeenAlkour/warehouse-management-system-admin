import 'package:equatable/equatable.dart';

class OrderSettingsModel extends Equatable {
  final bool? autoCancelDelayedOrders;
  final int? delayedDaysLimit;
  final bool? notifyOnDelay;
  final int? daysToSentNotification;



  const OrderSettingsModel({
    this.autoCancelDelayedOrders,
    this.delayedDaysLimit,
    this.notifyOnDelay,
    this.daysToSentNotification
  });

  factory OrderSettingsModel.fromJson(Map<String, dynamic> json) => OrderSettingsModel(
    autoCancelDelayedOrders: json["auto_cancel_delayed_orders"] as bool?,
    delayedDaysLimit: json["delayed_days_limit"] as int?,
    notifyOnDelay: json["notify_on_delay"] as bool?,
    daysToSentNotification: json["days_to_sent_notification"]as int?
  );
  OrderSettingsModel copyWith({
    int? daysToSentNotification,
    int? delayedDaysLimit,
    bool? autoCancelDelayedOrders,
    bool? notifyOnDelay,
  }) {
    return OrderSettingsModel(
      daysToSentNotification:
      daysToSentNotification ?? this.daysToSentNotification,
      delayedDaysLimit: delayedDaysLimit ?? this.delayedDaysLimit,
      autoCancelDelayedOrders:
      autoCancelDelayedOrders ?? this.autoCancelDelayedOrders,
      notifyOnDelay: notifyOnDelay ?? this.notifyOnDelay,
    );
  }

  Map<String, dynamic> toJson() => {
    "auto_cancel_delayed_orders": autoCancelDelayedOrders,
    "delayed_days_limit": delayedDaysLimit,
    "notify_on_delay": notifyOnDelay,
    "days_to_sent_notification":daysToSentNotification
  };

  @override
  List<Object?> get props => [
    autoCancelDelayedOrders,
    delayedDaysLimit,
    notifyOnDelay,
    daysToSentNotification
  ];
}
