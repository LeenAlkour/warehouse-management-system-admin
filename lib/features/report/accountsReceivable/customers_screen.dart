import 'package:admin/imports.dart' hide State;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


import 'bloc/customer_bloc.dart';
import 'bloc/customer_event.dart';
import 'bloc/customer_state.dart';
import 'customer_model.dart';

class CustomersScreen extends StatefulWidget {
  const CustomersScreen({super.key});

  @override
  State<CustomersScreen> createState() => _CustomersScreenState();
}

class _CustomersScreenState extends State<CustomersScreen> {

  @override
  void initState() {
    context.read<CustomerBloc>().add(FetchCustomersEvent());

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CustomerBloc, CustomerState>(
      builder: (context, state) {
        if (state is CustomerLoading) {
          return _buildLoadingState();
        } else if (state is CustomerError) {
          return _buildErrorState(state.message, context);
        } else if (state is CustomerLoaded) {
          return CustomersTable(
            customers: state.customerResponse.data,
            primaryColor: colorApp,
            cardColor: Colors.white,
            textColor: Colors.black,
          );
        }
        return _buildInitialState(context);
      },
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          const SizedBox(height: 16),
          const Text('جاري تحميل بيانات العملاء...',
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
          Text(message,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: Colors.grey)),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              context.read<CustomerBloc>().add(FetchCustomersEvent());
            },
            style: ElevatedButton.styleFrom(
              foregroundColor: Colors.white,
            ),
            child: const Text('إعادة المحاولة'),
          ),
        ],
      ),
    );
  }



  Widget _buildInitialState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('لا توجد بيانات',
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: () {
              context.read<CustomerBloc>().add(FetchCustomersEvent());
            },
            style: ElevatedButton.styleFrom(
              foregroundColor: Colors.white,
            ),
            child: const Text('تحميل '),
          ),
        ],
      ),
    );
  }
}

class CustomersTable extends StatelessWidget {
  final List<Customer> customers;
  final Color primaryColor;
  final Color cardColor;
  final Color textColor;

  const CustomersTable({
    super.key,
    required this.customers,
    required this.primaryColor,
    required this.cardColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    if (customers.isEmpty) {
      return Center(
        child: const Text('لا يوجد تقارير',
            style: TextStyle(fontSize: 16, color: Colors.grey)),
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
          child: LayoutBuilder(builder: (BuildContext context, BoxConstraints constraints){
            return  SingleChildScrollView(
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
                    const DataColumn(label: Text('رقم العميل')),
                    const DataColumn(label: Text('اسم العميل')),
                    const DataColumn(label: Text('الرصيد المتبقي')),
                    const DataColumn(label: Text('إجمالي الأقساط المدفوعة')),

                  ],
                  rows: customers.map((customer) {

                    return DataRow(
                      cells: [
                        DataCell(Text("${customer.customerId.toString()}#")),
                        DataCell(Text(customer.customerName)),
                        DataCell(Text(
                          '${customer.remainingBalance}',

                        )),
                        DataCell(Text(customer.totalInstallmentsPaid)),

                      ],
                    );
                  }).toList(),
                ),
              ),
            );
          } ,

          ),
        ),
      ),
    );
  }

}