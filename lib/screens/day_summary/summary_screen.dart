// ignore_for_file: non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:ubl/models/summary_screen_models/summary_screen_model.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../extention/number_exe.dart';
import '../../models/summary_screen_models/csd_achivement_model.dart';
import '../../models/summary_screen_models/sos_achivement_model.dart';
import '../../models/summary_screen_models/sost_achivement_model.dart';
import '../../models/summary_screen_models/sovm_achivement_model.dart';

class SummaryScreen extends StatefulWidget {
  const SummaryScreen({super.key});

  @override
  State<SummaryScreen> createState() => _SummaryScreenState();
}

class _SummaryScreenState extends State<SummaryScreen> {
  int _selectedIndex = 0;
  Widget _buildToggle(int index, String label) {
    final bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: Container(
        width: 43.width,
        height: 3.5.height,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
        decoration: ShapeDecoration(
          color: (isSelected ? DynamicColors.primaryColor : Colors.white),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
        child: Text(label, style: TextStyle(color: (isSelected ? Colors.white : DynamicColors.primaryColor))),
      ),
    );
  }

  Widget _buildWorkSummaryContext() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Today's Summary", style: AppTextStyles.bodyTitleText.copyWith(color: Color(0xFF1C1C1E))),
        SizedBox(height: 1.height),
        Container(
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          ),
          padding: EdgeInsetsGeometry.symmetric(horizontal: 20, vertical: 10),
          alignment: Alignment.center,
          child: Column(
            children: [
              SizedBox(height: 1.height),
              CircularPercentIndicator(
                radius: 14.width,
                lineWidth: 13,
                percent: 0.72,
                progressColor: DynamicColors.primaryColor,
                backgroundColor: const Color(0xFFE4E8F2),
                circularStrokeCap: CircularStrokeCap.round,
              ),
              SizedBox(height: 2.height),
              ListView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: todaysSummaryData.length,
                itemBuilder: (context, index) {
                  final data = todaysSummaryData[index];
                  return Row(
                    children: [
                      Text(data.title, style: AppTextStyles.secondaryText),
                      const Spacer(),
                      Text(data.value.toString(), style: AppTextStyles.secondaryText),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
        SizedBox(height: 2.height),
        Text('Last day Summary', style: AppTextStyles.bodyTitleText.copyWith(color: Color(0xFF1C1C1E))),
        SizedBox(height: 1.height),
        Container(
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          ),
          padding: EdgeInsetsGeometry.symmetric(horizontal: 20, vertical: 10),
          child: ListView.builder(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: LastDaySummaryData.length,
            itemBuilder: (context, index) {
              final data = LastDaySummaryData[index];
              return Row(
                children: [
                  Text(data.title, style: AppTextStyles.secondaryText),
                  const Spacer(),
                  Text(data.value.toString(), style: AppTextStyles.secondaryText),
                ],
              );
            },
          ),
        ),
        SizedBox(height: 2.height),
        Text('MTD Summary', style: AppTextStyles.bodyTitleText.copyWith(color: Color(0xFF1C1C1E))),
        SizedBox(height: 1.height),
        Container(
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          ),
          padding: EdgeInsetsGeometry.symmetric(horizontal: 20, vertical: 10),
          child: ListView.builder(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: MTDSummaryData.length,
            itemBuilder: (context, index) {
              final data = MTDSummaryData[index];
              return Row(
                children: [
                  Text(data.title, style: AppTextStyles.secondaryText),
                  const Spacer(),
                  Text(data.value.toString(), style: AppTextStyles.secondaryText),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildKpiSummaryContext() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            children: [
              Text(
                'KPI ',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: const Color(0xFF464892),
                  fontSize: 12,
                  fontFamily: 'Fustat',
                  fontWeight: FontWeight.w600,
                  height: 1.17,
                ),
              ),
              Spacer(),
              Text(
                'Achievement',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: const Color(0xFF464892),
                  fontSize: 12,
                  fontFamily: 'Fustat',
                  fontWeight: FontWeight.w600,
                  height: 1.17,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 1.height),
        Container(
          width: 100.width,
          padding: const EdgeInsets.all(10),
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Share Of Shelf',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: const Color(0xFF464892),
                  fontSize: 12,
                  fontFamily: 'Fustat',
                  fontWeight: FontWeight.w700,
                  height: 1.17,
                ),
              ),
              SizedBox(height: 10),
              ListView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: allSosAchievementData.length,
                itemBuilder: (context, index) {
                  var SosAchievement = allSosAchievementData[index];
                  return Column(
                    children: [
                      Row(
                        children: [
                          Text(SosAchievement.type, style: AppTextStyles.bodysubtitleText),
                          const Spacer(),
                          Text('${SosAchievement.value}%'.toString(), style: AppTextStyles.bodysubtitleText),
                        ],
                      ),
                      SizedBox(height: 1.height),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
        SizedBox(height: 2.height),

        Container(
          width: 100.width,
          padding: const EdgeInsets.all(10),
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Share Of Sachet',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: const Color(0xFF464892),
                  fontSize: 12,
                  fontFamily: 'Fustat',
                  fontWeight: FontWeight.w700,
                  height: 1.17,
                ),
              ),
              SizedBox(height: 10),
              ListView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: allSostAchievementData.length,
                itemBuilder: (context, index) {
                  var SostAchievement = allSostAchievementData[index];
                  return Column(
                    children: [
                      Row(
                        children: [
                          Text(SostAchievement.type, style: AppTextStyles.bodysubtitleText),
                          const Spacer(),
                          Text('${SostAchievement.value}%'.toString(), style: AppTextStyles.bodysubtitleText),
                        ],
                      ),
                      SizedBox(height: 1.height),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
        SizedBox(height: 2.height),

        Container(
          width: 100.width,
          padding: const EdgeInsets.all(10),
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Category Shelf Display',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: const Color(0xFF464892),
                  fontSize: 12,
                  fontFamily: 'Fustat',
                  fontWeight: FontWeight.w700,
                  height: 1.17,
                ),
              ),
              SizedBox(height: 10),
              ListView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: allCsdAchievementData.length,
                itemBuilder: (context, index) {
                  var CsdAchievement = allCsdAchievementData[index];
                  return Column(
                    children: [
                      Row(
                        children: [
                          Text(CsdAchievement.type, style: AppTextStyles.bodysubtitleText),
                          const Spacer(),
                          Text('${CsdAchievement.value}%'.toString(), style: AppTextStyles.bodysubtitleText),
                        ],
                      ),
                      SizedBox(height: 2.height),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
        SizedBox(height: 2.height),

        Container(
          width: 100.width,
          padding: const EdgeInsets.all(10),
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Store Visibility Material',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: const Color(0xFF464892),
                  fontSize: 12,
                  fontFamily: 'Fustat',
                  fontWeight: FontWeight.w700,
                  height: 1.17,
                ),
              ),
              SizedBox(height: 10),
              ListView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: allSovmAchievementData.length,
                itemBuilder: (context, index) {
                  var SovmAchievement = allSovmAchievementData[index];
                  return Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: 50.width,

                            child: Text(
                              SovmAchievement.type,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.bodysubtitleText,
                            ),
                          ),
                          SizedBox(width: 8),
                          Text('${SovmAchievement.value}%', style: AppTextStyles.bodysubtitleText),
                        ],
                      ),
                      SizedBox(height: 2.height),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "Summary"),
      backgroundColor: DynamicColors.backgroundColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 95.width,
                height: 5.height,
                clipBehavior: Clip.antiAlias,
                padding: EdgeInsetsGeometry.all(7),
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                ),
                child: Row(children: [_buildToggle(0, "Work Summary"), _buildToggle(1, "KPI Summary")]),
              ),
              SizedBox(height: 2.height),

              _selectedIndex == 0 ? _buildWorkSummaryContext() : _buildKpiSummaryContext(),
            ],
          ),
        ),
      ),
    );
  }
}
