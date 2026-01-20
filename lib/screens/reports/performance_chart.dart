import 'package:flutter/material.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:ubl/extention/number_exe.dart';

import '../../models/reports_FS/performance_model.dart';
import '../../theme/colors.dart';
import '../../theme/text_styles.dart';

class PerformanceChart extends StatefulWidget {
  final List<PerformanceModel> performanceMetrics;

  const PerformanceChart({super.key, required this.performanceMetrics});

  @override
  State<PerformanceChart> createState() => _PerformanceChartState();
}

class _PerformanceChartState extends State<PerformanceChart> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      width: 100.width,
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Performance', style: AppTextStyles.appbarText.copyWith(color: DynamicColors.primaryColor)),
          SizedBox(height: 1.height),
          for (var metric in widget.performanceMetrics)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: Text(metric.title, style: AppTextStyles.secondaryText)),
                    Text('${metric.percentage.toStringAsFixed(0)}%', style: AppTextStyles.secondaryText),
                  ],
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerLeft,
                  child: LinearPercentIndicator(
                    percent: metric.percentage / 100,
                    lineHeight: 7.0,
                    backgroundColor: const Color(0xFFB4CCF4),
                    progressColor: DynamicColors.primaryColor,
                    barRadius: const Radius.circular(10),
                    padding: EdgeInsets.zero,
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
        ],
      ),
    );
  }
}
