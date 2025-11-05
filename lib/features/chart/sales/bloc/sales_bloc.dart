// bloc/sales_bloc.dart
import 'dart:convert';
import 'package:admin/features/chart/sales/sales_model.dart';
import 'package:admin/features/chart/sales/bloc/sales_event.dart';
import 'package:admin/features/chart/sales/bloc/sales_state.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:http/http.dart' as http;

import '../../../../core/strings/url.dart';

class SalesBloc extends Bloc<SalesEvent, SalesState> {


  SalesBloc() : super(SalesInitial()) {
    on<LoadSalesData>(_onLoadSalesData);
  }

  Future<void> _onLoadSalesData(
      LoadSalesData event,
      Emitter<SalesState> emit,
      ) async {
    emit(SalesLoading());

    try {
      final salesData = await _fetchSalesData();
      emit(SalesLoaded(salesData));
    } catch (e) {
      emit(SalesError('فشل في تحميل بيانات المبيعات: $e'));
    }
  }

  Future<List<SalesModel>> _fetchSalesData() async {
    final response = await http.get(
      Uri.parse('${BASE_URL}reports/sales/aggregate'), // اضف endpoint الخاص بك
      headers: header,
    );


    print("${response.statusCode}]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]");
    print("${response.body}]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]");
    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonData = json.decode(response.body);

      if (jsonData['success'] == true) {
        final response = SalesResponse.fromJson(jsonData);
        return response.data;
      } else {
        throw Exception('API returned success: false');
      }
    } else {
      throw Exception('Failed to load sales data: ${response.statusCode}');
    }
  }
}