import 'package:admin/features/group/data/models/group_model.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../../../../core/error/exceptions.dart';
import '../../../../core/strings/url.dart';

import '../../domain/entities/category_entity.dart';

abstract class TreeRemoteDataSource {
  Future<List<GroupModel>> fetchCategory();
  Future<GroupModel> addSubCategoryOrCategory(int parentId, String name);
}

class TreeRemoteDataSourceImpl implements TreeRemoteDataSource {
  final http.Client client;

  TreeRemoteDataSourceImpl({required this.client});

  @override
  Future<List<GroupModel>> fetchCategory() async {
    try {
      final response = await client.get(
        Uri.parse('${BASE_URL}getAllCategoriesWithChildAndItems'),
        headers: header,
      );
      print(
        'Status Code getAllCategoriesWithChildAndItems: ${response.statusCode}',
      );
      print('Response Body: ${response.body}');
      print("${response.statusCode}------------------------------fetchCategory");

      if (response.statusCode == 200) {
        print('Status Code: ${response.statusCode}');
        print('Response Body: ${response.body}');

        final List<dynamic> jsonData = jsonDecode(response.body);
        return jsonData.map((json) => GroupModel.fromJson(json)).toList();
      } else {

        throw ServerException();
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<GroupModel> addSubCategoryOrCategory(int parentId, String name) async {
    try {
      final bodyForSub = {
        'name': name,
        'parent_id': parentId,
      };

      final bodyForCat = {'name': name,};
      final response = await client.post(
        headers: header,
        body: jsonEncode(parentId == -1 ? bodyForCat : bodyForSub),
        Uri.parse('${BASE_URL}addCategory'),
      );
      print('Status Code addCategory: ${response.statusCode}');
      print('Response Body: ${response.body}');
      print("${response.statusCode}------------------------------addSubCategoryOrCategory");

      if (response.statusCode == 201) {
        print('Status Code: ${response.statusCode}');
        print('Response Body: ${response.body}');
        final Map<String, dynamic> json = jsonDecode(response.body);
        print(json);

        final node = GroupModel.fromJson(json['data']);
        print(node);
        return node;
      } else {
        throw ServerException();
      }
    } catch (e) {
      rethrow;
    }
  }
}
