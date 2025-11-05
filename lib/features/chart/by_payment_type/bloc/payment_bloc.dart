import 'dart:convert';

import 'package:admin/core/strings/url.dart';
import 'package:admin/features/chart/by_payment_type/bloc/payment_event.dart';
import 'package:admin/features/chart/by_payment_type/payment_model.dart';
import 'package:admin/features/chart/by_payment_type/bloc/payment_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;


class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  PaymentBloc() : super(PaymentInitial()) {
    on<LoadPaymentData>(_onLoadPaymentData);
  }

  Future<void> _onLoadPaymentData(
      LoadPaymentData event,
      Emitter<PaymentState> emit,
      ) async {
    emit(PaymentLoading());
    try {
      final paymentData = await fetchPaymentData();
      emit(PaymentLoaded(paymentData: paymentData));
    } catch (e) {
      emit(PaymentError(message: e.toString()));
    }
  }
  Future<List<PaymentData>> fetchPaymentData() async {
    try {
      final response = await http.get(
        Uri.parse('${BASE_URL}reports/sales/by_payment_type'),
        headers: header,
      );

      print("+++++++++++++++++++++++++++++++++${response.statusCode}");
      print("+++++++++++++++++++++++++++++++++${response.body}");

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);

        final paymentResponse = PaymentResponse.fromJson(jsonResponse);

        if (paymentResponse.success) {
          return paymentResponse.data ?? [];
        } else {
          throw Exception('API returned unsuccessful response');
        }
      } else {
        throw Exception('Failed to load payment data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching payment data: $e');
    }
  }}