import 'dart:convert';
import 'package:admin/core/strings/url.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:http/http.dart' as http;

import '../../../data/models/Invoice_model.dart';
import 'invoice_event.dart';
import 'invoice_state.dart';


class InvoiceBloc extends Bloc<InvoiceEvent, InvoiceState> {
  final http.Client httpClient;

  InvoiceBloc({ required this.httpClient})
      : super(InvoiceInitial()) {
    on<LoadInvoice>(_onLoadInvoice);
  }

  Future<void> _onLoadInvoice(
      LoadInvoice event,
      Emitter<InvoiceState> emit,
      ) async {
    emit(InvoiceLoading());
    try {
      final response = await httpClient.get(
        Uri.parse('${BASE_URL}purchase-orders/${event.orderId}/invoice'),headers: header
      );
      print(response.statusCode);
      print(response.body);
      print("${response.statusCode}------------------------------InvoiceLoading");

      if (response.statusCode == 200) {
        print(response.statusCode);

        print(response.body);

        final data = json.decode(response.body);
        if (data['success'] == true) {
          final invoice = Invoice.fromJson(data['data']);
          print(invoice);
          emit(InvoiceLoaded(invoice));
        } else {
          emit(InvoiceError(data['message'] ?? 'فشل في تحميل الفاتورة'));
        }
      } else {
        emit(InvoiceError('خطأ في السيرفر: ${response.statusCode}'));
      }
    } catch (e) {
      print('حدث خطأ: ${e.toString()}');
      emit(InvoiceError('حدث خطأ: ${e.toString()}'));
    }
  }

  @override
  Future<void> close() {
    httpClient.close();
    return super.close();
  }
}