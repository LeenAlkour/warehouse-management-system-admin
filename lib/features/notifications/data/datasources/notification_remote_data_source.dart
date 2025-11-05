import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;

import '../../../../core/error/exceptions.dart';
import '../../../../core/strings/url.dart';
import '../../../../network_info.dart';
import '../models/notification_model.dart';

abstract class NotificationRemoteDataSource {
  Future<Either<Exception, List<NotificationModel>>> getNotifications();
  Future<Either<Exception, Unit>> markAsRead(int notificationId);
  Future<Either<ServerException, Unit>> sendFcmToken(String fcmToken);
}

class NotificationRemoteDataSourceImpl implements NotificationRemoteDataSource {
  final http.Client client;

  NotificationRemoteDataSourceImpl({required this.client});

  @override
  Future<Either<Exception, List<NotificationModel>>> getNotifications() async {
    try {
      final response = await client.get(headers: header,
        Uri.parse('${BASE_URL}notifications'),
      );
      print(response.statusCode);

      print("${response.statusCode}------------------------------getNotifications");
      print("${response.body}------------------------------getNotifications");

      if (response.statusCode == 200) {
        print(response.body);

        print(response.statusCode);
        final List<dynamic> jsonResponse =jsonDecode(response.body);
        final notifications = jsonResponse
            .map(
              (item) =>
                  NotificationModel.fromJson(item as Map<String, dynamic>),
            )
            .toList();
        return Right(notifications);
      } else {
        return Left(ServerException());
      }
    } catch (e) {
      return Left(ServerException());
    }
  }

  @override
  Future<Either<Exception, Unit>> markAsRead(int notificationId) async {

    try {
      final response = await client.put(headers: header,
        Uri.parse('${BASE_URL}notifications/$notificationId/mark-as-seen'),
      );
      print("${response.statusCode}------------------------------mark-as-seen");

      if (response.statusCode == 200) {
        return const Right(unit);
      } else {
        return Left(ServerException());
      }
    } catch (e) {
      return Left(ServerException());
    }
  }

  @override
  Future<Either<ServerException, Unit>> sendFcmToken(String fcmToken) async {
    try {
      final response = await client.post(headers: header,
        Uri.parse('${BASE_URL}notifications/store-device-token'),
        body: json.encode({'device_token': fcmToken}),
      );
      print(response.statusCode);
      print(fcmToken);
      print("${response.statusCode}------------------------------sendFcmToken");

      if (response.statusCode == 200) {
        print(response.statusCode);

        return const Right(unit);
      } else {
        print(response.body);

        return Left(ServerException());
      }
    } catch (e) {
      print(e);
      return Left(ServerException());
    }
  }
}
