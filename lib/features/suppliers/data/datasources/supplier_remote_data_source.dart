import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;

import '../../../../../core/error/failures.dart';
import '../../../../core/strings/url.dart';
import '../models/supplier_item_model.dart';
import '../models/supplier_model.dart';

abstract class SupplierRemoteDataSource {
  Future<Either<Failure, List<SupplierItemModel>>> getItemsBySupplier(
    int supplierId,
    int? categoryId,
  );
  Future<Either<Failure, List<SupplierModel>>> getSuppliers();
  Future<Either<Failure, Unit>> deleteSupplier(int id);
  Future<Either<Failure, SupplierModel>> addSupplier(SupplierModel provider);
}

class SupplierRemoteDataSourceImpl extends SupplierRemoteDataSource {
  final http.Client client;

  SupplierRemoteDataSourceImpl({required this.client});

  @override
  Future<Either<Failure, List<SupplierModel>>> getSuppliers() async {
    try {
      final response = await client.get(
        Uri.parse("${BASE_URL}suppliers"),
        headers: header,
      );
      print("${response.statusCode}------------------------------getSuppliers");

      if (response.statusCode == 200) {
        print(' ${response.statusCode}');
        print(' ${response.body}');
        final List<dynamic> jsonList = jsonDecode(response.body);
        final providers = jsonList
            .map((json) => SupplierModel.fromJson(json))
            .toList();
        print(' ${response.statusCode}');
        print(' ${response.body}');
        return Right(providers);
      } else {
        return Left(ServerFailure());
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  } @override
  Future<Either<Failure, Unit>> deleteSupplier(int id) async {
    try {
      final response = await client.delete(
        Uri.parse("${BASE_URL}suppliers/$id"),
        headers: header,
      );
      print(' ${response.statusCode}');
      print("${response.statusCode}------------------------------deleteSupplier");

      if (response.statusCode == 204) {
        print(' ${response.statusCode}');

        print(' ${response.statusCode}');
        print(' ${response.body}');

        return Right(unit);
      } else {
        return Left(ServerFailure());
      }
    } catch (e) {
throw e;    }
  }

  @override
  Future<Either<Failure, SupplierModel>> addSupplier(
    SupplierModel provider,
  ) async {
    try {
      final response = await client.post(
        Uri.parse("${BASE_URL}suppliers"),
        body: jsonEncode(provider.toJson()),
        headers: header,
      );
      print(' ${response.statusCode}');
      print(' ${response.body}');
      print("${response.statusCode}------------------------------addSupplier");

      if (response.statusCode == 201) {
        print(' ${response.statusCode}');
        print(' ${response.body}');
        return Right(SupplierModel.fromJson(jsonDecode(response.body)));
      } else {
        return Left(ServerFailure());
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<SupplierItemModel>>> getItemsBySupplier(
    int supplierId,
    int? categoryId,
  ) async {
    try {
      final headers = <String, String>{};

      if (categoryId != null) {
        headers['category_id'] = categoryId.toString();
      }
      final response = await client.get(
        Uri.parse('${BASE_URL}suppliers/$supplierId/items'),
        headers: header,
      );
      print(' ${response.statusCode}');
      print(' ${response.body}');
      print("${response.statusCode}------------------------------getItemsBySupplier");

      if (response.statusCode == 200) {
        print(' ${response.statusCode}');
        print(' ${response.body}');
        final jsonData = jsonDecode(response.body);
        final itemsList = (jsonData['data'] as List)
            .map((itemJson) => SupplierItemModel.fromJson(itemJson))
            .toList();
        return Right(itemsList);
      } else {
        return Left(ServerFailure());
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
