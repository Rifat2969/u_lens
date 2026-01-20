import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/screens/reports/performance_chart.dart';
import 'package:ubl/screens/reports/performance_trend_chart.dart';
import 'package:ubl/screens/reports/task_completion_chart.dart';

import '../../auth/auth_service.dart';
import '../../models/reports_FS/achievement_model.dart';
import '../../models/reports_FS/performance_model.dart' show PerformanceModel;
import '../../models/reports_FS/task_completion_model.dart';
import '../../models/summary_screen_models/summary_screen_model.dart';
import '../../theme/colors.dart' show DynamicColors;
import '../../theme/custom_calender.dart';
import '../../theme/text_styles.dart';
import 'damaged_items_screen.dart';
import 'lost_items_screen.dart';
import 'outlet_status.dart';

class DailySummaryTab extends StatefulWidget {
  const DailySummaryTab({super.key});

  @override
  State<DailySummaryTab> createState() => _DailySummaryTabState();
}

class _DailySummaryTabState extends State<DailySummaryTab> {
  final List<String> tabNames = ['Today', 'Yesterday', '3 Sep', 'Custom'];
  int _selectedTab = 0;
  final isFS = AuthService.isFS;

  AchievementModel achievementData = AchievementModel.sampleData;
  List<PerformanceModel> performanceMetrics = PerformanceModel.sampleData;
  List<TaskCompletionModel> taskCompletionMetrics = TaskCompletionModel.sampleData;

  final List<double> weeklyValues = [65, 72, 58, 85, 78, 68, 74];
  final List<String> days = ['Sat', 'Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri'];

  List<BarChartGroupData> get weeklyBars {
    return List.generate(7, (i) {
      final isHighlight = i == 3;
      return BarChartGroupData(
        x: i,
        barRods: [
          BarChartRodData(
            toY: weeklyValues[i],
            width: 18,
            color: isHighlight ? DynamicColors.primaryColor : const Color(0xFFE4E8F2),
            borderRadius: BorderRadius.circular(4),
          ),
        ],
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
      child: SingleChildScrollView(
        child: isFS
            ? Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 44.width,
                        padding: const EdgeInsets.all(10),
                        decoration: ShapeDecoration(
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                            side: const BorderSide(width: 1, color: Colors.white),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Column(
                          children: [
                            SizedBox(
                              width: 23.width,
                              child: Text(
                                'Today\'s Achievement',
                                textAlign: TextAlign.center,
                                style: AppTextStyles.bodyText.copyWith(color: DynamicColors.primaryColor),
                              ),
                            ),
                            Text(
                              achievementData.achieved.toString(),
                              textAlign: TextAlign.center,
                              style: AppTextStyles.appbarText.copyWith(color: const Color(0xFF1C1C1E)),
                            ),
                            Text(
                              'of ${achievementData.target} target outlets',
                              textAlign: TextAlign.center,
                              style: AppTextStyles.bodysubtitleText,
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                LinearPercentIndicator(
                                  width: 30.width,
                                  lineHeight: 6.0,
                                  percent: achievementData.percentage / 100,
                                  backgroundColor: const Color(0xFFB4CCF4),
                                  progressColor: DynamicColors.primaryColor,
                                  barRadius: const Radius.circular(10),
                                  animation: true,
                                  animateFromLastPercent: true,
                                  padding: EdgeInsets.zero,
                                ),
                                Spacer(),
                                Text(
                                  '${achievementData.percentage.toStringAsFixed(0)}%',
                                  style: AppTextStyles.bodysubtitleText.copyWith(
                                    fontSize: 12,
                                    color: DynamicColors.primaryColor,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Spacer(),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: ShapeDecoration(
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                            side: const BorderSide(width: 1, color: Colors.white),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        width: 44.width,
                        child: Column(
                          children: [
                            SizedBox(
                              width: 12.width,
                              child: Text(
                                'Strike Rate',
                                textAlign: TextAlign.center,
                                style: AppTextStyles.bodyText.copyWith(color: DynamicColors.primaryColor),
                              ),
                            ),
                            Text(
                              '${achievementData.percentage.toStringAsFixed(0)}%',
                              style: AppTextStyles.appbarText.copyWith(color: Color(0xFF1C1C1E)),
                            ),
                            SizedBox(
                              width: 30.width,
                              child: Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(text: 'Today\'s Performance\n', style: AppTextStyles.bodysubtitleText),
                                    TextSpan(
                                      text: '+5% ',
                                      style: AppTextStyles.bodysubtitleText.copyWith(color: DynamicColors.primaryColor),
                                    ),
                                    TextSpan(text: 'vs yesterday', style: AppTextStyles.bodysubtitleText),
                                  ],
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 1.5.height),

                  PerformanceChart(performanceMetrics: performanceMetrics),
                  SizedBox(height: 1.5.height),
                  TaskCompletionChart(taskCompletionMetrics: taskCompletionMetrics),
                  SizedBox(height: 1.5.height),
                  PerformanceTrendChart(weeklyValues: weeklyValues, days: days, weeklyBars: weeklyBars),
                  SizedBox(height: 1.5.height),
                  const OutletStatus(),
                ],
              )
            : Column(
                children: [
                  SizedBox(
                    height: 4.5.height,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: tabNames.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            if (index == 3) {
                              showModalBottomSheet(
                                context: context,
                                backgroundColor: Colors.transparent,
                                isScrollControlled: true,
                                builder: (context) {
                                  return FractionallySizedBox(
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(vertical: 15),
                                      decoration: const BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                                      ),
                                      child: SafeArea(
                                        child: CustomCalendar(
                                          title: 'Select Date',
                                          selectedDate: null,
                                          onDateSelected: (selectedDate) {
                                            setState(() {
                                              _selectedTab = index;
                                              // You can store selectedDate if needed
                                            });
                                            Navigator.pop(context); // Close the bottom sheet
                                          },
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              );
                            } else {
                              setState(() => _selectedTab = index);
                            }
                          },
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 5),
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            alignment: Alignment.center,
                            decoration: ShapeDecoration(
                              color: _selectedTab == index ? DynamicColors.primaryColor : Colors.white,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
                            ),
                            child: Text(
                              tabNames[index],
                              style: AppTextStyles.secondaryText.copyWith(
                                color: _selectedTab == index ? Colors.white : DynamicColors.primaryColor,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 6.height),
                  Container(
                    decoration: ShapeDecoration(
                      color: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    padding: const EdgeInsets.only(top: 50, left: 5, right: 5, bottom: 5),
                    alignment: Alignment.topCenter,
                    child: Column(
                      children: [
                        CircularPercentIndicator(
                          radius: 16.width,
                          lineWidth: 15,
                          percent: 0.82,
                          progressColor: DynamicColors.primaryColor,
                          backgroundColor: const Color(0xFFE4E8F2),
                          circularStrokeCap: CircularStrokeCap.round,
                          center: Text(
                            '${achievementData.percentage.toStringAsFixed(0)}%',
                            style: AppTextStyles.bodysubtitleText.copyWith(
                              fontSize: 20,
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        SizedBox(height: 4.5.height),
                        Container(
                          padding: const EdgeInsets.all(15),
                          decoration: ShapeDecoration(
                            color: const Color(0xFFEAF2FF),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          child: Column(
                            children: [
                              for (var summaryData in todaysSummaryData)
                                Container(
                                  margin: const EdgeInsets.symmetric(vertical: 5),
                                  child: Row(
                                    children: [
                                      Text(summaryData.title, style: AppTextStyles.secondaryText),
                                      const Spacer(),
                                      Text(summaryData.value.toString(), style: AppTextStyles.secondaryText),
                                    ],
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 3.height),

                  InkWell(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const DamagedItemsScreen()));
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      width: 100.width,
                      height: 6.height,
                      decoration: ShapeDecoration(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text('Damaged Items', style: AppTextStyles.secondaryText),
                          const Spacer(),
                          Text('N/A', textAlign: TextAlign.right, style: AppTextStyles.secondaryText),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 1.5.height),

                  InkWell(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const LostItemsScreen()));
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      width: 100.width,
                      height: 6.height,
                      decoration: ShapeDecoration(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text('Lost Items', style: AppTextStyles.secondaryText),
                          const Spacer(),
                          Text('N/A', textAlign: TextAlign.right, style: AppTextStyles.secondaryText),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
