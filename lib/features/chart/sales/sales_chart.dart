// widgets/simple_line_chart.dart
import 'package:admin/features/chart/sales/sales_model.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class SimpleLineChart extends StatelessWidget {
  final List<SalesModel> salesData;

  const SimpleLineChart({super.key, required this.salesData});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // تحديد الأبعاد بناءً على المساحة المتاحة
        final isSmallWidth = constraints.maxWidth < 400;
        final isSmallHeight = constraints.maxHeight < 500;
        final isVerySmall = constraints.maxWidth < 300;

        // حساب الأبعاد بشكل ديناميكي
        final chartHeight = isSmallHeight
            ? constraints.maxHeight * 0.85
            : constraints.maxHeight * 0.9;

        final fontSize = _calculateFontSize(constraints);
        final dotRadius = _calculateDotRadius(constraints);
        final barWidth = _calculateBarWidth(constraints);
        final reservedSize = _calculateReservedSize(constraints);

        return Padding(
          padding: EdgeInsets.all(isSmallWidth ? 4 : 8),
          child: SizedBox(
            height: chartHeight,
            child: LineChart(
              _buildLineChartData(
                constraints: constraints,
                fontSize: fontSize,
                dotRadius: dotRadius,
                barWidth: barWidth,
                reservedSize: reservedSize,
              ),
            ),
          ),
        );
      },
    );
  }

  LineChartData _buildLineChartData({
    required BoxConstraints constraints,
    required double fontSize,
    required double dotRadius,
    required double barWidth,
    required double reservedSize,
  }) {
    final isSmallWidth = constraints.maxWidth < 400;
    final isVerySmall = constraints.maxWidth < 300;

    return LineChartData(
      lineTouchData: LineTouchData(
        enabled: true,
        touchTooltipData: LineTouchTooltipData(
          maxContentWidth: constraints.maxWidth * 0.7,
          getTooltipItems: (touchedSpots) {
            return touchedSpots.map((spot) {
              final data = salesData[spot.x.toInt()];
              return LineTooltipItem(
                'التاريخ: ${data.period}\nعدد الطلبات: ${data.ordersCount}',
                TextStyle(
                  color: Colors.white,
                  fontSize: fontSize * 0.9,
                ),
              );
            }).toList();
          },
        ),
      ),
      gridData: FlGridData(
        show: !isVerySmall, // إخفاء الشبكة على الشاشات الصغيرة جداً
        drawVerticalLine: !isVerySmall,
        horizontalInterval: _getInterval(),
        verticalInterval: isSmallWidth ? 2 : 1,
        getDrawingHorizontalLine: (value) {
          return FlLine(
            color: Colors.grey[300],
            strokeWidth: isVerySmall ? 0.5 : 1,
          );
        },
        getDrawingVerticalLine: (value) {
          return FlLine(
            color: Colors.grey[200],
            strokeWidth: isVerySmall ? 0.5 : 1,
          );
        },
      ),
      titlesData: FlTitlesData(
        show: true,
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            interval: isSmallWidth ? 2 : 1,
            getTitlesWidget: (value, meta) {
              if (value.toInt() < salesData.length) {
                final dateParts = salesData[value.toInt()].period.split('-');

                // على الشاشات الصغيرة، عرض تنسيق مختصر
                String dateText = isVerySmall
                    ? dateParts[1]
                    : '${dateParts[2]}/${dateParts[1]}';

                return Padding(
                  padding: EdgeInsets.only(top: isSmallWidth ? 4 : 8),
                  child: Text(
                    dateText,
                    style: TextStyle(
                      fontSize: fontSize,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                );
              }
              return const Text('');
            },
            reservedSize: reservedSize,
          ),
        ),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            interval: _getTitleInterval(constraints),
            getTitlesWidget: (value, meta) {
              // تقليل عدد القيم المعروضة على الشاشات الصغيرة
              if (isSmallWidth && value.toInt() % _getTitleInterval(constraints).toInt() != 0) {
                return const Text('');
              }
              return Padding(
                padding: EdgeInsets.only(right: isSmallWidth ? 4 : 8),
                child: Text(
                  value.toInt().toString(),
                  style: TextStyle(fontSize: fontSize),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              );
            },
            reservedSize: reservedSize,
          ),
        ),
        topTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        rightTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
      ),
      borderData: FlBorderData(
        show: true,
        border: Border.all(
            color: Colors.grey[400]!,
            width: isVerySmall ? 0.5 : 1
        ),
      ),
      minX: 0,
      maxX: salesData.isNotEmpty ? (salesData.length - 1).toDouble() : 0,
      minY: 0,
      maxY: _getMaxOrders().toDouble() + 1,
      lineBarsData: [
        LineChartBarData(
          spots: salesData.asMap().entries.map((entry) {
            return FlSpot(entry.key.toDouble(), entry.value.ordersCount.toDouble());
          }).toList(),
          isCurved: false, // تعطيل الانحناء على الشاشات الصغيرة
          color: Colors.lightGreen[700]!,
          barWidth: barWidth,
          // إزالة الزوايا المدورة وجعل الخط مستقيم
          isStrokeCapRound: false, // تغيير من true إلى false
          dotData: FlDotData(
            show: constraints.maxWidth > 250, // إخفاء النقاط على الشاشات الصغيرة جداً
            getDotPainter: (spot, percent, barData, index) {
              return FlDotCirclePainter(
                radius: dotRadius,
                color: Colors.lightGreen[700]!,
                strokeWidth: isVerySmall ? 1 : 2,
                strokeColor: Colors.white,
              );
            },
          ),
          belowBarData: BarAreaData(
            show: true,
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.lightGreen[700]!.withOpacity(isVerySmall ? 0.1 : 0.3),
                Colors.lightGreen[700]!.withOpacity(isVerySmall ? 0.02 : 0.1),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // دالة لحساب حجم الخط بناءً على المساحة المتاحة
  double _calculateFontSize(BoxConstraints constraints) {
    if (constraints.maxWidth < 300) return 10;
    if (constraints.maxWidth < 400) return 11;
    if (constraints.maxWidth < 500) return 12;
    return 13;
  }

  // دالة لحساب نصف قطر النقاط
  double _calculateDotRadius(BoxConstraints constraints) {
    if (constraints.maxWidth < 300) return 2;
    if (constraints.maxWidth < 400) return 3;
    return 4;
  }

  // دالة لحساب عرض الخط - جعل الخط أدق
  double _calculateBarWidth(BoxConstraints constraints) {
    if (constraints.maxWidth < 300) return 1.5; // تقليل من 2 إلى 1.5
    if (constraints.maxWidth < 400) return 2;   // تقليل من 3 إلى 2
    return 2.5; // تقليل من 4 إلى 2.5
  }

  // دالة لحساب المساحة المحجوزة للتسميات
  double _calculateReservedSize(BoxConstraints constraints) {
    if (constraints.maxWidth < 300) return 25;
    if (constraints.maxWidth < 400) return 30;
    return 40;
  }

  // دالة لتحديد الفاصل بين التسميات
  double _getTitleInterval(BoxConstraints constraints) {
    final maxOrders = _getMaxOrders();
    if (constraints.maxWidth < 300) {
      if (maxOrders <= 5) return 2;
      if (maxOrders <= 10) return 4;
      return (maxOrders / 3).ceilToDouble();
    }
    return _getInterval();
  }

  double _getInterval() {
    final maxOrders = _getMaxOrders();
    if (maxOrders <= 5) return 1;
    if (maxOrders <= 10) return 2;
    return (maxOrders / 5).ceilToDouble();
  }

  int _getMaxOrders() {
    if (salesData.isEmpty) return 5;
    final max = salesData.map((e) => e.ordersCount).reduce((a, b) => a > b ? a : b);
    return max + 1;
  }
}