// my_summary_screen.dart
import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../extention/number_exe.dart';
import '../../models/my_achievements_model.dart';

class MySummaryScreen extends StatefulWidget {
  const MySummaryScreen({super.key});

  @override
  State<MySummaryScreen> createState() => _MySummaryScreenState();
}

class _MySummaryScreenState extends State<MySummaryScreen> {
  bool _isPresentSelected = true;
  double _attendancePercent = 0.62;

  final List<AchievementModel> _achievementData = allAchievements;

  Widget _buildAttendanceButton({required String label, required bool isActive, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        width: 24.width,
        padding: const EdgeInsets.symmetric(vertical: 6),
        decoration: ShapeDecoration(
          color: isActive ? DynamicColors.primaryColor : Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: DynamicColors.primaryColor, width: 1),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isActive ? Colors.white : DynamicColors.primaryColor,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildAchievementTable(AchievementModel data) {
    return Container(
      margin: EdgeInsets.only(bottom: 2.height),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            data.period,
            style: const TextStyle(color: DynamicColors.primaryColor, fontSize: 12, fontWeight: FontWeight.w600),
          ),
          Table(
            columnWidths: const {
              0: FlexColumnWidth(1.8),
              1: FlexColumnWidth(1.8),
              2: FlexColumnWidth(1.8),
              3: FlexColumnWidth(1),
            },
            children: [
              TableRow(
                children: [
                  _buildTableHeaderCell("Visit Call", isFirstColumn: true),
                  _buildTableHeaderCell("Target"),
                  _buildTableHeaderCell("Achv."),
                  _buildTableHeaderCell("Achv%"),
                ],
              ),
              ...data.items.map(
                (item) => TableRow(
                  children: [
                    _buildTableCell(item.visitCall, isFirstColumn: true, isTitle: true),
                    _buildTableCell(item.target.toString()),
                    _buildTableCell(item.achievement.toString()),
                    _buildTableCell("${(item.achievementPercent * 100).toStringAsFixed(1)}%"),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTableHeaderCell(String text, {bool isFirstColumn = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(
        text,
        style: const TextStyle(color: Color(0xFF5482CC), fontSize: 12, fontWeight: FontWeight.w600),
        textAlign: isFirstColumn ? TextAlign.left : TextAlign.center,
      ),
    );
  }

  Widget _buildTableCell(String text, {bool isTitle = false, bool isFirstColumn = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(
        text,
        style: AppTextStyles.bodysubtitleText,
        textAlign: isFirstColumn ? TextAlign.left : TextAlign.center,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 2.height),
        Row(
          children: [
            SizedBox(width: 30.width),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: ShapeDecoration(
                color: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              ),
              alignment: Alignment.center,
              child: CircularPercentIndicator(
                radius: 10.width,
                lineWidth: 13,
                percent: _attendancePercent,
                progressColor: DynamicColors.primaryColor,
                backgroundColor: const Color(0xFFE4E8F2),
                circularStrokeCap: CircularStrokeCap.round,
                center: Text(
                  "${(_attendancePercent * 100).toInt()}%",
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: DynamicColors.primaryColor),
                ),
              ),
            ),
            SizedBox(width: 4.width),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildAttendanceButton(
                  label: "Present 62%",
                  isActive: _isPresentSelected,
                  onTap: () {
                    setState(() {
                      _attendancePercent = 0.62;
                      _isPresentSelected = true;
                    });
                  },
                ),
                const SizedBox(height: 8),
                _buildAttendanceButton(
                  label: "Absent 38%",
                  isActive: !_isPresentSelected,
                  onTap: () {
                    setState(() {
                      _attendancePercent = 0.38;
                      _isPresentSelected = false;
                    });
                  },
                ),
              ],
            ),
          ],
        ),
        SizedBox(height: 3.height),
        Expanded(
          child: ListView.builder(
            physics: const BouncingScrollPhysics(),
            itemCount: _achievementData.length,
            itemBuilder: (context, index) {
              return _buildAchievementTable(_achievementData[index]);
            },
          ),
        ),
      ],
    );
  }
}
