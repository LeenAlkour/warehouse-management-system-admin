// widgets/warehouse_chart.dart
import 'package:admin/core/strings/colors.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

import 'top_moving_report/top_moving_report_model.dart';

class WarehouseData {
  final int itemId;
  final String itemName;
  final double totalQuantity;

  WarehouseData({
    required this.itemId,
    required this.itemName,
    required this.totalQuantity,
  });

  factory WarehouseData.fromJson(Map<String, dynamic> json) {
    return WarehouseData(
      itemId: json['id'] ?? 0,
      itemName: json['name'] ?? '',
      totalQuantity: double.parse(json['total_quantity'] ?? '0.0'),
    );
  }
}

class WarehouseChart extends StatelessWidget {
  final List<WarehouseItem> data;

  const WarehouseChart({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) {
      return const Center(
        child: Text('لا توجد بيانات لعرضها'),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Container(
            height: 250,
            child:BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY: _getMaxY(),
                barTouchData: BarTouchData(
                  enabled: true,
                  touchTooltipData: BarTouchTooltipData(
                    tooltipPadding: const EdgeInsets.all(12),
                    tooltipMargin: 10,
                    getTooltipItem: (group, groupIndex, rod, rodIndex) {
                      final value = rod.toY;
                      final formattedValue = _formatLargeNumber(value);
                      return BarTooltipItem(
                        '${data[groupIndex].itemName}\n'
                            '$formattedValue وحدة',
                        const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      );
                    },
                  ),
                ),
                titlesData: FlTitlesData(
                  show: true,
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        final index = value.toInt();
                        if (index >= 0 && index < data.length) {
                          return Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Tooltip(
                              message: data[index].itemName,
                              child: Text(
                                _getShortName(data[index].itemName),
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          );
                        }
                        return const Text('');
                      },
                      reservedSize: 42,
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 4.0),
                          child: Text(
                            _formatLargeNumber(value),
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: Colors.black54,
                            ),
                          ),
                        );
                      },
                      reservedSize: 50,
                      interval: _getInterval(_getMaxY()),
                    ),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                ),
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  drawHorizontalLine: true,
                  horizontalInterval: _getInterval(_getMaxY()),
                  getDrawingHorizontalLine: (value) {
                    return FlLine(
                      color: Colors.grey[300],
                      strokeWidth: 1,
                    );
                  },
                ),
                borderData: FlBorderData(
                  show: true,
                  border: Border.all(
                    color: Colors.grey[300]!,
                    width: 1,
                  ),
                ),
                barGroups: data.asMap().entries.map((entry) {
                  final index = entry.key;
                  final item = entry.value;
                  return BarChartGroupData(
                    x: index,
                    barRods: [
                      BarChartRodData(
                        toY: item.totalQuantity,
                        fromY: 0,
                        gradient: _getGradient(index),
                        width: 22,
                        borderRadius: BorderRadius.circular(6),
                        backDrawRodData: BackgroundBarChartRodData(
                          show: true,
                          toY: _getMaxY(),
                          fromY: 0,
                          color: Colors.grey[100],
                        ),
                      ),
                    ],
                    // تمت إزالة showingTooltipIndicators لجعل أدوات التلميح تظهر فقط عند التمرير
                  );
                }).toList(),
              ),
            ),
          );
        },
      ),
    );
  }

  double _getMaxY() {
    if (data.isEmpty) return 100;
    final maxQuantity = data.map((e) => e.totalQuantity).reduce((a, b) => a > b ? a : b);
    return (maxQuantity * 1.2).ceilToDouble(); // زيادة 20% للرؤية الأفضل
  }

  String _getShortName(String fullName) {
    if (fullName.length <= 10) return fullName;
    return '${fullName.substring(0, 8)}...';
  }
// دالة لتنسيق الأرقام الكبيرة
  String _formatLargeNumber(double value) {
    if (value >= 1000000) {
      return '${(value / 1000000).toStringAsFixed(1)}M';
    } else if (value >= 1000) {
      return '${(value / 1000).toStringAsFixed(1)}K';
    }
    return value.toInt().toString();
  }

// دالة لحساب الفاصل المناسب للمحور
  double _getInterval(double maxValue) {
    if (maxValue > 1000000) return 500000;
    if (maxValue > 100000) return 50000;
    if (maxValue > 10000) return 5000;
    if (maxValue > 1000) return 500;
    if (maxValue > 100) return 50;
    if (maxValue > 10) return 5;
    return 1;
  }

// دالة لتحسين التدرج اللوني
  LinearGradient _getGradient(int index) {
    final colors = [

      [ colorApp.withOpacity(0.5),colorApp],

    ];

    final colorPair = colors[index % colors.length];
    return LinearGradient(
      colors: [colorPair[0], colorPair[1]],
      begin: Alignment.bottomCenter,
      end: Alignment.topCenter,
    );
  }
}