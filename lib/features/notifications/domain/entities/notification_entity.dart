import 'package:equatable/equatable.dart';

class NotificationEntity extends Equatable {
  final int id;
  final int? senderId;
  final int receiverId;
  final String title;
  final String body;
  final NotificationDataEntity data;
  final bool seen;
  final DateTime createdAt;
  final DateTime updatedAt;

  const NotificationEntity({
    required this.id,
    this.senderId,
    required this.receiverId,
    required this.title,
    required this.body,
    required this.data,
    required this.seen,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
    id,
    senderId,
    receiverId,
    title,
    body,
    data,
    seen,
    createdAt,
    updatedAt,
  ];
}

class NotificationDataEntity extends Equatable {
  final String orderId;
  final String screen;

  const NotificationDataEntity({
    required this.orderId,
    required this.screen,
  });

  @override
  List<Object?> get props => [orderId, screen];
}