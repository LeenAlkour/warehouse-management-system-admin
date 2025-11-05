// widgets/warehouse_chart.dart
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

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
      itemId: json['item_id'] ?? 0,
      itemName: json['item_name'] ?? '',
      totalQuantity: double.parse(json['total_quantity_in_base_unit'] ?? '0.0'),
    );
  }
}

class WarehouseChart extends StatelessWidget {
  final List<WarehouseData> data;

  const WarehouseChart({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) {
      return const Center(
        child: Text('لا توجد بيانات لعرضها'),
      );
    }

    return Card(
      elevation: 4,
      margin: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'كميات المنتجات في المستودع',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 300,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: _getMaxY(),
                  barTouchData: BarTouchData(
                    enabled: true,
                    touchTooltipData: BarTouchTooltipData(
                      getTooltipItem: (group, groupIndex, rod, rodIndex) {
                        return BarTooltipItem(
                          '${data[groupIndex].itemName}\n'
                              '${rod.toY.toStringAsFixed(1)} وحدة',
                          const TextStyle(color: Colors.white),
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
                              child: Text(
                                _getShortName(data[index].itemName),
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            );
                          }
                          return const Text('');
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          return Text(
                            value.toInt().toString(),
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                            ),
                          );
                        },
                        reservedSize: 40,
                      ),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                  ),
                  gridData: const FlGridData(show: true),
                  borderData: FlBorderData(show: false),
                  barGroups: data.asMap().entries.map((entry) {
                    final index = entry.key;
                    final item = entry.value;
                    return BarChartGroupData(
                      x: index,
                      barRods: [
                        BarChartRodData(
                          toY: item.totalQuantity,
                          gradient: _getGradient(index),
                          width: 20,
                          borderRadius: BorderRadius.circular(4),
                          backDrawRodData: BackgroundBarChartRodData(
                            show: true,
                            toY: _getMaxY(),
                            color: Colors.grey[200],
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(height: 16),
            _buildLegend(),
          ],
        ),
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

  LinearGradient _getGradient(int index) {
    final colors = [
      [Colors.blue, Colors.blue.shade700],
      [Colors.green, Colors.green.shade700],
      [Colors.orange, Colors.orange.shade700],
      [Colors.purple, Colors.purple.shade700],
      [Colors.red, Colors.red.shade700],
      [Colors.teal, Colors.teal.shade700],
    ];

    final colorPair = colors[index % colors.length];
    return LinearGradient(
      colors: [colorPair[0], colorPair[1]],
      begin: Alignment.bottomCenter,
      end: Alignment.topCenter,
    );
  }

  Widget _buildLegend() {
    return Wrap(
      spacing: 12,
      runSpacing: 8,
      children: data.asMap().entries.map((entry) {
        final index = entry.key;
        final item = entry.value;
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                gradient: _getGradient(index),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
            const SizedBox(width: 4),
            Text(
              item.itemName,
              style: const TextStyle(fontSize: 12),
              overflow: TextOverflow.ellipsis,
            ),
          ],
        );
      }).toList(),
    );
  }
}

// مثال على كيفية استخدامه
class WarehouseScreen extends StatelessWidget {
  final Map<String, dynamic> jsonData = {
    "status": true,
    "data": [
      {
        "item_id": 1,
        "item_name": "فول معلب",
        "total_quantity_in_base_unit": "120.000"
      },
      {
        "item_id": 2,
        "item_name": "بازلاء مجمدة",
        "total_quantity_in_base_unit": "500.000"
      },
      {
        "item_id": 3,
        "item_name": "أرز بسمتي",
        "total_quantity_in_base_unit": "300.000"
      },
      {
        "item_id": 4,
        "item_name": "سكر",
        "total_quantity_in_base_unit": "250.000"
      },
      {
        "item_id": 5,
        "item_name": "طحين",
        "total_quantity_in_base_unit": "400.000"
      }
    ]
  };

  WarehouseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final warehouseData = (jsonData['data'] as List)
        .map((item) => WarehouseData.fromJson(item))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('مخزون المستودع'),
      ),
      body: WarehouseChart(data: warehouseData),
    );
  }
}