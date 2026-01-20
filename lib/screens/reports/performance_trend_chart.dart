import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';

import '../../theme/colors.dart';
import '../../theme/text_styles.dart';

class PerformanceTrendChart extends StatefulWidget {
  final List<double> weeklyValues;
  final List<String> days;
  final List<BarChartGroupData> weeklyBars;

  const PerformanceTrendChart({super.key, required this.weeklyValues, required this.days, required this.weeklyBars});

  @override
  State<PerformanceTrendChart> createState() => _PerformanceTrendChartState();
}

class _PerformanceTrendChartState extends State<PerformanceTrendChart> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      width: 100.width,
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('Performance Trend', style: AppTextStyles.appbarText.copyWith(color: DynamicColors.primaryColor)),
              const Spacer(),
              Text('(Strike rate %)', style: AppTextStyles.secondaryText),
            ],
          ),
          SizedBox(height: 2.height),

          SizedBox(
            height: 22.height,
            width: 100.width,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                gridData: FlGridData(show: false),
                borderData: FlBorderData(show: false),
                titlesData: FlTitlesData(
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        return Column(
                          children: [
                            SizedBox(height: 2),
                            Text(
                              '${widget.weeklyValues[value.toInt()].toStringAsFixed(0)}%',
                              style: AppTextStyles.secondaryText,
                            ),
                            Text(
                              widget.days[value.toInt()],
                              style: AppTextStyles.secondaryText.copyWith(
                                color: DateTime.now().weekday == (value.toInt() + 1)
                                    ? DynamicColors.primaryColor
                                    : Colors.black,
                              ),
                            ),
                          ],
                        );
                      },
                      reservedSize: 7.height,
                    ),
                  ),
                  leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                barTouchData: BarTouchData(enabled: false),
                barGroups: widget.weeklyBars,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
