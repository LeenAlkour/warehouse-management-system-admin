import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../../../../core/strings/colors.dart';
import '../../../purchase/domain/repositories/order_repository.dart';
import 'bloc/order_bloc.dart';
import 'bloc/order_event.dart';
import 'bloc/order_state.dart';
import 'order_model.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  final Color backgroundColor = const Color(0xFFf8f9fa);
  final Color cardColor = Colors.white;
  final Color textColor = const Color(0xFF2c3e50);

  // تحكم في التمرير الأفقي
  final ScrollController _horizontalScrollController = ScrollController();

  @override
  void initState() {
    context.read<OrderBloc>().add(FetchOrdersEvent());
    super.initState();
  }

  @override
  void dispose() {
    _horizontalScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: BlocBuilder<OrderBloc, OrderState>(
            builder: (context, state) {
              if (state is OrderLoading) {
                return _buildLoadingState();
              } else if (state is OrderError) {
                return _buildErrorState(state.message, context);
              } else if (state is OrderLoaded) {
                return _buildLoadedState(state, context);
              }
              return _buildInitialState(context);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(color: colorApp),
          const SizedBox(height: 16),
          const Text('جاري تحميل الطلبات...',
              style: TextStyle(fontSize: 16, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildErrorState(String message, BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
          const SizedBox(height: 16),
          const Text('حدث خطأ',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(message,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: Colors.grey)),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              context.read<OrderBloc>().add(FetchOrdersEvent());
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: colorApp,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text('إعادة المحاولة'),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadedState(OrderLoaded state, BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<OrderBloc>().add(FetchOrdersEvent());
      },
      color: colorApp,
      child: OrdersList(
        orders: state.orderResponse.data,
        primaryColor: colorApp,
        cardColor: cardColor,
        textColor: textColor,
        currentFilter: state.currentFilter,
        horizontalScrollController: _horizontalScrollController,
      ),
    );
  }

  Widget _buildInitialState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_cart, size: 64, color: colorApp),
          const SizedBox(height: 16),
          const Text('لا توجد بيانات',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: () {
              context.read<OrderBloc>().add(FetchOrdersEvent());
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: colorApp,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text('تحميل الطلبات'),
          ),
        ],
      ),
    );
  }
}

class OrdersList extends StatefulWidget {
  final List<Order> orders;
  final Color primaryColor;
  final Color cardColor;
  final Color textColor;
  final OrderFilterType currentFilter;
  final ScrollController horizontalScrollController;

  const OrdersList({
    super.key,
    required this.orders,
    required this.primaryColor,
    required this.cardColor,
    required this.textColor,
    required this.currentFilter,
    required this.horizontalScrollController,
  });

  @override
  State<OrdersList> createState() => _OrdersListState();
}

class _OrdersListState extends State<OrdersList> {
  // حفظ موضع التمرير الحالي
  double _currentScrollPosition = 0.0;

  @override
  void initState() {
    super.initState();
    // الاستماع لتغيرات التمرير وحفظ الموضع
    widget.horizontalScrollController.addListener(_saveScrollPosition);
  }

  @override
  void dispose() {
    widget.horizontalScrollController.removeListener(_saveScrollPosition);
    super.dispose();
  }

  void _saveScrollPosition() {
    _currentScrollPosition = widget.horizontalScrollController.position.pixels;
  }

  @override
  void didUpdateWidget(OrdersList oldWidget) {
    super.didUpdateWidget(oldWidget);

    // عند تحديث البيانات (بعد الفلترة)، استعادة موضع التمرير
    if (oldWidget.orders != widget.orders) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        widget.horizontalScrollController.jumpTo(_currentScrollPosition);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.orders.isEmpty) {
      return Center(
        child: Center(
          child: const Text('لا يوجد تقارير',
              style: TextStyle(fontSize: 16, color: Colors.grey)),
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
                controller: widget.horizontalScrollController,
                scrollDirection: Axis.horizontal,
                physics: const AlwaysScrollableScrollPhysics(),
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
                      const DataColumn(label: Text('رقم الطلب')),
                      const DataColumn(label: Text('العميل')),
                      const DataColumn(label: Text('المبلغ')),
                      DataColumn(
                        label: _buildTypeFilterHeader(context),
                      ),
                      const DataColumn(label: Text('الحالة')),
                      const DataColumn(label: Text('طريقة الدفع')),
                      const DataColumn(label: Text('التاريخ')),
                    ],
                    rows: widget.orders.map((order) {
                      return DataRow(
                        cells: [
                          DataCell(Text(
                            "${order.orderId.toString()}#",
                            softWrap: true,
                            maxLines: 1,
                            overflow: TextOverflow.visible,
                          )),
                          DataCell(Text(
                            order.customerName ?? '',
                            softWrap: true,
                            maxLines: 2,
                            overflow: TextOverflow.visible,
                          )),
                          DataCell(Text(
                            '${order.invoiceAmount}',
                            softWrap: true,
                            maxLines: 2,
                            overflow: TextOverflow.visible,
                          )),
                          DataCell(Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: order.orderType == 'received'
                                  ? Colors.green.withOpacity(0.1)
                                  : Colors.orange.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(
                                color: order.orderType == 'received'
                                    ? Colors.green
                                    : Colors.orange,
                              ),
                            ),
                            child: Text(
                              order.orderType == 'received' ? 'مستلم' : 'غير مستلم',
                              style: TextStyle(
                                color: order.orderType == 'received'
                                    ? Colors.green
                                    : Colors.orange,
                                fontSize: 12,
                              ),
                            ),
                          )),
                          DataCell(Text(
                            _getStatusText(order.status),
                            softWrap: true,
                            maxLines: 2,
                            overflow: TextOverflow.visible,
                          )),
                          DataCell(Text(
                            _getPaymentTypeText(order.paymentType),
                            softWrap: true,
                            maxLines: 2,
                            overflow: TextOverflow.visible,
                          )),
                          DataCell(Text(
                            DateFormat('yyyy-MM-dd - HH:mm').format(order.date),
                            softWrap: true,
                            maxLines: 2,
                            overflow: TextOverflow.visible,
                          )),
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
  }

  Widget _buildTypeFilterHeader(BuildContext context) {
    String currentFilterText = 'النوع';
    IconData? filterIcon;



    return PopupMenuButton<OrderFilterType>(
      icon: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(currentFilterText),
          const SizedBox(width: 4),
          Icon(filterIcon ?? Icons.arrow_drop_down, color: colorApp, size: 20),
        ],
      ),
      onSelected: (filterType) {
        // حفظ الموضع الحالي قبل التصفية
        _saveScrollPosition();
        context.read<OrderBloc>().add(FilterOrdersEvent(filterType));
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          value: OrderFilterType.all,
          child: const Text("الكل"),
        ),
        PopupMenuItem(
          value: OrderFilterType.received,
          child: const Text("مستلم"),
        ),
        PopupMenuItem(
          value: OrderFilterType.notReceived,
          child: const Text("غير مستلم"),
        ),
      ],
    );
  }

  String _getStatusText(String status) {
    switch (status) {
      case 'confirmed': return 'تم التأكيد';
      case 'paid': return 'مدفوع';
      case 'partially_paid': return 'مدفوع جزئياً';
      default: return status;
    }
  }

  String _getPaymentTypeText(String paymentType) {
    switch (paymentType) {
      case 'cash': return 'نقدي';
      case 'installment': return 'تقسيط';
      default: return paymentType;
    }
  }
}