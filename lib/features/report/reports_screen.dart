import 'package:admin/features/report/net_profit_per_offer/net_profit_per_offer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/strings/colors.dart';
import 'accountsReceivable/customers_screen.dart';
import 'by_product/by_product.dart';
import 'customer_statment/bloc.dart';
import 'customer_statment/event.dart';
import 'customer_statment/screen.dart';
import 'invetory/inventory.dart';
import 'net_profit_per_item/net_profit_per_item.dart';
import 'sales/deliveryStatus/orders_screen.dart';




class ReportScreen extends StatefulWidget {
  @override
  _ReportScreenState createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  int _selectedIndex = 0;

  // قائمة الخيارات المتاحة
  final List<String> _appBarTitles = [
    'تقارير حالة استلام المنتجات',
    'تقارير نسبة الارباح من المنتجات',
    'تقارير نسبة الارباح من العروض',
    'تقارير المبيعات ',
    'تقارير حركة المنتجات',
    'تقارير المستحقات',
    "تقارير دفعات الزبائن"

  ];

  // واجهات مختلفة لكل قسم
  final List<Widget> _bodyContents = [
    OrdersScreen(),
    ProductReportsTable(),
    OfferReportsTable(),
    SalesReportsTable(),
    StockMovementsScreen(),
    CustomersScreen(),
    CustomerOrdersTable()

  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(_appBarTitles[_selectedIndex]),
          leading: Row(
            children: [
              PopupMenuButton<int>(
                icon: Icon(Icons.arrow_drop_down, color: Colors.black),
                onSelected: (int index) {
                  setState(() {
                    _selectedIndex = index;

                  });
                },
                itemBuilder: (BuildContext context) => <PopupMenuEntry<int>>[
                  // رأس القائمة

                  // عناصر القائمة
                  for (int i = 0; i < _appBarTitles.length; i++)
                    PopupMenuItem<int>(
                      value: i,
                      child: ListTile(
                        title: Text(
                          _appBarTitles[i],
                          style: TextStyle(
                            color: _selectedIndex == i ? colorApp : Colors.black,
                            fontWeight: _selectedIndex == i ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                      ),
                    ),
                  // خيار تسجيل الخروج

                ],
              ),
            ],
          ),



        ),
        // جسم التطبيق
        body: _bodyContents[_selectedIndex],
        // قائمة التنقل الجانبية

        // قائمة التبديل بين الأقسام في الجزء السفلي
      ),
    );
  }

  // دالة للحصول على الأيقونة المناسبة لكل عنصر
}

