import 'dart:async';
import 'dart:convert';
import 'package:admin/core/strings/url.dart';
import 'package:admin/features/report/accountsReceivable/bloc/customer_state.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:http/http.dart' as http;

import '../customer_model.dart';
import 'customer_event.dart' show CustomerFilterType, CustomerEvent, FetchCustomersEvent, FilterCustomersEvent;

class CustomerBloc extends Bloc<CustomerEvent, CustomerState> {
  final http.Client httpClient;

  CustomerFilterType currentFilter = CustomerFilterType.all;

  CustomerBloc({ required this.httpClient}) : super(CustomerInitial()) {
    on<FetchCustomersEvent>(_onFetchCustomers);
  }

  Future<void> _onFetchCustomers(
      FetchCustomersEvent event, Emitter<CustomerState> emit) async {
    emit(CustomerLoading());
    try {
      final response = await getCustomers();
    } catch (e) {
      emit(CustomerError('فشل في تحميل بيانات العملاء: ${e.toString()}'));
    }
  }
  Future<void> getCustomers() async {
    try {
      final response = await httpClient.get(
        Uri.parse("${BASE_URL}reports/financial/accountsReceivable"),
        headers: header,
      );
      print("${response.statusCode}------------------------------accountsReceivable");

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        final re= CustomerResponse.fromJson(responseData);
        emit(CustomerLoaded(re));
      }
    else emit(CustomerError("حدث خطأ"));
    }
  catch(e){

      throw e;
  }}

}