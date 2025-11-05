// widgets/report_customer_dropdown.dart
import 'package:admin/features/auth/customer/bloc/%20blocs/customer_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/ blocs/customer_event.dart';
import '../bloc/ blocs/customer_state.dart';
import '../customer_model.dart';


class ReportCustomerDropdown extends StatelessWidget {
  final Function(ReportCustomer?) onReportCustomerSelected;
  final bool showCustomerDetails;

  const ReportCustomerDropdown({
    super.key,
    required this.onReportCustomerSelected,
    this.showCustomerDetails = true,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ReportBloc()..add(FetchReportCustomers()),
      child: BlocBuilder<ReportBloc, ReportState>(
        builder: (context, state) {
          if (state is ReportLoading) {
            return const CircularProgressIndicator();
          } else if (state is ReportError) {
            return Text('Error: ${state.message}');
          } else if (state is ReportLoaded || state is ReportCustomerSelected || state is ReportFiltered) {
            List<ReportCustomer> customers;
            ReportCustomer? selectedCustomer;

            if (state is ReportLoaded) {
              customers = state.reportCustomers;
              selectedCustomer = null;
            } else if (state is ReportCustomerSelected) {
              customers = state.reportCustomers;
              selectedCustomer = state.selectedReportCustomer;
            } else {
              customers = (state as ReportFiltered).reportCustomers;
              selectedCustomer = null;
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DropdownButtonFormField<ReportCustomer>(
                  value: selectedCustomer,
                  decoration: const InputDecoration(
                    labelText: 'اختر عميل للتقرير',
                    border: OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  isExpanded: true,
                  items: customers.map((ReportCustomer customer) {
                    return DropdownMenuItem<ReportCustomer>(
                      value: customer,
                      child: Text(
                        customer.user.name,
                        style: const TextStyle(fontSize: 16),
                        overflow: TextOverflow.ellipsis,
                      ),
                    );
                  }).toList(),
                  onChanged: (ReportCustomer? newValue) {
                    onReportCustomerSelected(newValue);

                    if (newValue != null) {
                      context.read<ReportBloc>().add(SelectReportCustomer(newValue));

                      // طباعة معلومات العميل المختار
                      print('''
                      📊 تقرير العميل المختار:
                      🔹 ID: ${newValue.id}
                      🔹 الاسم: ${newValue.user.name}
                      🔹 البريد: ${newValue.user.email}
                      🔹 النقاط: ${newValue.points}
                      🔹 الهاتف: ${newValue.phoneNumber}
                      🔹 الحالة: ${newValue.user.isActive == 1 ? 'نشط' : 'غير نشط'}
                      ''');
                    }
                  },
                  validator: (value) {
                    if (value == null) {
                      return 'يرجى اختيار عميل';
                    }
                    return null;
                  },
                ),

                if (selectedCustomer != null && showCustomerDetails)
                  Padding(
                    padding: const EdgeInsets.only(top: 16.0),
                    child: CustomerDetailsCard(customer: selectedCustomer),
                  ),
              ],
            );
          } else {
            return const Text('لا توجد عملاء متاحين');
          }
        },
      ),
    );
  }
}

// بطاقة عرض تفاصيل العميل
class CustomerDetailsCard extends StatelessWidget {
  final ReportCustomer customer;

  const CustomerDetailsCard({super.key, required this.customer});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'تفاصيل العميل:',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.blue[700],
              ),
            ),
            const SizedBox(height: 12),
            _buildDetailRow('🔹 الاسم الكامل:', customer.user.name),
            _buildDetailRow('🔹 البريد الإلكتروني:', customer.user.email),
            _buildDetailRow('🔹 رقم الهاتف:', customer.phoneNumber),
            _buildDetailRow('🔹 النقاط:', '${customer.points} نقطة'),
            _buildDetailRow('🔹 الحالة:',
                customer.user.isActive == 1
                    ? 'نشط ✅'
                    : 'غير نشط ❌'
            ),
            _buildDetailRow('🔹 نوع المستخدم:', customer.user.userType),
            _buildDetailRow('🔹 تاريخ الإنشاء:',
                '${customer.createdAt.day}/${customer.createdAt.month}/${customer.createdAt.year}'
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}