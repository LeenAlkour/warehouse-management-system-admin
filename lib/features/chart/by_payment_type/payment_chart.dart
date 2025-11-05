import 'package:admin/core/strings/colors.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'payment_model.dart';

class PaymentDoughnutChart extends StatefulWidget {
  final List<PaymentData> paymentData;

  const PaymentDoughnutChart({super.key, required this.paymentData});

  @override
  State<PaymentDoughnutChart> createState() => _PaymentDoughnutChartState();
}

class _PaymentDoughnutChartState extends State<PaymentDoughnutChart> {
  int? _touchedIndex;

  @override
  Widget build(BuildContext context) {
    if (widget.paymentData.isEmpty) {
      return const Center(
        child: Text(
          'لا توجد بيانات للعرض',
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      );
    }

    return PieChart(
      PieChartData(
        sections: _buildSections(),
        centerSpaceRadius: 60,
        sectionsSpace: 2,
        pieTouchData: PieTouchData(
          enabled: true,
          touchCallback: (FlTouchEvent event, pieTouchResponse) {
            setState(() {
              if (!event.isInterestedForInteractions ||
                  pieTouchResponse == null ||
                  pieTouchResponse.touchedSection == null) {
                _touchedIndex = null;
                return;
              }
              _touchedIndex = pieTouchResponse.touchedSection!.touchedSectionIndex;
            });
          },
          mouseCursorResolver: (event, response) {
            return SystemMouseCursors.click;
          },
        ),
      ),
    );
  }

  List<PieChartSectionData> _buildSections() {
    final totalSales = widget.paymentData.fold(0.0, (sum, item) => sum + item.totalSales);

    return widget.paymentData.asMap().entries.map((entry) {
      final index = entry.key;
      final data = entry.value;
      final percentage = (data.totalSales / totalSales * 100).round();
      final isTouched = index == _touchedIndex;

      return PieChartSectionData(
        color: _getColorForPaymentType(data.paymentType),
        value: data.totalSales,
        title:  '${percentage}%' , // إظهار النسبة فقط عند اللمس
        radius: isTouched ? 45 : 35, // تكبير الشريحة عند اللمس
        titleStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        badgeWidget: isTouched ? _buildDetailedBadge(data, percentage) : _buildSimpleBadge(data),
        badgePositionPercentageOffset: isTouched ? 1.8 : 1.6,
      );
    }).toList();
  }

  Widget _buildSimpleBadge(PaymentData data) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          _getPaymentTypeIcon(data.paymentType),
          size: 16,
          color: Colors.white,
        ),
        const SizedBox(height: 2),
        Text(
          _getPaymentTypeShortName(data.paymentType),
          style: const TextStyle(
            fontSize: 8,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildDetailedBadge(PaymentData data, int percentage) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.7),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            _getPaymentTypeIcon(data.paymentType),
            size: 20,
            color: Colors.white,
          ),
          const SizedBox(height: 4),
          Text(
            _getPaymentTypeName(data.paymentType),
            style: const TextStyle(
              fontSize: 10,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 2),
          Text(
            '$percentage%',
            style: const TextStyle(
              fontSize: 12,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            '${data.totalSales.toStringAsFixed(2)}',
            style: const TextStyle(
              fontSize: 9,
              color: Colors.white70,
            ),
          ),
          Text(
            '${data.ordersCount} طلب',
            style: const TextStyle(
              fontSize: 9,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  Color _getColorForPaymentType(String paymentType) {
    switch (paymentType.toLowerCase()) {
      case 'cash':
        return colorApp;
      case 'installment':
        return Colors.lightGreen.shade700;
      default:
        final hash = paymentType.hashCode;
        final colors = [

          Colors.teal.shade700,
          Colors.indigo.shade700,
        ];
        return colors[hash.abs() % colors.length];
    }
  }

  String _getPaymentTypeName(String paymentType) {
    switch (paymentType.toLowerCase()) {
      case 'cash':
        return 'دفع نقدي';
      case 'installment':
        return 'دفع بالتقسيط';
      default:
        return paymentType;
    }
  }

  String _getPaymentTypeShortName(String paymentType) {
    switch (paymentType.toLowerCase()) {
      case 'cash':
        return 'نقدي';
      case 'installment':
        return 'تقسيط';
      default:
        return paymentType.length > 8
            ? '${paymentType.substring(0, 7)}...'
            : paymentType;
    }
  }

  IconData _getPaymentTypeIcon(String paymentType) {
    switch (paymentType.toLowerCase()) {
      case 'cash':
        return Icons.attach_money;
      case 'installment':
        return Icons.calendar_today;
      default:
        return Icons.payment;
    }
  }
}

class PaymentChartLegend extends StatelessWidget {
  final List<PaymentData> paymentData;

  const PaymentChartLegend({super.key, required this.paymentData});

  @override
  Widget build(BuildContext context) {
    if (paymentData.isEmpty) {
      return const SizedBox();
    }

    return Wrap(
      spacing: 20,
      runSpacing: 10,
      alignment: WrapAlignment.center,
      children: paymentData.map((data) {
        return MouseRegion(
          cursor: SystemMouseCursors.click,
          child: Tooltip(
            message: _buildTooltipMessage(data),
            waitDuration: const Duration(milliseconds: 300),
            showDuration: const Duration(seconds: 2),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: _getColorForPaymentType(data.paymentType),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _getPaymentTypeName(data.paymentType),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      '${data.totalSales.toStringAsFixed(2)} درهم - ${data.ordersCount} طلب',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  String _buildTooltipMessage(PaymentData data) {
    final totalSales = paymentData.fold(0.0, (sum, item) => sum + item.totalSales);
    final percentage = (data.totalSales / totalSales * 100).round();

    return '${_getPaymentTypeName(data.paymentType)}\n'
        'القيمة: ${data.totalSales.toStringAsFixed(2)} درهم\n'
        'عدد الطلبات: ${data.ordersCount}\n'
        'النسبة: $percentage%';
  }

  Color _getColorForPaymentType(String paymentType) {
    switch (paymentType.toLowerCase()) {
      case 'cash':
        return Colors.blue.shade700;
      case 'installment':
        return Colors.green.shade700;
      default:
        final hash = paymentType.hashCode;
        final colors = [
          Colors.orange.shade700,
          Colors.purple.shade700,
          Colors.teal.shade700,
        ];
        return colors[hash.abs() % colors.length];
    }
  }

  String _getPaymentTypeName(String paymentType) {
    switch (paymentType.toLowerCase()) {
      case 'cash':
        return 'دفع نقدي';
      case 'installment':
        return 'دفع بالتقسيط';
      default:
        return paymentType;
    }
  }
}

class PaymentChartWidget extends StatelessWidget {
  final List<PaymentData> paymentData;

  const PaymentChartWidget({super.key, required this.paymentData});

  @override
  Widget build(BuildContext context) {
    if (paymentData.isEmpty) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Center(
            child: Text(
              'لا توجد بيانات طرق دفع',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ),
        ),
      );
    }

    final totalSales = paymentData.fold(0.0, (sum, item) => sum + item.totalSales);
    final totalOrders = paymentData.fold(0, (sum, item) => sum + item.ordersCount);

    return Card(
      elevation: 4,
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text(
              'توزيع طرق الدفع',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.blueGrey,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 250,
              child: PaymentDoughnutChart(paymentData: paymentData),
            ),
            const SizedBox(height: 20),
            PaymentChartLegend(paymentData: paymentData),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildSummaryItem('إجمالي المبيعات', '${totalSales.toStringAsFixed(2)} درهم'),
                _buildSummaryItem('إجمالي الطلبات', '$totalOrders طلب'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryItem(String title, String value) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: Tooltip(
        message: title,
        child: Column(
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.blueGrey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}