import 'package:equatable/equatable.dart';

class NotificationModel extends Equatable {
  final int id;
  final int? senderId;
  final int receiverId;
  final String title;
  final String body;
  final NotificationDataModel data;
  final bool seen;
  final DateTime createdAt;
  final DateTime updatedAt;

  const NotificationModel({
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

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'] as int,
      senderId: json['sender_id'] as int?,
      receiverId: json['receiver_id'] as int,
      title: json['title'] as String,
      body: json['body'] as String,
      data: NotificationDataModel.fromJson(json['data'] as Map<String, dynamic>),
      seen: json['seen'] as bool,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'sender_id': senderId,
      'receiver_id': receiverId,
      'title': title,
      'body': body,
      'data': data.toJson(),
      'seen': seen,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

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

class NotificationDataModel extends Equatable {
  final String orderId;
  final String screen;

  const NotificationDataModel({
    required this.orderId,
    required this.screen,
  });

  factory NotificationDataModel.fromJson(Map<String, dynamic> json) {
    return NotificationDataModel(
      orderId: json['order_id'] as String,
      screen: json['screen'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'order_id': orderId,
      'screen': screen,
    };
  }

  @override
  List<Object?> get props => [orderId, screen];
}