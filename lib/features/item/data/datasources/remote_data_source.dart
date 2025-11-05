import 'dart:convert';

import 'package:admin/core/strings/colors.dart';
import 'package:admin/features/item/data/models/item_model.dart';
import 'package:admin/features/item/data/models/unit_model.dart';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/strings/url.dart';

abstract class RemoteDataSource {
  Future<ItemModel> getOneItem(int itemId);
  Future<Unit> deleteOneItem(int itemId);
  Future<Unit> addItem(ItemModel itemModel);
  Future<List<ItemModel>> getAllItems();
  Future<List<UnitModel>> getUnits();
  Future<Unit> addUnit(UnitModel unitModel);
}

class RemoteDataSourceImpl extends RemoteDataSource {
  final http.Client client;
  RemoteDataSourceImpl({required this.client});

  @override
  Future<Unit> addItem(ItemModel itemModel) async {
    try {
      final request = http.MultipartRequest(
        "POST",
        Uri.parse("${BASE_URL}item"),
      );

      request.fields['id'] = id?.toString() ?? '';
      request.fields['name'] = itemModel.name ?? '';
      request.fields['category_id'] = itemModel.categoryId ?? '';
      request.fields['supplier_id'] = itemModel.supplierId ?? '';
      request.fields['description'] = itemModel.description ?? '';
      request.fields['Total_Available_Quantity'] =
          itemModel.totalAvailableQuantity ?? '';
      request.fields['code'] = itemModel.code ?? '';
      request.fields['base_unit_id'] = itemModel.baseUnitId ?? '';
      request.fields['minimum_stock_level'] = itemModel.minimumStockLevel ?? '';
      request.fields['maximum_stock_level'] = itemModel.maximumStockLevel ?? '';
      request.fields['barcode'] = itemModel.barcode ?? '';
      request.fields['selling_price'] = itemModel.sellingPrice ?? '';

      request.fields['updated_at'] =
          itemModel.updatedAt?.toIso8601String() ?? '';
      request.fields['created_at'] =
          itemModel.createdAt?.toIso8601String() ?? '';

      // إضافة حقول storage_conditions
      if (itemModel.storageConditions != null) {
        if (itemModel.storageConditions!.temperature != null) {
          request.fields['storage_conditions[temperature][min]'] =
              itemModel.storageConditions!.temperature!.min ?? '';
          request.fields['storage_conditions[temperature][max]'] =
              itemModel.storageConditions!.temperature!.max ?? '';
        }

        if (itemModel.storageConditions!.environment != null) {
          request.fields['storage_conditions[environment][requires_ventilation]'] =
              itemModel.storageConditions!.environment!.requiresVentilation ??
              '';
          request.fields['storage_conditions[environment][requires_shade]'] =
              itemModel.storageConditions!.environment!.requiresShade ?? '';
          request.fields['storage_conditions[environment][requires_darkness]'] =
              itemModel.storageConditions!.environment!.requiresDarkness ?? '';
        }
      }

      request.files.add(
        http.MultipartFile.fromBytes(
          "image",
          itemModel.image.bytes,

          filename: itemModel.image!.name,
          contentType: MediaType('image', itemModel.image!.extension ),
        ),
      );

      var response = await request.send();
      final responseBody = await response.stream.bytesToString();
      print("${response.statusCode}------------------------------addItem");

      if (response.statusCode == 200) {
        print(responseBody);
        print(response.statusCode);
        // نجاح الإرسال
        print('تمت إضافة المنتج بنجاح');
      } else {
        // خطأ في الإرسال
        print('فشل إرسال البيانات: ${response.reasonPhrase}');
      }

      return Future.value(unit);
    } catch (e) {
      print(e);
      rethrow;
    }
  }

  @override
  Future<Unit> addUnit(UnitModel unitModel) async {
    final body = {"name": unitModel.name, "type": unitModel.type};

    final response = await client.post(
      Uri.parse("${BASE_URL}addUnit"),
      body: body,headers: header
    );

    print("${response.statusCode}------------------------------addUnit");
    if (response.statusCode == 200) {
      return Future.value(unit);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<List<ItemModel>> getAllItems() async {
    final response = await client.get(
      Uri.parse("${BASE_URL}showAllItems"),
      headers:header,
    );
    print("${response.statusCode}------------------------------getAllItems");

    if (response.statusCode == 200) {
      final List decodedJson = json.decode(response.body) as List;
      final List<ItemModel> itemModel = decodedJson
          .map<ItemModel>((jsonModel) => ItemModel.fromJson(jsonModel))
          .toList();

      return itemModel;
    } else {
      throw ServerException();
    }
  }

  @override
  Future<List<UnitModel>> getUnits() async {
    final response = await client.get(
      Uri.parse("${BASE_URL}showUnits"),
      headers: header,
    );
    print("${response.statusCode}------------------------------getUnits");

    if (response.statusCode == 200) {
      final List decodedJson = json.decode(response.body) as List;
      final List<UnitModel> unitModel = decodedJson
          .map<UnitModel>((jsonModel) => UnitModel.fromJson(jsonModel))
          .toList();

      return unitModel;
    } else {
      throw ServerException();
    }
  }

  @override
  Future<ItemModel> getOneItem(int itemId) async {
    final response = await client.get(
      Uri.parse("${BASE_URL}itemDetails/$itemId"),
      headers: header,
    );
    print(response.statusCode);
    print(response.body);
    print("${response.statusCode}------------------------------getOneItem");

    if (response.statusCode == 200) {
      print(response.statusCode);
      print(response.body);

      final jsonData = json.decode(response.body);

      return ItemModel.fromJson(jsonData);
    } else {
      throw ServerException();
    }
  } @override
  Future<Unit> deleteOneItem(int itemId) async {
    final response = await client.delete(
      Uri.parse("${BASE_URL}deleteItem/$itemId"),
      headers: header,
    );
    print("${response.statusCode}------------------------------deleteItem");

    print(response.statusCode);
    print(response.body);
    if (response.statusCode == 200) {
      print(response.statusCode);
      print(response.body);



      return unit;
    } else {
      throw ServerException();
    }
  }
}
