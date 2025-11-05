import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:admin/features/chart/top_moving_report/bloc/top_moving_report_bloc.dart';
import 'package:admin/features/chart/top_moving_report/bloc/top_moving_report_event.dart';
import 'package:admin/features/chart/top_moving_report/bloc/top_moving_report_state.dart';

import '../chart.dart';
import '../by_payment_type/bloc/payment_bloc.dart';
import '../by_payment_type/payment_chart.dart';
import '../by_payment_type/bloc/payment_event.dart';
import '../by_payment_type/bloc/payment_state.dart';
import '../offers_impact/offers_impact_bloc/offers_impact_bloc.dart';
import '../offers_impact/offers_impact_bloc/offers_impact_event.dart';
import '../offers_impact/offers_impact_bloc/offers_impact_state.dart';
import '../offers_impact/offers_impact_chart.dart';
import '../sales/bloc/sales_bloc.dart';
import '../sales/sales_chart.dart';
import '../sales/bloc/sales_event.dart';
import '../sales/bloc/sales_state.dart';

class WarehouseScreen extends StatefulWidget {
  const WarehouseScreen({super.key});

  @override
  State<WarehouseScreen> createState() => _WarehouseScreenState();
}

class _WarehouseScreenState extends State<WarehouseScreen> {
  @override
  void initState() {
    context.read<SalesBloc>().add(LoadSalesData());
    context.read<PaymentBloc>().add(LoadPaymentData());
    context.read<WarehouseBloc>().add(FetchWarehouseData());
    context.read<OffersImpactBloc>().add(LoadOffersImpactEvent());
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<PaymentBloc>().add(LoadPaymentData());

        context.read<OffersImpactBloc>().add(LoadOffersImpactEvent());
        context.read<WarehouseBloc>().add(FetchWarehouseData());
        context.read<SalesBloc>().add(LoadSalesData());
      },
      child: Directionality(textDirection: TextDirection.rtl,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: LayoutBuilder(
              builder: (context, constraints) {

                final childAspectRatio = _getChildAspectRatio(constraints.maxWidth-100);

                return GridView(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16.0,
                    mainAxisSpacing: 16.0,
                    childAspectRatio: childAspectRatio,
                  ),
                  children: [
                    // العنصر 1 - تأثير العروض
                    _buildOffersImpactCard(),

                    // العنصر 2 - المخزون
                    _buildWarehouseCard(),

                    // العنصر 3 - المبيعات
                    _buildSalesCard(),

                    // العنصر 4 - العنصر الثالث
                    _buildByPaymentTypeCard(),

                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  // دالة لتحديد عدد الأعمدة بناءً على عرض الشاشة
  int _getCrossAxisCount(double screenWidth) {
    if (screenWidth > 1200) return 3; // شاشات كبيرة
    if (screenWidth > 800) return 2;  // شاشات متوسطة
    return 1; // شاشات صغيرة (هواتف)
  }

  // دالة لتحديد نسبة الطول إلى العرض بناءً على حجم الشاشة
  double _getChildAspectRatio(double screenWidth) {
    if (screenWidth > 1200) return 1.5; // شاشات كبيرة
    if (screenWidth > 800) return 1.3;  // شاشات متوسطة
    return 1.0; // شاشات صغيرة
  }

  // بطاقة تأثير العروض
  Widget _buildOffersImpactCard() {
    return Card(
      elevation: 4,
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: BlocBuilder<OffersImpactBloc, OffersImpactState>(
          builder: (context, state) {
            return _buildOffersImpactWidget(state, context);
          },
        ),
      ),
    );
  }

  // بطاقة المخزون
  Widget _buildWarehouseCard() {
    return Card(
      elevation: 4,
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: BlocBuilder<WarehouseBloc, WarehouseState>(
          builder: (context, state) {
            return _buildWarehouseWidget(state, context);
          },
        ),
      ),
    );
  }Widget _buildByPaymentTypeCard() {
    return Card(
      elevation: 4,
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: BlocBuilder<PaymentBloc , PaymentState>(
          builder: (context, state) {
            return _buildByPaymentTypeWidget(state, context);
          },
        ),
      ),
    );
  }

  // بطاقة المبيعات
  Widget _buildSalesCard() {
    return Card(
      elevation: 4,
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: BlocBuilder<SalesBloc, SalesState>(
          builder: (context, state) {
            return _buildSalWidget(state, context);
          },
        ),
      ),
    );
  }

  Widget _buildByPaymentTypeWidget(PaymentState state, BuildContext context) {
    if (state is PaymentLoading ) {
      return _buildLoadingCard('جاري تحميل بيانات الاكثر مبيعا...');
    } else if (state is PaymentError ) {
      return _buildErrorCard(
          state.message,
              () {
                context.read<PaymentBloc>().add(LoadPaymentData());

              },
          'الاكثر مبيعا'
      );
    } else if (state is PaymentLoaded ) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'طرق الدفع',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 8),
          Expanded(
            child: PaymentDoughnutChart( paymentData: state.paymentData),
          ),
        ],
      );
    } else {
      return _buildInitialCard('طرق الدقع');
    }
  }

  Widget _buildOffersImpactWidget(OffersImpactState state, BuildContext context) {
    if (state is OffersImpactLoading) {
      return _buildLoadingCard('جاري تحميل تأثير العروض...');
    } else if (state is OffersImpactLoaded) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'تأثير العروض',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 8),
          Expanded(
            child: OffersImpactChart(offers: state.offers),
          ),
        ],
      );
    } else if (state is OffersImpactError) {
      return _buildErrorCard(
          state.message,
              () {
            context.read<OffersImpactBloc>().add(LoadOffersImpactEvent());
          },
          'تأثير العروض'
      );
    } else {
      return _buildInitialCard('تأثير العروض');
    }
  }

  Widget _buildWarehouseWidget(WarehouseState state, BuildContext context) {
    if (state is WarehouseLoading) {
      return _buildLoadingCard('جاري تحميل بيانات الاكثر مبيعا...');
    } else if (state is WarehouseError) {
      return _buildErrorCard(
          state.message,
              () {
            context.read<WarehouseBloc>().add(FetchWarehouseData());
          },
          'الاكثر مبيعاً'
      );
    } else if (state is WarehouseLoaded) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'الاكثر مبيعا',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 8),
          Expanded(
            child: WarehouseChart(data: state.warehouseResponse.data),
          ),
        ],
      );
    } else {
      return _buildInitialCard('الاكثر مبيعا');
    }
  }

  Widget _buildSalWidget(SalesState state, BuildContext context) {
    if (state is SalesLoading) {
      return _buildLoadingCard('جاري تحميل بيانات المبيعات...');
    } else if (state is SalesError) {
      return _buildErrorCard(
          state.message,
              () {
            context.read<SalesBloc>().add(LoadSalesData());
          },
          'المبيعات'
      );
    } else if (state is SalesLoaded) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'المبيعات',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 8),
          Expanded(
            child: SimpleLineChart(salesData: state.salesData),
          ),
        ],
      );
    } else {
      return _buildInitialCard('المبيعات');
    }
  }

  Widget _buildPlaceholderItem(String title) {
    return Card(
      elevation: 4,
      child: Container(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.add_chart, size: 40, color: Colors.grey[400]),
              SizedBox(height: 8),
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[600],
                ),
              ),
              SizedBox(height: 4),
              Text(
                'قيد التطوير',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[500],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingCard(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 12),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorCard(String message, VoidCallback onRetry, String title) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.error_outline, size: 30, color: Colors.red),
        SizedBox(height: 8),
        Text(
          title,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        SizedBox(height: 4),
        Text(
          message,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 10),
        ),
        SizedBox(height: 12),
        ElevatedButton(
          onPressed: onRetry,
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            textStyle: TextStyle(fontSize: 12),
          ),
          child: Text('إعادة المحاولة'),
        ),
      ],
    );
  }

  Widget _buildInitialCard(String title) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.bar_chart, size: 30, color: Colors.grey[400]),
          SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}