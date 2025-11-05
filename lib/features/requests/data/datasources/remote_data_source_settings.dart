import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;

import '../../../../core/error/exceptions.dart';
import '../../../../core/strings/url.dart';
import '../../../../core/strings/colors.dart';
import '../models/customer_registration_request_model.dart';

abstract class RemoteDataSourceSettings {
  Future<Unit>addStatusRegistration(String status,int id);
  Future<Unit>addStatusInstallments(String status,int id);
  Future<List<CustomerRegistrationRequestModel>> getAllRequestReg();
  Future<CustomerRegistrationRequestModel> getSpecificRequestReg(int id);
  Future<List<CustomerRegistrationRequestModel>> getAllRequestInstallments();
}
class RemoteDataSourceSettingsImpl extends RemoteDataSourceSettings{
  final http.Client client;
  RemoteDataSourceSettingsImpl({required this.client});
  @override
  Future<Unit> addStatusRegistration(String status,int id) async {
    final body = {"request_status":status};

    final response = await client.patch(
      Uri.parse("${BASE_URL}register-requests/$id/status"),
      body: body,headers: header
    );
    print("${response.statusCode}------------------------------addStatusRegistration");

    if (response.statusCode == 200) {
      return Future.value(unit);
    } else {
      throw ServerException();
    }
  }
  @override
  Future<Unit> addStatusInstallments(String status,int id) async {
    final body = {
      "order_id":id,"status":status};

    final response = await client.patch(
      Uri.parse("${BASE_URL}updateOrderStatus"),
      body: body,headers: header
    );
    print("${response.statusCode}------------------------------addStatusInstallments");

    if (response.statusCode == 200) {
      return Future.value(unit);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<List<CustomerRegistrationRequestModel>> getAllRequestReg() async {
    final response = await client.get(
        Uri.parse("${BASE_URL}showAll"),
        headers: header
    );
    print("${response.statusCode}------------------------------getAllRequestReg");


    if (response.statusCode == 200) {
      final List decodedJson = json.decode(response.body) as List;
      final List<CustomerRegistrationRequestModel> requestsModel =
      decodedJson
          .map<CustomerRegistrationRequestModel>((jsonModel) => CustomerRegistrationRequestModel.fromJson(jsonModel))
          .toList();

      return requestsModel;
    } else {
      throw ServerException();
    }
  } @override
  Future<List<CustomerRegistrationRequestModel>> getAllRequestInstallments() async {
    final response = await client.get(
        Uri.parse("${BASE_URL}getPendedOrders"),
        headers: header
    );
    print("${response.statusCode}------------------------------getAllRequestInstallments");

    if (response.statusCode == 200) {
      print(response.body);
      final  decodedJson = json.decode(response.body) ;
      final List<CustomerRegistrationRequestModel> requestsModel =
      decodedJson["pend_orders "]
          .map<CustomerRegistrationRequestModel>((jsonModel) => CustomerRegistrationRequestModel.fromJson(jsonModel))
          .toList();

      return requestsModel;
    } else {
      throw ServerException();
    }
  }
  @override
  Future<CustomerRegistrationRequestModel> getSpecificRequestReg(int id)  async {
    final response = await client.get(
      Uri.parse("${BASE_URL}showById/$id"),
      headers:header,
    );
    print("${response.statusCode}------------------------------getSpecificRequestReg");

    if (response.statusCode == 200) {
      final  jsonData = json.decode(response.body) ;

      return CustomerRegistrationRequestModel.fromJson(jsonData);
    } else {
      throw ServerException();
    }
  }}