import 'dart:typed_data';

import 'package:bloc/bloc.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';

import '../../../../../core/strings/url.dart';
import 'download_invoice_event.dart';
import 'download_invoice_state.dart';

class DownloadFileReportBloc extends Bloc<DownloadFileReportEvent, DownloadFileReportState> {
  final http.Client httpClient;
  DownloadFileReportBloc({ required this.httpClient}) : super(DownloadFileReportInitial()) {
    on<DownloadFileReportRequested>(_onDownloadFileReportRequested);
  }

  Future<void> _onDownloadFileReportRequested(
      DownloadFileReportRequested event,
      Emitter<DownloadFileReportState> emit,
      ) async {
    emit(DownloadFileReportLoading());

    try {
      final response = await httpClient.get(
        Uri.parse('${BASE_URL}purchase-orders/${event.orderId}/pdf'),
        headers: header,
      );

      print('Response status code: ${response.statusCode}');

      if (response.statusCode == 200) {

        emit(DownloadFileReportSuccess(message: "تم التحميل بنجاح"));
      } else {
        final errorMessage = response.reasonPhrase ?? 'Unknown error occurred';
        emit(DownloadFileReportFailure(
            error: 'Failed to download report. Status code: ${response.statusCode}, Reason: $errorMessage'
        ));
      }
    } on http.ClientException catch (e) {
      print('ClientException: $e');
      emit(DownloadFileReportFailure(
          error: 'Network error: ${e.message}'
      ));
    } on FormatException catch (e) {
      print('FormatException: $e');
      emit(DownloadFileReportFailure(
          error: 'Invalid data format: ${e.message}'
      ));
    } catch (e) {
      print('Unexpected error: $e');
      emit(DownloadFileReportFailure(
          error: 'An unexpected error occurred: ${e.toString()}'
      ));
    }
  }
}