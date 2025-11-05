import 'package:admin/features/report/customer_statment/state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../../core/strings/url.dart';
import 'event.dart';
import 'model.dart';

class CustomerOrdersBloc extends Bloc<CustomerOrdersEvent, CustomerOrdersState> {
  CustomerOrdersBloc() : super(CustomerOrdersInitial()) {
    on<LoadCustomerOrders>(_onLoadCustomerOrders);
  }

  Future<void> _onLoadCustomerOrders(
      LoadCustomerOrders event,
      Emitter<CustomerOrdersState> emit,
      ) async {
    emit(CustomerOrdersLoading());

    try {
      final orders = await _fetchCustomerOrders(event.id);
      emit(CustomerOrdersLoaded(orders));
    } catch (e) {
      emit(CustomerOrdersError('فشل في تحميل البيانات: ${e.toString()}'));
    }
  }

  Future<List<CustomerOrder>> _fetchCustomerOrders(int id) async {
    // محاكاة لجلب البيانات من API
    await Future.delayed(Duration(seconds: 2));



    // في التطبيق الحقيقي، استخدم هذا الكود:
    final response = await http.get(
      Uri.parse("${BASE_URL}reports/sales/customerStatement/$id"),
      headers: header,
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> responseData = json.decode(response.body);

      if (responseData['success'] == true) {
        final List<dynamic> dataList = responseData['data'];
        return dataList.map((json) => CustomerOrder.fromJson(json)).toList();
      } else {
        throw Exception('فشل في جلب البيانات: الاستجابة غير ناجحة');
      }
    } else {
      throw Exception('فشل في جلب البيانات: ${response.statusCode}');
    }


  }
}