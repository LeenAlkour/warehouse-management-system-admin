// features/offers_impact/views/widgets/offers_impact_chart.dart
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';import '../../../core/strings/colors.dart';


import 'offer_impact_model.dart';

class OffersImpactChart extends StatefulWidget {
  final List<OfferImpact> offers;

  const OffersImpactChart({super.key, required this.offers});

  @override
  State<OffersImpactChart> createState() => _OffersImpactChartState();
}

class _OffersImpactChartState extends State<OffersImpactChart> {
  int? _touchedIndex;
  bool _hasHugeValues = false;

  @override
  void initState() {
    super.initState();
    _checkForHugeValues();
  }

  void _checkForHugeValues() {
    final maxValue = _calculateMaxY();
    _hasHugeValues = maxValue > 10000;
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isSmallScreen = constraints.maxWidth < 600;
          final isVerySmallScreen = constraints.maxWidth < 400;

          // حساب الأبعاد بشكل ديناميكي
          final chartHeight = isSmallScreen
              ? constraints.maxHeight * 0.7
              : constraints.maxHeight * 0.75;

          final padding = isVerySmallScreen ? 4.0 :
          isSmallScreen ? 8.0 : 16.0;

          final titleFontSize = isVerySmallScreen ? 14.0 :
          isSmallScreen ? 16.0 : 18.0;

          return Container(
            padding: EdgeInsets.all(padding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // العنوان


                // الرسم البياني
                Expanded(
                  child: LineChart(
                    _mainData(constraints),
                  ),
                ),

                // وسيلة الإيضاح
                _buildLegend(isSmallScreen),
              ],
            ),
          );
        },
      ),
    );
  }

  LineChartData _mainData(BoxConstraints constraints) {
    final isSmallScreen = constraints.maxWidth < 600;
    final isVerySmallScreen = constraints.maxWidth < 400;

    final fontSize = isVerySmallScreen ? 8.0 :
    isSmallScreen ? 10.0 : 12.0;

    final reservedSize = isVerySmallScreen ? 35 :
    isSmallScreen ? 40 : 45;

    return LineChartData(
      lineTouchData: LineTouchData(
        enabled: true,
        touchCallback: (FlTouchEvent event, LineTouchResponse? response) {
          if (event is FlPointerHoverEvent && response != null) {
            setState(() {
              _touchedIndex = response.lineBarSpots?.first.spotIndex;
            });
          } else if (event is FlPointerExitEvent) {
            setState(() {
              _touchedIndex = null;
            });
          }
        },
        getTouchedSpotIndicator: (LineChartBarData barData, List<int> indices) {
          return indices.map((index) {
            final isTouched = _touchedIndex == index;
            return TouchedSpotIndicatorData(
              FlLine(
                color: barData.color!.withOpacity(isTouched ? 0.8 : 0.3),
                strokeWidth: isTouched ? 3 : 2,
                dashArray: isTouched ? null : [5, 5],
              ),
              FlDotData(
                show: true,
                getDotPainter: (spot, percent, barData, index) =>
                    FlDotCirclePainter(
                      radius: isTouched ?
                      (isVerySmallScreen ? 5 : 7) :
                      (isVerySmallScreen ? 3 : 5),
                      color: Colors.white,
                      strokeWidth: isVerySmallScreen ? 1.5 : 2,
                      strokeColor: barData.color!,
                    ),
              ),
            );
          }).toList();
        },
        touchTooltipData: LineTouchTooltipData(
          maxContentWidth: constraints.maxWidth * 0.6,
          getTooltipItems: (List<LineBarSpot> touchedSpots) {
            return touchedSpots.map((touchedSpot) {
              final offer = widget.offers[touchedSpot.spotIndex];
              final originalValue = _getOriginalValue(touchedSpot.y, touchedSpot.barIndex, offer);
              final displayValue = _formatNumberForDisplay(originalValue);
              String period;

              switch (touchedSpot.barIndex) {
                case 0:
                  period = 'قبل العرض';
                  break;
                case 1:
                  period = 'أثناء العرض';
                  break;
                case 2:
                  period = 'بعد العرض';
                  break;
                default:
                  period = '';
              }

              return LineTooltipItem(
                '${offer.description}\n'
                    '$period: $displayValue\n'
                    'الزيادة: ${offer.increasePercent}%',
                TextStyle(
                  color: Colors.white,
                  fontSize: isVerySmallScreen ? 10 : 12,
                ),
              );
            }).toList();
          },
        ),
      ),
      gridData: FlGridData(
        show: !isVerySmallScreen,
        drawVerticalLine: false,
        horizontalInterval: _calculateInterval(_calculateMaxY()),
        getDrawingHorizontalLine: (value) {
          return FlLine(
            color: Colors.grey[200],
            strokeWidth: 1,
            dashArray: [5, 5],
          );
        },
      ),
      titlesData: FlTitlesData(
        show: true,
        rightTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        topTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: false,
            reservedSize: isVerySmallScreen ? 25 : 30,
            getTitlesWidget: (value, meta) {
              if (value.toInt() == widget.offers.length ~/ 2) {
                return Padding(
                  padding: EdgeInsets.only(top: isVerySmallScreen ? 4.0 : 8.0),
                  child: Text(
                    'العروض',
                    style: TextStyle(
                      fontSize: isVerySmallScreen ? 9 : 11,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF2C3E50),
                    ),
                  ),
                );
              }
              return const SizedBox();
            },
          ),
        ),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            interval: _calculateInterval(_calculateMaxY()),
            getTitlesWidget: (value, meta) {
              final displayValue = _formatNumberForDisplay(value);
              return Text(
                displayValue,
                style: TextStyle(
                  fontSize: fontSize,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF7F8C8D),
                ),
              );
            },
          ),
        ),
      ),
      borderData: FlBorderData(
        show: true,
        border: Border.all(
          color: const Color(0xFFECF0F1),
          width: isVerySmallScreen ? 1.0 : 1.5,
        ),
      ),
      minX: 0,
      maxX: widget.offers.isNotEmpty ? widget.offers.length.toDouble() - 1 : 0,
      minY: 0,
      maxY: _calculateMaxY(),
      lineBarsData: [
        _salesBeforeData(constraints),
        _salesDuringData(constraints),
        _salesAfterData(constraints),
      ],
    );
  }

  LineChartBarData _salesBeforeData(BoxConstraints constraints) {
    final isVerySmallScreen = constraints.maxWidth < 400;

    return LineChartBarData(
      spots: widget.offers.asMap().entries.map((entry) {
        final value = _hasHugeValues
            ? entry.value.salesBefore / _getDivisor()
            : entry.value.salesBefore;
        return FlSpot(entry.key.toDouble(), value);
      }).toList(),
      isCurved: constraints.maxWidth > 400,
      curveSmoothness: 0.3,
      color: const Color(0xFF95A5A6),
      barWidth: isVerySmallScreen ? 2.0 : 2.5,
      isStrokeCapRound: true,
      dotData: FlDotData(
        show: !isVerySmallScreen,
        getDotPainter: (spot, percent, barData, index) {
          final isTouched = _touchedIndex == index;
          return FlDotCirclePainter(
            radius: isTouched ?
            (isVerySmallScreen ? 5 : 6) :
            (isVerySmallScreen ? 3 : 4),
            color: Colors.white,
            strokeWidth: isVerySmallScreen ? 1.5 : 2,
            strokeColor: const Color(0xFF95A5A6),
          );
        },
      ),
      shadow: const Shadow(
        color: Color(0x6095A5A6),
        blurRadius: 8,
        offset: Offset(0, 2),
      ),
      belowBarData: BarAreaData(
        show: false,
      ),
    );
  }

  LineChartBarData _salesDuringData(BoxConstraints constraints) {
    final isVerySmallScreen = constraints.maxWidth < 400;

    return LineChartBarData(
      spots: widget.offers.asMap().entries.map((entry) {
        final value = _hasHugeValues
            ? entry.value.salesDuring / _getDivisor()
            : entry.value.salesDuring;
        return FlSpot(entry.key.toDouble(), value);
      }).toList(),
      isCurved: constraints.maxWidth > 400,
      curveSmoothness: 0.3,
      color: colorApp,
      barWidth: isVerySmallScreen ? 3.0 : 3.5,
      isStrokeCapRound: true,
      dotData: FlDotData(
        show: !isVerySmallScreen,
        getDotPainter: (spot, percent, barData, index) {
          final isTouched = _touchedIndex == index;
          return FlDotCirclePainter(
            radius: isTouched ?
            (isVerySmallScreen ? 6 : 7) :
            (isVerySmallScreen ? 4 : 5),
            color: Colors.white,
            strokeWidth: isVerySmallScreen ? 2.0 : 2.5,
            strokeColor: const Color(0xFF3498DB),
          );
        },
      ),
      shadow: const Shadow(
        color: Color(0x603498DB),
        blurRadius: 10,
        offset: Offset(0, 3),
      ),
      belowBarData: BarAreaData(
        show: true,
        color: const Color(0x203498DB),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0x403498DB),
            const Color(0x103498DB),
          ],
        ),
      ),
    );
  }

  LineChartBarData _salesAfterData(BoxConstraints constraints) {
    final isVerySmallScreen = constraints.maxWidth < 400;

    return LineChartBarData(
      spots: widget.offers.asMap().entries.map((entry) {
        final value = _hasHugeValues
            ? entry.value.salesAfter / _getDivisor()
            : entry.value.salesAfter;
        return FlSpot(entry.key.toDouble(), value);
      }).toList(),
      isCurved: constraints.maxWidth > 400,
      curveSmoothness: 0.3,
      color: Colors.lightGreen,
      barWidth: isVerySmallScreen ? 2.0 : 2.5,
      isStrokeCapRound: true,
      dotData: FlDotData(
        show: !isVerySmallScreen,
        getDotPainter: (spot, percent, barData, index) {
          final isTouched = _touchedIndex == index;
          return FlDotCirclePainter(
            radius: isTouched ?
            (isVerySmallScreen ? 5 : 6) :
            (isVerySmallScreen ? 3 : 4),
            color: Colors.white,
            strokeWidth: isVerySmallScreen ? 1.5 : 2,
            strokeColor: Colors.lightGreen,
          );
        },
      ),
      shadow: const Shadow(
        color: Colors.lightGreen,
        blurRadius: 8,
        offset: Offset(0, 2),
      ),
      belowBarData: BarAreaData(
        show: false,
      ),
    );
  }

  double _calculateMaxY() {
    if (widget.offers.isEmpty) return 100;

    double maxValue = 0;
    for (var offer in widget.offers) {
      maxValue = maxValue > offer.salesBefore ? maxValue : offer.salesBefore;
      maxValue = maxValue > offer.salesDuring ? maxValue : offer.salesDuring;
      maxValue = maxValue > offer.salesAfter ? maxValue : offer.salesAfter;
    }

    if (maxValue > 1000000) {
      return (maxValue / 1000000 * 1.15).ceilToDouble();
    } else if (maxValue > 1000) {
      return (maxValue / 1000 * 1.15).ceilToDouble();
    }

    return (maxValue * 1.15).ceilToDouble();
  }

  double _getDivisor() {
    final maxValue = _calculateMaxY();
    if (maxValue > 1000000) return 1000000;
    if (maxValue > 1000) return 1000;
    return 1;
  }

  String _getUnitLabel() {
    final divisor = _getDivisor();
    if (divisor == 1000000) return 'مليون';
    if (divisor == 1000) return 'ألف';
    return '';
  }

  double _getOriginalValue(double displayedValue, int barIndex, OfferImpact offer) {
    final divisor = _getDivisor();
    switch (barIndex) {
      case 0: return offer.salesBefore;
      case 1: return offer.salesDuring;
      case 2: return offer.salesAfter;
      default: return displayedValue * divisor;
    }
  }

  String _formatNumberForDisplay(double value) {
    if (_hasHugeValues) {
      final divisor = _getDivisor();
      final dividedValue = value / divisor;

      if (divisor == 1000000) {
        return '${dividedValue.toStringAsFixed(1)}M';
      } else if (divisor == 1000) {
        return '${dividedValue.toStringAsFixed(1)}K';
      }
    }

    if (value >= 1000) {
      return '${(value / 1000).toStringAsFixed(1)}K';
    }
    return value.toInt().toString();
  }

  double _calculateInterval(double maxValue) {
    if (maxValue > 100) return 20;
    if (maxValue > 50) return 10;
    if (maxValue > 20) return 5;
    if (maxValue > 10) return 2;
    return 1;
  }

  Widget _buildLegend(bool isSmallScreen) {
    final isVerySmallScreen = isSmallScreen && MediaQuery.of(context).size.width < 400;
    final spacing = isVerySmallScreen ? 8.0 : 20.0;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _LegendItem(
          color: const Color(0xFF95A5A6),
          text: 'قبل العرض',
          isSmall: isVerySmallScreen,
        ),
        SizedBox(width: spacing),
        _LegendItem(
          color: colorApp,
          text: 'أثناء العرض',
          isSmall: isVerySmallScreen,
        ),
        SizedBox(width: spacing),
        _LegendItem(
          color:Colors.lightGreen,
          text: 'بعد العرض',
          isSmall: isVerySmallScreen,
        ),
      ],
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String text;
  final bool isSmall;

  const _LegendItem({
    required this.color,
    required this.text,
    this.isSmall = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: isSmall ? 8 : 12,
          vertical: isSmall ? 4 : 6
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: isSmall ? 9 : 11,
          fontWeight: FontWeight.w500,
          color: color,
        ),
      ),
    );
  }
}