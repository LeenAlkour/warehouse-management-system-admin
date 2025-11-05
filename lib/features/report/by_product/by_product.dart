import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../../core/strings/url.dart';
import '../../../core/strings/colors.dart';

class SalesReport {
  final int itemId;
  final String itemName;
  final double totalQuantity;
  final double totalValue;

  SalesReport({
    required this.itemId,
    required this.itemName,
    required this.totalQuantity,
    required this.totalValue,
  });

  factory SalesReport.fromJson(Map<String, dynamic> json) {
    return SalesReport(
      itemId: json['item_id'],
      itemName: json['item_name'],
      totalQuantity: double.parse(json['total_quantity']),
      totalValue: double.parse(json['total_value']),
    );
  }
}



// 3. أحداث BLoC
abstract class SalesReportsEvent {}

class LoadSalesReports extends SalesReportsEvent {}

// 4. حالات BLoC
abstract class SalesReportsState {}

class SalesReportsInitial extends SalesReportsState {}

class SalesReportsLoading extends SalesReportsState {}

class SalesReportsLoaded extends SalesReportsState {
  final List<SalesReport> reports;

  SalesReportsLoaded(this.reports);
}

class SalesReportsError extends SalesReportsState {
  final String message;

  SalesReportsError(this.message);
}

// 5. تنفيذ BLoC
class SalesReportsBloc extends Bloc<SalesReportsEvent, SalesReportsState> {

  SalesReportsBloc() : super(SalesReportsInitial()) {
    on<LoadSalesReports>(_onLoadSalesReports);
  }

  Future<void> _onLoadSalesReports(
      LoadSalesReports event,
      Emitter<SalesReportsState> emit,
      ) async {
    emit(SalesReportsLoading());

    try {
      final reports = await fetchSalesReports();
      emit(SalesReportsLoaded(reports));
    } catch (e) {
      emit(SalesReportsError('فشل في تحميل البيانات: ${e.toString()}'));
    }
  }
  Future<List<SalesReport>> fetchSalesReports() async {
    try {
      final response = await http.get(
        Uri.parse("${BASE_URL}reports/sales/byProduct"),
        headers: header,
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => SalesReport.fromJson(json)).toList();
      } else {
        throw Exception('فشل في جلب البيانات: ${response.statusCode}');

      }


    } catch (e) {
      throw Exception('حدث خطأ: $e');
    }
  }
}

// 6. واجهة المستخدم
class SalesReportsTable extends StatefulWidget {
  @override
  State<SalesReportsTable> createState() => _SalesReportsTableState();
}

class _SalesReportsTableState extends State<SalesReportsTable> {

  final Color textColor = Colors.black;

  final Color cardColor = Colors.white;
  @override
  void initState() {
    context.read<SalesReportsBloc>().add(LoadSalesReports());

    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SalesReportsBloc, SalesReportsState>(
      builder: (context, state) {
        if ( state is SalesReportsLoading) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(color: colorApp),
              const SizedBox(height: 16),
              const Text('جاري تحميل البيانات...',
                  style: TextStyle(fontSize: 16, color: Colors.grey)),
            ],
          );
        }
        else if (state is SalesReportsError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline, size: 64, color: Colors.red),
                SizedBox(height: 16),
                Text(
                  state.message,
                  style: TextStyle(fontSize: 16, color: Colors.red),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    context.read<SalesReportsBloc>().add(LoadSalesReports());
                  },
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    'إعادة المحاولة',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
          );
        } else if (state is SalesReportsLoaded) {
          final reports = state.reports;

          if (reports.isEmpty) {
            return Center(
              child: Text(
                'لا توجد تقارير ',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            );
          }

          return Directionality(
            textDirection: TextDirection.rtl,
            child: Padding(
              padding: const EdgeInsets.all(18.0),
              child: Container(
                decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(8),
        ),
                child: LayoutBuilder(
                  builder: (BuildContext context, BoxConstraints constraints) {
                    return SingleChildScrollView(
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
                            DataColumn(
                              label: Text('رقم المنتج'),
                              numeric: true,
                            ),
                            DataColumn(
                              label: Text('اسم المنتج'),
                            ),
                            DataColumn(
                              label: Text('الكمية المباعة'),
                              numeric: true,
                            ),
                            DataColumn(
                              label: Text('قيمة المبيعات'),
                              numeric: true,
                            ),
                            DataColumn(
                              label: Text('متوسط سعر الوحدة'),
                              numeric: true,
                            ),
                          ],
                          rows: reports.map((report) {
                            final avgPrice = report.totalValue / report.totalQuantity;

                            return DataRow(
                              cells: [
                                DataCell(
                                  Text(
                                    "${report.itemId.toString()}#",
                                  ),
                                ),
                                DataCell(Text(report.itemName)),
                                DataCell(
                                  Text(
                                    '${report.totalQuantity.toStringAsFixed(3)}',
                                  ),
                                ),
                                DataCell(
                                  Text(
                                    '${report.totalValue.toStringAsFixed(2)}',

                                  ),
                                ),
                                DataCell(
                                  Text(
                                    '${avgPrice.toStringAsFixed(2)}',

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