import '../../../../imports.dart';

import 'package:http/http.dart' as http;

import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<Unit> registerForWarehouseKeeper(String email, String password,String confirmPassword,String name);
  Future<UserModel> login(String email, String password);
  Future<Unit> logout();
}


class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final http.Client client;

  AuthRemoteDataSourceImpl({required this.client,});

  @override
  Future<Unit> registerForWarehouseKeeper(String email, String password,String confirmPassword,String name) async {
    try{print(email);
    print(password);
    final response = await client.post(
        Uri.parse('${BASE_URL}register'),
        body:jsonEncode( {
          'email': email,
          'name': name,
          'password': password,
          'confirm_password': confirmPassword,
          'user_type': "warehouse_keeper",


        })
    );
    print(response.statusCode);
    print(response.body);
    print("${response.statusCode}------------------------------register");

    if (response.statusCode == 201) {
      print(response.statusCode);


      return unit;
    }  else {
      throw ServerException();}
    }catch(e){
      throw e;
    }
  }@override
  Future<UserModel> login(String email, String password) async {
    print(email);
    print(password);
    final response = await client.post(
        Uri.parse('${BASE_URL}login'),
        body: {
          'email': email,
          'password': password,
        },
    );
    print("${response.statusCode}------------------------------login");
    print(response.body);

    if (response.statusCode == 200) {
      print(response.statusCode);

      final responseData = json.decode(response.body);
      await TokenStorage().saveToken("Bearer ${responseData['data']['token']}");
      print(responseData['data']['token']);
      return UserModel.fromJson(
        responseData['data']['user'],
        token: responseData['data']['token'],
      );
    }  else {
      throw ServerException();
    }
  }



  @override
  Future<Unit> logout() async {
    final response = await client.post(
      Uri.parse('${BASE_URL}logout'),
      headers: header,
    );

    if (response.statusCode != 200) {
      await TokenStorage().clearToken();

      throw ServerException();
    }

    else {
      return unit;
    }
  }
}