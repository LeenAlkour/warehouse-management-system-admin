import 'package:admin/features/inventory/bloc/details_report_bloc/stocktake_bloc.dart';
import 'package:admin/features/inventory/model/stocktake_model.dart';
import 'package:admin/features/inventory/widget/status_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../../../core/strings/colors.dart';

class StocktakeDetailDialog extends StatefulWidget {
  final int stocktakeId;

  const StocktakeDetailDialog({Key? key, required this.stocktakeId})
    : super(key: key);

  @override
  State<StocktakeDetailDialog> createState() => _StocktakeDetailDialogState();
}

class _StocktakeDetailDialogState extends State<StocktakeDetailDialog> {
  @override
  void initState() {
    context.read<StocktakeBloc>().add(FetchStocktake(id: widget.stocktakeId));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StocktakeBloc, StocktakeState>(
      builder: (context, state) {
        if (state is StocktakeLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is StocktakeError) {
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Text(state.message),
          );
        } else if (state is StocktakeLoaded) {
          return _buildDialogContent(context, state.stocktake);
        } else {
          return const Padding(
            padding: EdgeInsets.all(20),
            child: Text('حدث خطأ غير متوقع'),
          );
        }
      },
    );
  }

  Widget _buildDialogContent(BuildContext context, Stocktake stocktake) {
    final dateFormat = DateFormat('yyyy/MM/dd - hh:mm a');
    final primaryColor = const Color(0xFF007E8D);
    final lightPrimary = primaryColor.withOpacity(0.1);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Column(
        children: [
          // Header
          Container(
            padding: EdgeInsets.only(top: 24,left:24 ,right: 24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'تفاصيل الجرد #${stocktake.id}',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: colorApp,
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.close, color: Colors.grey),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                  ],
                ),
                Divider(),
              ],
            ),
          ),

          // Content
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildSectionTitle('معلومات عامة'),
                  _buildInfoCard([
                    _buildDetailRow(
                      'حالة الطلب :',
                      getInventoryStatusName(stocktake.status),
                    ),
                    _buildDetailRow(
                      'نوع الطلب :',
                      stocktake.type == "scheduled" ? "مجدول" : "فوري",
                    ),
                    _buildDetailRow(
                      'تاريخ الطلب :',
                      dateFormat.format(stocktake.requestedAt),
                    ),

                    _buildDetailRow(
                      'تاريخ التحديث :',
                      dateFormat.format(stocktake.updatedAt),
                    ),
                    if (stocktake.completedAt != null)
                      _buildDetailRow(
                        'تاريخ الإكمال :',
                        dateFormat.format(stocktake.completedAt!),
                      ),
                    _buildDetailRow(
                      'مفعل :',
                      stocktake.isActive ? 'نعم' : 'لا',
                    ),
                  ]),
                  const SizedBox(height: 20),

                  if (stocktake.type == 'scheduled') ...[
                    _buildSectionTitle('معلومات الجدولة'),
                    _buildInfoCard([
                      _buildDetailRow(
                        'التكرار :',
                        getFrequencyText(stocktake.scheduleFrequency),
                      ),
                      _buildDetailRow(
                        'معدل التكرار :',
                        'لمدة ${stocktake.scheduleInterval} ${getIntervalText(stocktake.scheduleInterval, stocktake.scheduleFrequency)}',
                      ),
                      _buildDetailRow(
                        'ينتهي في :',
                        dateFormat.format(stocktake.scheduledAt),
                      ),
                    ]),
                    const SizedBox(height: 20),
                  ],

                  // Notes
                  if (stocktake.notes.isNotEmpty) ...[
                    _buildSectionTitle('ملاحظات'),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey[300]!),
                        color: Colors.grey[50],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(stocktake.notes),
                    ),
                    const SizedBox(height: 20),
                  ],

                  // Items Details
                  if (stocktake.details.isNotEmpty) ...[
                    _buildSectionTitle('تفاصيل العناصر'),
                    ...stocktake.details.map(
                      (detail) => _buildDetailItemCard(detail),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: const Color(0xFF007E8D),
        ),
      ),
    );
  }

  Widget _buildInfoCard(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
      ),

      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(children: children),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  Widget _buildDetailItemCard(StocktakeDetail detail) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
     decoration: BoxDecoration(color: Colors.grey[50],borderRadius: BorderRadius.circular(8),border: Border.all(color: Colors.grey[300]!)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              detail.item.name,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Text(
                  'الكود: ',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(detail.item.code),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildQuantityColumn(
                  'الكمية المتوقعة',
                  detail.expectedQuantity as double,
                ),
                _buildQuantityColumn('الكمية المعدودة', detail.countedQuantity),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('الفرق', style: TextStyle(fontSize: 12)),
                    getDiscrepancyText(detail.discrepancy)
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuantityColumn(String title, double quantity) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 12)),
        Text('$quantity', style: const TextStyle(fontSize: 16)),
      ],
    );
  }




}

void showStocktakeDetailsDialog(BuildContext context, int stocktakeId) {
  showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        insetPadding: const EdgeInsets.all(20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: StocktakeDetailDialog(stocktakeId: stocktakeId),
        ),
      );
    },
  );
}

