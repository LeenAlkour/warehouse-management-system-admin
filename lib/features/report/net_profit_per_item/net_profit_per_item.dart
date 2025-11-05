import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../../core/strings/url.dart';
import '../../../core/strings/colors.dart' show colorApp;

// 1. نموذج البيانات (Model)
class ProductReport {
  final int itemId;
  final String itemName;
  final double totalRevenue;
  final double totalCost;
  final double netProfit;

  ProductReport({
    required this.itemId,
    required this.itemName,
    required this.totalRevenue,
    required this.totalCost,
    required this.netProfit,
  });

  factory ProductReport.fromJson(Map<String, dynamic> json) {
    return ProductReport(
      itemId: json['item_id'] ?? json['offer_id'] ?? 0, // دعم لكلا المفتاحين
      itemName: json['item_name'] ?? json['offer_description'] ?? '', // دعم لكلا المفتاحين
      totalRevenue: double.parse((json['total_revenue'] ?? '0').toString()),
      totalCost: double.parse((json['total_cost'] ?? '0').toString()),
      netProfit: double.parse((json['net_profit'] ?? '0').toString()),
    );
  }
}

// 2. مستودع البيانات (Repository)


// 3. أحداث BLoC
abstract class ProductReportsEvent {}

class LoadProductReports extends ProductReportsEvent {}

// 4. حالات BLoC
abstract class ProductReportsState {}

class ProductReportsInitial extends ProductReportsState {}

class ProductReportsLoading extends ProductReportsState {}

class ProductReportsLoaded extends ProductReportsState {
  final List<ProductReport> reports;

  ProductReportsLoaded(this.reports);
}

class ProductReportsError extends ProductReportsState {
  final String message;

  ProductReportsError(this.message);
}

// 5. تنفيذ BLoC
class ProductReportsBloc extends Bloc<ProductReportsEvent, ProductReportsState> {

  ProductReportsBloc() : super(ProductReportsInitial()) {
    on<LoadProductReports>(_onLoadProductReports);
  }

  Future<void> _onLoadProductReports(
      LoadProductReports event,
      Emitter<ProductReportsState> emit,
      ) async {
    emit(ProductReportsLoading());

    try {
      final reports = await fetchProductReports();
      emit(ProductReportsLoaded(reports));
    } catch (e) {
      emit(ProductReportsError('فشل في تحميل البيانات: ${e.toString()}'));
    }
  }
  Future<List<ProductReport>> fetchProductReports() async {
    try {
      final response = await http.get(
        Uri.parse("${BASE_URL}reports/financial/netProfitPerItem"),
        headers: header,
      );

      print("${response.statusCode}------------------------------net_profit_per_item");

      if (response.statusCode == 200) {
        // تحويل response.body من JSON إلى Map
        final Map<String, dynamic> responseData = json.decode(response.body);

        // التحقق من وجود مفتاح 'status' أو 'success'
        final bool status = responseData['status'] ?? responseData['success'] ?? false;

        if (status) {
          // استخراج القائمة من المفتاح 'data'
          final List<dynamic> dataList = responseData['data'];

          // تحويل كل عنصر في القائمة إلى كائن ProductReport
          return dataList.map((json) => ProductReport.fromJson(json)).toList();
        } else {
          throw Exception('فشل في جلب البيانات: الاستجابة غير ناجحة');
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

class ProductReportsTable extends StatefulWidget {
  @override
  State<ProductReportsTable> createState() => _ProductReportsTableState();
}

class _ProductReportsTableState extends State<ProductReportsTable> {
  final Color primaryColor = Colors.blue;
  final Color textColor = Colors.black;
  final Color cardColor = Colors.white;

  @override
  void initState() {
    super.initState();
    // بدء تحميل البيانات عند تهيئة الواجهة
    context.read<ProductReportsBloc>().add(LoadProductReports());

  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductReportsBloc, ProductReportsState>(
      builder: (context, state) {
        if (state is ProductReportsInitial || state is ProductReportsLoading) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 16),
                Text('جاري تحميل البيانات...'),
              ],
            ),
          );
        } else if (state is ProductReportsError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error, size: 48, color: Colors.red),
                SizedBox(height: 16),
                Text(
                  state.message,
                  style: TextStyle(fontSize: 16, color: Colors.red),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    context.read<ProductReportsBloc>().add(LoadProductReports());
                  },
                  child: Text('إعادة المحاولة'),
                ),
              ],
            ),
          );
        } else if (state is ProductReportsLoaded) {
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
                            final profitMargin = report.totalRevenue > 0
                                ? (report.netProfit / report.totalRevenue) * 100
                                : 0;

                            return DataRow(
                              cells: [
                                DataCell(Text("${report.itemId.toString()}#")),
                                DataCell(Text(report.itemName)),
                                DataCell(Text('${report.totalRevenue.toStringAsFixed(2)}')),
                                DataCell(Text('${report.totalCost.toStringAsFixed(2)}')),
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