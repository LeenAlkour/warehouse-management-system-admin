import 'dart:convert';

import 'package:admin/core/strings/url.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

import '../../model/inventory_report_model.dart';
import 'inventory_report_event.dart';
import 'inventory_report_state.dart';

class InventoryReportBloc
    extends Bloc<InventoryReportEvent, InventoryReportState> {
  final http.Client httpClient;

  InventoryReportBloc({required this.httpClient})
      : super(InitialInventoryReportState()) {
    on<LoadInventoryReportEvent>(_onLoadReports);
    on<RequestInventoryReportEvent>(_onRequest);
  }

  Future<void> _onLoadReports(
      LoadInventoryReportEvent event,
      Emitter<InventoryReportState> emit,
      ) async {
    emit(LoadingInventoryReportState());
    try {
      final reports = await getReports(event.status);
      emit(LoadedInventoryReportState(reports: reports));
    } catch (e) {
      emit(ErrorInventoryReportState(message: e.toString()));
    }
  }

  Future<void> _onRequest(
      RequestInventoryReportEvent event,
      Emitter<InventoryReportState> emit,
      ) async {
    emit(LoadingInventoryReportState());
    try {
      await submitRequest(event.request);
      emit(RequestSuccess());
      add(LoadInventoryReportEvent());
    } catch (e) {
      emit(
        ErrorInventoryReportState(message: 'فشل إرسال الطلب: ${e.toString()}'),
      );
    }
  }

  Future<List<InventoryModel>> getReports(String? status) async {
    try {
      final response = await httpClient.get(Uri.parse('${BASE_URL}inventory/reports${status==null?'':"?status=$status"}'),
          headers: header
      );
      print("${response.statusCode}------------------------------getReportsList");

      if (response.statusCode == 200){


        final data = json.decode(response.body);

        return (data['data'] as List)
            .map((order) => InventoryModel.fromJson(order))
            .toList();
        // return data.map((json) => InventoryModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load reports');
      }
    }
    catch (e) {
      throw Exception(e);
    }
  }

  Future<void> submitRequest(InventoryModel request) async {
    try{
      final response = await httpClient.post(
          Uri.parse('${BASE_URL}inventory/request-stocktake'),
          body: json.encode(request.toJson()),
          headers: header

      );

      if (response.statusCode != 200) {
        throw Exception('Failed to post request');
      }
    }
    catch(e){

      print(e);
    }
  }
}
