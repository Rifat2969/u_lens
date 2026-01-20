// team_summary_screen.dart
import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../extention/number_exe.dart';
import '../../models/team_attendence_model.dart';
import '../../models/teams_achievements_model.dart';

class TeamSummaryScreen extends StatefulWidget {
  const TeamSummaryScreen({super.key});

  @override
  State<TeamSummaryScreen> createState() => _TeamSummaryScreenState();
}

class _TeamSummaryScreenState extends State<TeamSummaryScreen> {
  bool _isPresentSelected = true;
  double _attendancePercent = 0.0;

  final List<TeamMember> _teamMembers = teamMembers;
  final TeamAttendance _teamAttendance = teamAttendance;

  @override
  void initState() {
    super.initState();
    _attendancePercent = _teamAttendance.presentPercentage;
  }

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

  Widget _buildTeamSummaryTable() {
    return Container(
      margin: EdgeInsets.only(bottom: 2.height),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Table Title
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(
              "My Team Summary",
              style: TextStyle(color: DynamicColors.primaryColor, fontSize: 14, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),

          // Table
          Table(
            columnWidths: const {
              0: FlexColumnWidth(2.0),
              1: FlexColumnWidth(1.5),
              2: FlexColumnWidth(1.2),
              3: FlexColumnWidth(1.3),
            },
            children: [
              TableRow(
                children: [
                  _buildTableHeaderCell("CM Name", isFirstColumn: true),
                  _buildTableHeaderCell("Target Shop"),
                  _buildTableHeaderCell("Achv."),
                  _buildTableHeaderCell("Achv%"),
                ],
              ),
              ..._teamMembers.map(
                (member) => TableRow(
                  children: [
                    _buildTableCell(member.cmName, isFirstColumn: true, isTitle: true),
                    _buildTableCell(member.targetShop.toString()),
                    _buildTableCell(member.achievement.toString()),
                    _buildTableCell("${(member.achievementPercent * 100).toStringAsFixed(1)}%"),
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
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(
        text,
        style: isTitle
            ? const TextStyle(color: Colors.black87, fontSize: 12, fontWeight: FontWeight.w500)
            : AppTextStyles.bodysubtitleText,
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
                  label: "Present ${(_teamAttendance.presentPercentage * 100).toInt()}%",
                  isActive: _isPresentSelected,
                  onTap: () {
                    setState(() {
                      _attendancePercent = _teamAttendance.presentPercentage;
                      _isPresentSelected = true;
                    });
                  },
                ),
                const SizedBox(height: 8),
                _buildAttendanceButton(
                  label: "Absent ${(_teamAttendance.absentPercentage * 100).toInt()}%",
                  isActive: !_isPresentSelected,
                  onTap: () {
                    setState(() {
                      _attendancePercent = _teamAttendance.absentPercentage;
                      _isPresentSelected = false;
                    });
                  },
                ),
              ],
            ),
          ],
        ),

        SizedBox(height: 3.height),
        Container(
          padding: EdgeInsets.all(15),
          margin: EdgeInsets.only(bottom: 2.height),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                children: [
                  Text("Total CM", style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                  SizedBox(height: .4.height),
                  Text(
                    _teamAttendance.totalCM.toString(),
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: DynamicColors.primaryColor),
                  ),
                ],
              ),
              Container(height: 30, width: 1, color: Colors.grey[300]),
              Column(
                children: [
                  Text("Present", style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                  SizedBox(height: .4.height),
                  Text(
                    _teamAttendance.present.toString(),
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green),
                  ),
                ],
              ),
              Container(height: 30, width: 1, color: Colors.grey[300]),
              Column(
                children: [
                  Text("Absent", style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                  SizedBox(height: .4.height),
                  Text(
                    _teamAttendance.absent.toString(),
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.red),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 2.height),
        Expanded(
          child: SingleChildScrollView(physics: const BouncingScrollPhysics(), child: _buildTeamSummaryTable()),
        ),
      ],
    );
  }
}
