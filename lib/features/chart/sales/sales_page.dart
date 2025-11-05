// view/sales_page.dart
import 'package:admin/features/chart/sales/bloc/sales_bloc.dart';
import 'package:admin/features/chart/sales/sales_chart.dart';
import 'package:admin/features/chart/sales/sales_model.dart';
import 'package:admin/features/chart/sales/bloc/sales_event.dart';
import 'package:admin/features/chart/sales/bloc/sales_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SalesPage extends StatefulWidget {
  const SalesPage({super.key});

  @override
  State<SalesPage> createState() => _SalesPageState();
}

class _SalesPageState extends State<SalesPage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تقارير عدد الطلبات'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<SalesBloc>().add(LoadSalesData());
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Expanded(
              child: BlocBuilder<SalesBloc, SalesState>(
                builder: (context, state) {
                  if (state is SalesLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is SalesError) {
                    return Center(child: Text(state.message));
                  } else if (state is SalesLoaded) {
                    return SimpleLineChart(salesData: state.salesData);
                  } else {
                    return const Center(child: Text('لا توجد بيانات'));
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }






}