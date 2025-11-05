import 'package:admin/features/inventory/bloc/list_reports_bloc/inventory_report_event.dart';
import 'package:admin/features/inventory/bloc/list_reports_bloc/inventory_report_state.dart';
import 'package:admin/features/inventory/widget/status_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/strings/colors.dart';
import 'new_inventory_request_screen.dart';
import 'stocktake_detail_page.dart';
import '../bloc/list_reports_bloc/inventory_report_bloc.dart';
import '../model/inventory_report_model.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  @override
  void initState() {
    context.read<InventoryReportBloc>().add(LoadInventoryReportEvent());

    super.initState();
  }
String status='';
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          actions: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: IconButton(
                onPressed: () {
                  showNewInventoryRequestDialog(context);
                },
                icon: Icon(Icons.add, color: colorApp, size: 30),
              ),
            ),
            PopupMenuButton(
              icon: Icon(Icons.filter_list, color: colorApp, size: 30),
              itemBuilder: (context) => [
                PopupMenuItem(
                  child: Text("الكل"),
                  onTap: () {
                    status="الكل";
                    context.read<InventoryReportBloc>().add(
                      LoadInventoryReportEvent(),
                    );
                  },
                ),
                PopupMenuItem(
                  child: Text("مكتملة"),
                  onTap: () {
                    status="مكتملة";
                    context.read<InventoryReportBloc>().add(
                      LoadInventoryReportEvent(status: "completed"),
                    );
                  },
                ),
                PopupMenuItem(
                  child: Text("قيد التنفيذ"),
                  onTap: () {
                    status="قيد التنفيذ";

                    context.read<InventoryReportBloc>().add(
                      LoadInventoryReportEvent(status: "in_progress"),
                    );
                  },
                ),
                PopupMenuItem(
                  child: Text("ملغاه"),
                  onTap: () {
                    status="ملغاه";

                    context.read<InventoryReportBloc>().add(
                      LoadInventoryReportEvent(status: "cancelled"),
                    );
                  },
                ),
                PopupMenuItem(
                  child: Text("في انتظار التنفيذ"),
                  onTap: () {
                    status="في انتظار التنفيذ";

                    context.read<InventoryReportBloc>().add(
                      LoadInventoryReportEvent(status: "pending"),
                    );
                  },
                ),
              ],
            ),

          ],
          title: Text('تقارير الجرد', style: TextStyle(fontSize: 20)),
          iconTheme: IconThemeData(color: Colors.white),
        ),
        body: BlocBuilder<InventoryReportBloc, InventoryReportState>(
          builder: (context, state) {
            if (state is LoadingInventoryReportState) {
              return Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    const Color(0xFF007E8D),
                  ),
                ),
              );
            } else if (state is ErrorInventoryReportState) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, color: Colors.red, size: 50),
                    SizedBox(height: 16),
                    Text(
                      'حدث خطأ: ${state.message}',
                      style: TextStyle(fontSize: 18, color: Colors.red),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 16),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF007E8D),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () {
                        context.read<InventoryReportBloc>().add(
                          LoadInventoryReportEvent(),
                        );
                      },
                      child: Text(
                        'إعادة المحاولة',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              );
            } else if (state is LoadedInventoryReportState) {
              if (state.reports.isEmpty) {
                return Center(child: Text("لا يوجد تقارير $status"));
              } else {
                return ReportsList(reports: state.reports);
              }
            }
            return Center(
              child: Text(
                'لا توجد بيانات متاحة',
                style: TextStyle(fontSize: 18),
              ),
            );
          },
        ),
      ),
    );
  }
}

class ReportsList extends StatelessWidget {
  final List<InventoryModel> reports;

  const ReportsList({required this.reports, Key? key}) : super(key: key);

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }

  String _getStatusName(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
        return 'مكتمل';
      case 'pending':
        return 'في انتظار التنفيذ';
      case 'in_progress':
        return 'قيد التنفيذ';
      case 'cancelled':
        return 'ملغى';
      default:
        return 'غير معروف';
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.all(16),
      itemCount: reports.length,
      separatorBuilder: (context, index) => SizedBox(height: 8),
      itemBuilder: (context, index) {
        final report = reports[index];
        return GestureDetector(
          onTap: () {
            showStocktakeDetailsDialog(context, report.id!);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'التقرير #${report.id}',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF007E8D),
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(
                              width: 3,
                              color: getInventoryStatusColor(report.status!),
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              _getStatusName(report.status!),
                              style: TextStyle(
                                color: Colors.black87,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    _buildInfoRow(
                      Icons.category_outlined,
                      'النوع : ',
                      report.type == "scheduled" ? "مجدول" : "فوري",
                    ),
                    SizedBox(height: 8),
                    _buildInfoRow(
                      Icons.calendar_today,
                      ' طلب في :',
                      _formatDate(report.requestedAt!),
                    ),
                    if (report.completedAt != null) ...[
                      SizedBox(height: 8),
                      _buildInfoRow(
                        Icons.done_all,
                        'أكمل في : ',
                        _formatDate(report.completedAt!),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: const Color(0xFF007E8D)),
        SizedBox(width: 8),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: TextStyle(color: Colors.black87, fontSize: 14),
              children: [
                TextSpan(
                  text: '$label ',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                TextSpan(text: value),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
