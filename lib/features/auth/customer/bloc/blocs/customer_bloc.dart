// blocs/report/report_bloc.dart
import 'dart:convert';
import 'package:admin/core/strings/url.dart';
import 'package:bloc/bloc.dart';
import 'package:http/http.dart' as http;
import 'package:equatable/equatable.dart';
import 'customer_state.dart';
import 'customer_event.dart';
import '../../customer_model.dart';

class ReportBloc extends Bloc<ReportEvent, ReportState> {
  ReportBloc() : super(ReportInitial()) {
    on<FetchReportCustomers>(_onFetchReportCustomers);
    on<SelectReportCustomer>(_onSelectReportCustomer);
    on<FilterReportCustomers>(_onFilterReportCustomers);
  }

  Future<void> _onFetchReportCustomers(
    FetchReportCustomers event,
    Emitter<ReportState> emit,
  ) async {
    emit(ReportLoading());

    try {
      final response = await http.get(
        Uri.parse("${BASE_URL}customers"),
        headers: header,
      );

      if (response.statusCode == 200) {
        print("${response.statusCode}------------------------------customers");
        print("${response.body}------------------------------customers");

        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> customersJson = data['customers'];

        final List<ReportCustomer> customers = customersJson
            .map((json) => ReportCustomer.fromJson(json))
            .toList();

        emit(ReportLoaded(reportCustomers: customers));
      } else {
        emit(ReportError('Failed to load report customers'));
      }
    } catch (e) {
      emit(ReportError('Error: $e'));
    }
  }

  void _onSelectReportCustomer(
    SelectReportCustomer event,
    Emitter<ReportState> emit,
  ) {
    if (state is ReportLoaded) {
      final currentState = state as ReportLoaded;
      emit(
        ReportCustomerSelected(
          reportCustomers: currentState.reportCustomers,
          selectedReportCustomer: event.reportCustomer,
        ),
      );
    }
  }

  void _onFilterReportCustomers(
    FilterReportCustomers event,
    Emitter<ReportState> emit,
  ) {
    if (state is ReportLoaded) {
      final currentState = state as ReportLoaded;
      List<ReportCustomer> filteredCustomers = currentState.reportCustomers;

      // تطبيق الفلتر حسب النشاط
      if (event.filterActiveOnly) {
        filteredCustomers = filteredCustomers
            .where((customer) => customer.user.isActive == 1)
            .toList();
      }

      // تطبيق الفلتر حسب النقاط
      if (event.minPoints != null) {
        filteredCustomers = filteredCustomers
            .where((customer) => customer.points >= event.minPoints!)
            .toList();
      }

      emit(
        ReportFiltered(
          reportCustomers: filteredCustomers,
          originalCustomers: currentState.reportCustomers,
        ),
      );
    }
  }
}
