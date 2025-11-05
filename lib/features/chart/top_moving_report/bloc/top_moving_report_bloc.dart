// bloc/top_moving_report_bloc.dart
import 'dart:convert';

import 'package:admin/core/strings/url.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import '../top_moving_report_model.dart';
import 'top_moving_report_event.dart';
import 'top_moving_report_state.dart';

class WarehouseBloc extends Bloc<WarehouseEvent, WarehouseState> {
  final   http.Client httpClient;

  WarehouseBloc({ required this.httpClient}) : super(WarehouseInitial()) {
    on<FetchWarehouseData>((event, emit) async {
      emit(WarehouseLoading());
      try {
        final warehouseData = await fetchWarehouseData();
        emit(WarehouseLoaded(warehouseData));
      } catch (e) {
        emit(WarehouseError(e.toString()));
      }
    });
  }
  Future<WarehouseResponse> fetchWarehouseData() async {
    try {
      final response = await http.get(
        Uri.parse('${BASE_URL}reports/inventory/topMoving'),
        headers: header,
      );
      print("${response.statusCode}------------------------------fetchChartData");
      print("${response.body}");

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        // return  WarehouseResponse.fromJson( {
        //   "status": true,
        //   "message": "تم جلب المواد الأكثر حركة بنجاح",
        //   "data": [
        //     {
        //       "id": 1,
        //       "name": "فول معلب",
        //       "total_quantity": "120.000"
        //     },
        //     {
        //       "id": 2,
        //       "name": "بازلاء مجمدة",
        //       "total_quantity": "500.000"
        //     },
        //     {
        //       "id": 3,
        //       "name": "أرز بسمتي",
        //       "total_quantity": "300.000"
        //     },
        //     {
        //       "id": 4,
        //       "name": "سكر",
        //       "total_quantity": "250.000"
        //     },
        //     {
        //       "id": 5,
        //       "name": "طحين",
        //       "total_quantity": "400.000"
        //     }
        //   ]
        // });

        return WarehouseResponse.fromJson(responseData);
      } else {
        throw Exception('فشل في تحميل البيانات: ${response.statusCode}');
      }
    } on http.ClientException {
      throw Exception('فشل في الاتصال بالخادم');
    } on FormatException {
      throw Exception('استجابة غير صحيحة من الخادم');
    } catch (e) {
      throw Exception('فشل في جلب البيانات: $e');
    }
  }
}