import 'dart:convert';
import 'package:http/http.dart' as http;


import '../../../../core/error/exceptions.dart';
import '../../../../core/strings/url.dart';
import '../models/completed_order_model.dart';
import '../models/pending_order_model.dart';

abstract class OrderRemoteDataSource {
  Future<List<PendingOrderModel>> getPendingOrders();
  Future<List<CompletedOrderModel>> getCompletedOrders();
}

class OrderRemoteDataSourceImpl implements OrderRemoteDataSource {
  final http.Client client;


  OrderRemoteDataSourceImpl({required this.client});

  @override
  Future<List<CompletedOrderModel>> getCompletedOrders() async {
    final response = await client.get(Uri.parse('${BASE_URL}purchase-orders/processed'),headers: header);
    print(response.statusCode);
    print(response.body);
    print("${response.statusCode}------------------------------getCompletedOrders");

    if (response.statusCode == 200) {
      print(response.statusCode);
      print(response.body);
      final data = json.decode(response.body);
      return (data['data'] as List)
          .map((order) => CompletedOrderModel.fromJson(order))
          .toList();
    } else {
      throw ServerException();
    }
  }

  @override
  Future<List<PendingOrderModel>> getPendingOrders() async {
    final response = await client.get(Uri.parse('${BASE_URL}purchase-orders/pending'),headers: header);
    print(response.statusCode);
    print(response.body);
    print("${response.statusCode}------------------------------getPendingOrders");

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      print(response.statusCode);
      print(response.body);
      return (data['data'] as List)
          .map((order) => PendingOrderModel.fromJson(order))
          .toList();
    } else {
      throw ServerException();
    }
  }
}