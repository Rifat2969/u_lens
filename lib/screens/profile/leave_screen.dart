import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/models/profile_models/leave_details_model.dart';
import 'package:ubl/models/profile_models/leave_model.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../../auth/auth_service.dart';
import '../../../theme/custom_buttons.dart' show CustomButtonStyles;
import '../../theme/custom_padding.dart';
import 'leave_apply_screen.dart';

class LeaveScreen extends StatefulWidget {
  const LeaveScreen({super.key});

  @override
  State<LeaveScreen> createState() => _LeaveScreenState();
}

class _LeaveScreenState extends State<LeaveScreen> {
  int selectedIndex = 0;

  final _userLeaves = AuthService.isFS ? allFSLeaves : allCMLeaves;
  final _userLeaveDetails = AuthService.isFS ? allFSLeaveDetails : allCMLeaveDetails;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Leave Request'),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 100.width,
              height: 11.height,
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 30),
              decoration: ShapeDecoration(
                color: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: DynamicColors.primaryColor, width: 4),
                      color: Colors.transparent,
                    ),
                    child: ClipOval(
                      child: Center(
                        child: Column(
                          children: [
                            Text(
                              '4',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: DynamicColors.primaryColor,
                                fontSize: 32,
                                fontFamily: 'Archivo',
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              'Available',
                              style: TextStyle(
                                color: const Color(0xFF5482CC),
                                fontSize: 10,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w400,
                                letterSpacing: 0.10,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 3.width),
                  Text(
                    'You have 4 available leaves',
                    style: AppTextStyles.secondaryText.copyWith(color: DynamicColors.primaryColor),
                  ),
                ],
              ),
            ),
            SizedBox(height: 2.height),
            Text('Here\'re the leaves you took', textAlign: TextAlign.center, style: AppTextStyles.secondaryText),
            SizedBox(height: 2.height),
            Container(
              height: 5.height,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              clipBehavior: Clip.antiAlias,
              decoration: ShapeDecoration(
                color: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
              ),
              child: ListView.builder(
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                itemCount: _userLeaves.length,
                itemBuilder: (context, index) {
                  var leaves = _userLeaves[index];
                  bool isSelected = selectedIndex == index;

                  return InkWell(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10),

                      alignment: Alignment.center,
                      margin: EdgeInsets.only(right: index < _userLeaves.length - 1 ? 10 : 0, top: 2, bottom: 2),
                      decoration: ShapeDecoration(
                        color: isSelected ? DynamicColors.primaryColor : Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
                      ),
                      child: Text(
                        '${leaves.type} (${leaves.days})',
                        style: AppTextStyles.secondaryText.copyWith(
                          color: isSelected ? Colors.white : DynamicColors.primaryColor,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 2.height),
            Flexible(
              child: ListView.builder(
                itemCount: _userLeaveDetails.length,
                itemBuilder: (context, index) {
                  var leaveDetails = _userLeaveDetails[index];
                  return Container(
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    padding: const EdgeInsets.all(10),
                    width: 100.width,
                    height: 11.height,
                    decoration: ShapeDecoration(
                      color: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              leaveDetails.date,
                              style: TextStyle(
                                color: const Color(0xFF1C1C1E),
                                fontSize: 14,
                                fontFamily: 'Fustat',
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 1.height),
                            Text(
                              '${leaveDetails.duration}- ${leaveDetails.type}',
                              style: AppTextStyles.bodysubtitleText,
                            ),
                          ],
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: ShapeDecoration(
                            color: index == 0
                                ? const Color(0xFFACF7B6)
                                : index == 1
                                ? const Color(0xBCFF8B85)
                                : index == 2
                                ? const Color(0xFFACF7B6)
                                : const Color(0xFFACF7B6),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          child: Text(
                            leaveDetails.status,
                            style: AppTextStyles.bodysubtitleText.copyWith(
                              color: index == 0
                                  ? const Color(0xFF004700)
                                  : index == 1
                                  ? const Color(0xFFDF1037)
                                  : index == 2
                                  ? const Color(0xFF004700)
                                  : const Color(0xFF004700),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 20, right: 20, bottom: MediaQuery.of(context).padding.bottom),
        child: CustomButtonStyles.fullButton(
          text: "Apply for new leave",
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => LeaveApplyScreen()));
          },
        ),
      ),
    );
  }
}
