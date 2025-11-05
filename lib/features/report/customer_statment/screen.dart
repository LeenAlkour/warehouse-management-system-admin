

import 'package:admin/features/report/customer_statment/state.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/strings/colors.dart';
import '../../auth/customer/customer_model.dart';
import '../../auth/customer/presentation/customer_dropdown.dart';
import 'bloc.dart';
import 'event.dart';

class CustomerOrdersTable extends StatefulWidget {

  const CustomerOrdersTable({super.key});

  @override
  State<CustomerOrdersTable> createState() => _CustomerOrdersTableState();
}

class _CustomerOrdersTableState extends State<CustomerOrdersTable> {
  final Color primaryColor = Colors.blue;

  final Color textColor = Colors.black;

  final Color cardColor = Colors.white;
@override
  void initState() {
  context.read<CustomerOrdersBloc>().add(LoadCustomerOrders(id: 1));


  // TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CustomerOrdersBloc, CustomerOrdersState>(
      builder: (context, state) {
        if (state is CustomerOrdersInitial || state is CustomerOrdersLoading) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 16),
                Text('جاري التحميل  ...'),
              ],
            ),
          );
        } else if (state is CustomerOrdersError) {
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
                    context.read<CustomerOrdersBloc>().add(LoadCustomerOrders(id: 1));
                  },
                  child: Text('إعادة المحاولة'),
                ),
              ],
            ),
          );
        } else if (state is CustomerOrdersLoaded) {
          final orders = state.orders;



          return Column(
            children: [
              Container( width: 800,height: 60,
                child: ReportCustomerDropdown(
                  onReportCustomerSelected: (ReportCustomer? customer) {
                    if (customer != null) {
                      context.read<CustomerOrdersBloc>().add(LoadCustomerOrders(id: customer.id   ));




                    }
                  },
                  showCustomerDetails: false,
                ),
              ),
              orders.isEmpty?Center(
                child: Text(
                'لا توجد طلبات',
                style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
                ):Directionality(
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
                                DataColumn(label: Text('رقم العميل')),
                                DataColumn(label: Text('اسم العميل')),
                                DataColumn(label: Text('رقم الطلب')),
                                DataColumn(label: Text('طريقة الدفع')),
                                DataColumn(label: Text('إجمالي الطلب')),
                                DataColumn(label: Text('المدفوع')),
                                DataColumn(label: Text('المتبقي')),
                                DataColumn(label: Text('الحالة')),
                              ],
                              rows: orders.map((order) {
                                final isPaid = order.remainingBalance == 0;

                                return DataRow(
                                  cells: [
                                    DataCell(Text(order.customerId.toString())),
                                    DataCell(Text(order.customerName)),
                                    DataCell(Text(order.orderId.toString())),
                                    DataCell(Text(
                                      order.paymentType == 'cash' ? 'نقدي' : 'تقسيط',
                                    )),
                                    DataCell(Text('${order.orderTotal.toStringAsFixed(2)} ')),
                                    DataCell(Text('${order.totalInstallmentsPaid.toStringAsFixed(2)} ')),
                                    DataCell(Text('${order.remainingBalance.toStringAsFixed(2)} ')),
                                    DataCell(
                                      Container(
                                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: isPaid ? Colors.green[100] : Colors.orange[100],
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Text(
                                          isPaid ? 'مسدد' : 'غير مسدد',
                                          style: TextStyle(
                                            color: isPaid ? Colors.green[800] : Colors.orange[800],
                                            fontWeight: FontWeight.bold,
                                          ),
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
              ),
            ],
          );
        } else {
          return Center(child: Text('حالة غير معروفة'));
        }
      },
    );
  }
}