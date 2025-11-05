import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../../core/strings/url.dart';
import '../../../core/strings/colors.dart';

// 1. نموذج البيانات (Model)
class OfferReport {
  final int offerId;
  final String offerDescription;
  final double totalRevenue;
  final double totalCost;
  final double netProfit;

  OfferReport({
    required this.offerId,
    required this.offerDescription,
    required this.totalRevenue,
    required this.totalCost,
    required this.netProfit,
  });

  factory OfferReport.fromJson(Map<String, dynamic> json) {
    return OfferReport(
      offerId: json['offer_id'],
      offerDescription: json['offer_description'],
      totalRevenue: double.parse(json['total_revenue']),
      totalCost: double.parse(json['total_cost']),
      netProfit: double.parse(json['net_profit']),
    );
  }
}


abstract class OfferReportsEvent {}

class LoadOfferReports extends OfferReportsEvent {}

abstract class OfferReportsState {}

class OfferReportsInitial extends OfferReportsState {}

class OfferReportsLoading extends OfferReportsState {}

class OfferReportsLoaded extends OfferReportsState {
  final List<OfferReport> reports;

  OfferReportsLoaded(this.reports);
}

class OfferReportsError extends OfferReportsState {
  final String message;

  OfferReportsError(this.message);
}

// 5. تنفيذ BLoC
class OfferReportsBloc extends Bloc<OfferReportsEvent, OfferReportsState> {

  OfferReportsBloc() : super(OfferReportsInitial()) {
    on<LoadOfferReports>(_onLoadOfferReports);
  }

  Future<void> _onLoadOfferReports(
      LoadOfferReports event,
      Emitter<OfferReportsState> emit,
      ) async {
    emit(OfferReportsLoading());

    try {
      final reports = await fetchOfferReports();
      emit(OfferReportsLoaded(reports));
    } catch (e) {
      emit(OfferReportsError('فشل في تحميل البيانات: ${e.toString()}'));
    }
  }
  Future<List<OfferReport>> fetchOfferReports() async {
    try {
      final response = await http.get(
        Uri.parse("${BASE_URL}reports/financial/netProfitPerOffers"),
        headers: header,
      );

      print("${response.statusCode}------------------------------net_profit_per_offer");

      if (response.statusCode == 200) {
        // تحويل response.body من JSON إلى Map
        final Map<String, dynamic> responseData = json.decode(response.body);

        final bool status = responseData['status'] ?? responseData['success'] ?? false;

        if (status) {
          final List<dynamic> dataList = responseData['data'];

          return dataList.map((json) => OfferReport.fromJson(json)).toList();
        } else {
          throw Exception('فشل في جلب البيانات:');
        }
      } else {
        throw Exception('فشل في جلب البيانات: ${response.statusCode}');
      }
    } catch (e) {
      print('حدث خطأ: $e');
      throw Exception('حدث خطأ في الاتصال: $e');
    }
  }
}



class OfferReportsTable extends StatefulWidget {
  @override
  State<OfferReportsTable> createState() => _OfferReportsTableState();
}

class _OfferReportsTableState extends State<OfferReportsTable> {
  final Color primaryColor = Colors.blue;

  final Color textColor = Colors.black;

  final Color cardColor = Colors.white;
@override
  void initState() {
  context.read<OfferReportsBloc>().add(LoadOfferReports());

    // TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OfferReportsBloc, OfferReportsState>(
      builder: (context, state) {
        if (state is OfferReportsInitial || state is OfferReportsLoading) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 16),
              Text('جاري تحميل البيانات...'),
            ],
          );
        } else if (state is OfferReportsError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  state.message,
                  style: TextStyle(fontSize: 16, color: Colors.red),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    context.read<OfferReportsBloc>().add(LoadOfferReports());
                  },
                  child: Text('إعادة المحاولة'),
                ),
              ],
            ),
          );
        } else if (state is OfferReportsLoaded) {
          final reports = state.reports;

          if (reports.isEmpty) {
            return Center(
              child: const Text('لا يوجد تقارير',
                  style: TextStyle(fontSize: 16, color: Colors.grey)),
            );
          }

          return Directionality(
            textDirection: TextDirection.rtl,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: LayoutBuilder(
                  builder: (BuildContext context, BoxConstraints constraints) {
                    return SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      scrollDirection: Axis.horizontal,
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minWidth: constraints.maxWidth,
                        ),
                        child: DataTable(
                          headingRowColor: MaterialStateColor.resolveWith(
                                (_) =>  colorApp.withOpacity(0.1),
                          ),
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
                          headingTextStyle: const TextStyle(

                            fontSize: 16,

                          ),
                          dataRowColor: MaterialStateColor.resolveWith((states) {
                            return states.contains(MaterialState.selected)
                                ?  colorApp.withOpacity(0.1)
                                : Colors.white;
                          }),
                          dataTextStyle: const TextStyle(fontSize: 14, color: Colors.black87),
                          columnSpacing: 24,
                          horizontalMargin: 16,
                          columns: [
                            DataColumn(label: Text('رقم المنتج')),
                            DataColumn(label: Text('اسم المنتج')),
                            DataColumn(label: Text('إجمالي الإيرادات')),
                            DataColumn(label: Text('إجمالي التكلفة')),
                            DataColumn(label: Text('صافي الربح')),
                            DataColumn(label: Text('نسبة الربحية')),
                          ],
                          rows: reports.map((report) {
                            final profitMargin = (report.netProfit / report.totalRevenue) * 100;

                            return DataRow(
                              cells: [
                                DataCell(Text("${report.offerId.toString()}#")),
                                DataCell(Text(report.offerDescription)),
                                DataCell(Text('${report.totalRevenue.toStringAsFixed(2)}')),
                                DataCell(Text('${report.totalCost.toStringAsFixed(2)} ')),
                                DataCell(
                                  Text(
                                    '${report.netProfit.toStringAsFixed(2)}',
                                    style: TextStyle(
                                      color: report.netProfit > 0 ? Colors.green : Colors.red,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                DataCell(
                                  Text(
                                    '${profitMargin.toStringAsFixed(2)}%',
                                    style: TextStyle(
                                      color: profitMargin > 0 ? Colors.green : Colors.red,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            );
                          }).toList(),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          );
        } else {
          return Center(child: Text('حالة غير معروفة'));
        }
      },
    );
  }
}