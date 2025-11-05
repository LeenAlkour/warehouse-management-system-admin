import 'package:admin/core/strings/colors.dart';
import 'package:admin/features/purchase/domain/entities/pending_order_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' as intl;
import '../../data/models/Invoice_model.dart';
import '../../domain/entities/completed_order_entity.dart';

import '../bloc/completed/completed_orders_bloc.dart';
import '../bloc/downloadInvoice/download_invoice_bloc.dart';
import '../bloc/downloadInvoice/download_invoice_event.dart';
import '../bloc/downloadInvoice/download_report_screen.dart';
import '../bloc/invoice/invoice_bloc.dart';
import '../bloc/invoice/invoice_event.dart';
import '../bloc/invoice/invoice_state.dart';
import '../bloc/pending/pending_orders_bloc.dart';

class OrdersDashboard extends StatefulWidget {
  const OrdersDashboard({super.key});

  @override
  State<OrdersDashboard> createState() => _OrdersDashboardState();
}

class _OrdersDashboardState extends State<OrdersDashboard> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    context.read<PendingOrdersBloc>().add(LoadPendingOrders());
    context.read<CompletedOrdersBloc>().add(LoadCompletedOrders());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildHeader(context),
            const SizedBox(height: 20),
            _buildTabBar(),
            const SizedBox(height: 20),
            Expanded(child: _buildOrderList()),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<PendingOrdersBloc, PendingOrdersState>(
          listener: (context, state) {
            if (state is PendingOrdersError) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
        ),
        BlocListener<CompletedOrdersBloc, CompletedOrdersState>(
          listener: (context, state) {
            if (state is CompletedOrdersError) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
        ),
      ],
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: BlocBuilder<PendingOrdersBloc, PendingOrdersState>(
          builder: (context, pendingState) {
            return BlocBuilder<CompletedOrdersBloc, CompletedOrdersState>(
              builder: (context, completedState) {
                int pendingCount = 0;
                int completedCount = 0;

                if (pendingState is PendingOrdersLoaded) {
                  pendingCount = pendingState.orders.length;
                }

                if (completedState is CompletedOrdersLoaded) {
                  completedCount = completedState.orders.length;
                }

                return Row(
                  children: [
                    Expanded(
                      child: _buildStatCard(
                        'طلبات معلقة',
                        pendingCount.toString(),
                        Colors.orange,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _buildStatCard(
                        'طلبات مكتملة',
                        completedCount.toString(),
                        Colors.green,
                      ),
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(title, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(50),
      ),
      padding: const EdgeInsets.all(4),
      child: Row(
        children: [
          Expanded(
            child: InkWell(
              onTap: () => setState(() => _currentIndex = 0),
              borderRadius: BorderRadius.circular(50),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: _currentIndex == 0
                      ? Theme.of(context).primaryColor
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Center(
                  child: Text(
                    'الطلبيات المعلقة',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: _currentIndex == 0
                          ? Colors.white
                          : Colors.grey[700],
                    ),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: InkWell(
              onTap: () => setState(() => _currentIndex = 1),
              borderRadius: BorderRadius.circular(50),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: _currentIndex == 1
                      ? Theme.of(context).primaryColor
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Center(
                  child: Text(
                    'الطلبيات المكتملة',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: _currentIndex == 1
                          ? Colors.white
                          : Colors.grey[700],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderList() {
    if (_currentIndex == 0) {
      return BlocBuilder<PendingOrdersBloc, PendingOrdersState>(
        builder: (context, state) {
          if (state is PendingOrdersLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is PendingOrdersLoaded) {
            if (state.orders.isEmpty) {
              return const Center(child: Text('لا توجد طلبيات معلقة'));
            }
            return ListView.builder(
              itemCount: state.orders.length,
              itemBuilder: (context, index) {
                return _buildOrderCard(state.orders[index]);
              },
            );
          } else if (state is PendingOrdersError) {
            return Center(child: Text(state.message));
          } else {
            return const Center(child: Text('لا توجد بيانات'));
          }
        },
      );
    }
    else {
      return BlocBuilder<CompletedOrdersBloc, CompletedOrdersState>(
        builder: (context, state) {
          if (state is CompletedOrdersLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is CompletedOrdersLoaded) {
            if (state.orders.isEmpty) {
              return const Center(child: Text('لا توجد طلبيات مكتملة'));
            }
            return ListView.builder(
              itemCount: state.orders.length,
              itemBuilder: (context, index) {
                return _buildOrderCard(state.orders[index]);
              },
            );
          } else if (state is CompletedOrdersError) {
            return Center(child: Text(state.message));
          } else {
            return const Center(child: Text('لا توجد بيانات'));
          }
        },
      );
    }
  }

  Widget _buildOrderCard(dynamic order) {
    final isPending = order is PendingOrderEntity;
    final dateFormat = intl.DateFormat('yyyy-MM-dd');

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Card(
        elevation: 4,
        margin: const EdgeInsets.only(bottom: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: ExpansionTile(
          leading: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: colorApp.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              isPending ? Icons.pending_actions : Icons.check_circle,
              color:colorApp,
            ),
          ),
          title:

               Text(
                  order.poNumber!,

                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
          subtitle: Text(
            isPending
                ? order.supplier?.name ?? 'غير محدد'
                : order.supplier?.name ?? 'غير محدد',
            style: TextStyle(color: Colors.grey[600]),
          ),
          trailing: Text(
            '${isPending ? order.totalAmount ?? 0 : order.totalAmount ?? 0} ',
            style:  TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: colorApp,
            ),
          ),
          children: [
            Padding(
              padding: const EdgeInsets.all(26.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildInfoRow(
                    'رقم الطلبية',
                    isPending
                        ? order.id?.toString() ?? 'غير محدد'
                        : order.orderId?.toString() ?? 'غير محدد',
                  ),
                  _buildInfoRow('المورد', order.supplier?.name ?? 'غير محدد'),
                  _buildInfoRow(
                    'تاريخ الطلبية',
                    order.orderDate != null
                        ? dateFormat.format(
                            isPending
                                ? order.orderDate!
                                : DateTime.parse(order.orderDate!),
                          )
                        : 'غير محدد',
                  ),

                  if (isPending) ...[
                    _buildInfoRow(
                      'تاريخ التسليم المتوقع',
                      order.expectedDeliveryDate != null
                          ? dateFormat.format(order.expectedDeliveryDate!)
                          : 'غير محدد',
                    ),
                    _buildInfoRow(
                      'السعر الاجمالي',
                      order.totalAmount!.toString(),
                    ),
                    _buildInfoRow(
                      'حالة الإيصال',
                      order.receiptStatus=="pending"?"معلق":"مكتمل" ?? 'غير محدد',
                    ),
                    if (order.orderNotes != null)
                      _buildInfoRow('ملاحظات الطلبية', order.orderNotes!),
                  ] else ...[
                    _buildInfoRow(
                      'رقم الإيصال',
                      order.receiptNumber ?? 'غير محدد',
                    ),
                    _buildInfoRow(
                      'تاريخ الإيصال',
                      order.receiptDate != null
                          ? dateFormat.format(DateTime.parse(order.receiptDate!))
                          : 'غير محدد',
                    ),
                    _buildInfoRow('الحالة', order.status=='pending' ?"معلق":"مكتمل" ),
                    _buildInfoRow(
                      'عدد الأصناف',
                      order.totalItems?.toString() ?? '0',
                    ),
                    _buildInfoRow('المبلغ الإجمالي', order.totalAmount!.toString()),

                    TextButton(
                      onPressed: () {

                        _showInvoiceDialog(context, order.orderId);
                      },
                      child: Text("عرض الفاتورة"),              ),
                  ],

                  const SizedBox(height: 14),


                  if (isPending && order.purchaseItems != null)
                    _buildPurchaseItems(order.purchaseItems!)

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItemDetail(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildPurchaseItems(List<dynamic> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text("الأصناف المطلوبة"),
        const SizedBox(height: 14),

        Container(

          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(children: [ Container(
            padding: const EdgeInsets.symmetric(
              vertical: 8,
              horizontal: 12,
            ),
            decoration: BoxDecoration(
              color: colorApp.withOpacity(0.1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
            ),
            child: const Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Text(
                    '   ',
                    textAlign: TextAlign.center,
                  ),
                ),Expanded(
                  flex: 2,
                  child: Text(
                    'اسم',
                    textAlign: TextAlign.center,
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    'الوصف',
                    textAlign: TextAlign.center,
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    'الكود',
                    textAlign: TextAlign.center,
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    'الوحدة',
                    textAlign: TextAlign.center,
                  ),
                ),Expanded(
                  flex: 2,
                  child: Text(
                    'الكمية',
                    textAlign: TextAlign.center,
                  ),
                ),Expanded(
                  flex: 2,
                  child: Text(
                    'السعر',
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ), ...items.map((item) {
            return  Container(
              padding: const EdgeInsets.symmetric(
                vertical: 8,
                horizontal: 12,
              ),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: Colors.grey.shade300,
                  ),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: Text(
                      "#${item.item.id.toString()}",
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      item.item.name.toString(),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      item.item.description,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      item.item.code,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      item.unit.name,
                      textAlign: TextAlign.center,
                    ),
                  ), Expanded(
                    flex: 2,
                    child: Text(
                      item.quantity.toString(),
                      textAlign: TextAlign.center,
                    ),
                  ), Expanded(
                    flex: 2,
                    child: Text(
                      item.price.toString(),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            );
            // return Builder(
            //     builder: (context) {
            //       return Column(
            //         mainAxisAlignment: MainAxisAlignment.start,
            //         crossAxisAlignment: CrossAxisAlignment.start,
            //         children: [
            //           Text(
            //             item.item.name,
            //             style: const TextStyle(fontWeight: FontWeight.bold),
            //           ),
            //           const SizedBox(height: 6),
            //           Row(
            //             children: [
            //               _buildItemDetail('الكمية', item.quantity.toString()),
            //               const SizedBox(width: 20),
            //               _buildItemDetail('السعر', item.price.toString()),
            //               const SizedBox(width: 20),
            //               _buildItemDetail('الوحدة', item.unit.name),
            //             ],
            //           ),
            //           const SizedBox(height: 6),
            //           if (item.item.description != null)
            //             Text(
            //               'وصف: ${item.item.description}',
            //               style: TextStyle(color: Colors.grey[600]),
            //             ),
            //           Text(
            //             'الكود: ${item.item.code}',
            //             style: TextStyle(color: Colors.grey[600]),
            //           ),
            //           const SizedBox(height: 16), // مسافة بين العناصر
            //         ],
            //       );
            //     }
            // );
          }).toList(),],),
        ),
      ],
    );

  }

  Widget _buildSummaryItems(CompletedOrderEntity order) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        children: [
          _buildSummaryRow('إجمالي الأصناف', order.totalItems.toString()),
          _buildSummaryRow('المبلغ الإجمالي', '${order.totalAmount}'),
          _buildSummaryRow('الحالة', order.status.toString()=='pending' ?"معلق":"مكتمل"),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

Future<void> _showInvoiceDialog(BuildContext context, int orderId) async {

  context.read<InvoiceBloc>().add(LoadInvoice(orderId));

  showDialog(
    context: context,
    builder: (context) {
      return BlocBuilder<InvoiceBloc, InvoiceState>(
        builder: (context, state) {
          if (state is InvoiceLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is InvoiceLoaded) {
            return _buildInvoiceDialog(context, state.invoice,orderId);
          } else if (state is InvoiceError) {
            return AlertDialog(
              title: const Text('خطأ'),
              content: Text(state.message),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('حسناً'),
                ),
              ],
            );
          } else {
            return AlertDialog(
              title: const Text('فاتورة الطلبية'),
              content: const Text('جاري تحميل بيانات الفاتورة...'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('إغلاق'),
                ),
              ],
            );
          }
        },
      );
    },
  );
}

Widget _buildInvoiceDialog(BuildContext context, Invoice invoice ,int orderId) {
  return Dialog(
    insetPadding: const EdgeInsets.symmetric(horizontal: 400),
    child: SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Directionality(textDirection: TextDirection.rtl,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildInvoiceHeader(invoice.header,orderId,context),
              const SizedBox(height: 20),
             if(invoice.supplier!=null) _buildSupplierInfo(invoice.supplier),
              const SizedBox(height: 20),
              _buildOrderInfo(invoice.order),
              const SizedBox(height: 20),
              _buildInvoiceItemsTable(invoice.items),
              const SizedBox(height: 20),
              _buildInvoiceSummary(invoice.summary),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('إغلاق'),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

Widget _buildInvoiceHeader(InvoiceHeader header,int orderId,BuildContext context) {
  return Column(
    children: [
      Text(
        header.title,
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: colorApp,
        ),
      ),
      const SizedBox(height: 8),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [
          Text(
            'رقم الفاتورة: ${header.invoiceNumber}',
            style: const TextStyle(fontSize: 16),
          ),
          Text(
            'تاريخ الإصدار: ${header.issueDate}',
            style: const TextStyle(fontSize: 16),
          ),
          Text(
            'تاريخ الاستحقاق: ${header.dueDate}',
            style: const TextStyle(fontSize: 16),
          ),
          IconButton(onPressed: (){ context.read<DownloadFileReportBloc>().add(
            DownloadFileReportRequested(
              orderId: orderId,
            ),
          );}, icon: Icon(Icons.download))
          // DownloadReportButton(orderId: orderId
          // ),
        ],
      ),
    ],
  );
}

Widget _buildSupplierInfo(SupplierDetails supplier) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'بيانات المورد',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 8),
        Text('الاسم: ${supplier.name}'),
        Text('العنوان: ${supplier.address}'),
        Text('الهاتف: ${supplier.phone}'),
        Text('البريد الإلكتروني: ${supplier.email}'),
      ],
    ),
  );
}

Widget _buildOrderInfo(OrderDetails order) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'بيانات الطلبية',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 8),
        Text('الحالة: ${order.status=='pending' ?"معلق":"مكتمل"}'),
        Text('ملاحظات: ${order.invoiceDetails}'),
      ],
    ),
  );
}

Widget _buildInvoiceItemsTable(List<InvoiceItem> items) {
  return Container(
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Column(
      children: [
        // Header
        Container(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          decoration: BoxDecoration(
            color: const Color(0xFF007E8D).withOpacity(0.1),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
          child: const Row(
            children: [
              Expanded(flex: 1, child: Text('', textAlign: TextAlign.center)),
              Expanded(
                flex: 2,
                child: Text('الكود', textAlign: TextAlign.center),
              ),
              Expanded(
                flex: 3,
                child: Text('الصنف', textAlign: TextAlign.center),
              ),
              Expanded(
                flex: 2,
                child: Text('الكمية', textAlign: TextAlign.center),
              ),
              Expanded(
                flex: 2,
                child: Text('الوحدة', textAlign: TextAlign.center),
              ),
              Expanded(
                flex: 2,
                child: Text('السعر', textAlign: TextAlign.center),
              ),
              Expanded(
                flex: 2,
                child: Text('الإجمالي', textAlign: TextAlign.center),
              ),
            ],
          ),
        ),
        // Items
        ...items
            .map(
              (item) => Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 12,
                ),
                decoration: BoxDecoration(
                  border: Border(top: BorderSide(color: Colors.grey.shade300)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: Text(
                        item.number.toString(),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(item.itemCode, textAlign: TextAlign.center),
                    ),
                    Expanded(
                      flex: 3,
                      child: Text(item.itemName, textAlign: TextAlign.center),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        item.quantity.toString(),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(item.unitName, textAlign: TextAlign.center),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        item.unitPrice.toStringAsFixed(2),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        item.totalPrice.toStringAsFixed(2),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
            )
            .toList(),
      ],
    ),
  );
}

Widget _buildInvoiceSummary(InvoiceSummary summary) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Column(
      children: [
        _buildSummaryRow('عدد الأصناف', summary.totalItemsCount.toString()),
        _buildSummaryRow(
          'المبلغ الإجمالي',
          summary.grandTotal.toStringAsFixed(2),
        ),
        _buildSummaryRow('الضريبة', summary.totalItemsCount.toStringAsFixed(2)),
        Divider(color: Colors.grey.shade400),
        _buildSummaryRow(
          'المبلغ النهائي',
          summary.grandTotal.toStringAsFixed(2),
          isBold: true,
          textColor:  colorApp,
        ),
      ],
    ),
  );
}

Widget _buildSummaryRow(
  String label,
  String value, {
  bool isBold = false,
  Color? textColor,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: textColor,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: textColor,
          ),
        ),
      ],
    ),
  );
}

Widget _buildInfoRow(String title, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 120,
          child: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(value ?? "", style: TextStyle(color: Colors.grey[700])),
        ),
      ],
    ),
  );
}
