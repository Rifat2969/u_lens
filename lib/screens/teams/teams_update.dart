import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../models/team/teams_model.dart';
import '../../theme/custom_padding.dart';

class TeamsUpdate extends StatefulWidget {
  const TeamsUpdate({super.key});

  @override
  State<TeamsUpdate> createState() => _TeamsUpdateState();
}

class _TeamsUpdateState extends State<TeamsUpdate> {
  int _selectedIndex = 0;
  Widget _buildToggle(int index, String label) {
    final bool isSelected = _selectedIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedIndex = index;
          });
        },
        child: Container(
          width: double.infinity,
          height: 3.5.height,
          alignment: Alignment.center,
          decoration: ShapeDecoration(
            color: (isSelected ? DynamicColors.primaryColor : Colors.white),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          ),
          child: Text(label, style: TextStyle(color: (isSelected ? Colors.white : DynamicColors.primaryColor))),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: '', showBackButton: false),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: Column(
          children: [
            Container(
              width: 90.width,
              height: 5.height,
              clipBehavior: Clip.antiAlias,
              padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
              decoration: ShapeDecoration(
                color: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
              ),
              child: Row(children: [_buildToggle(0, 'Daily'), _buildToggle(1, 'Monthly')]),
            ),
            Expanded(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: teamData.length,
                itemBuilder: (context, index) {
                  final member = teamData[index];
                  return Container(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 25,
                          backgroundColor: const Color(0xFF1A1A1A),
                          backgroundImage: const AssetImage('assets/images/user.jpg'),
                          onBackgroundImageError: (_, _) {},
                        ),
                        SizedBox(width: 3.width),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(member.name, style: AppTextStyles.title.copyWith(color: DynamicColors.primaryColor)),
                            const SizedBox(height: 4),
                            Text(
                              '${member.time} - Outlet: ${member.outletProgress}',
                              style: AppTextStyles.bodysubtitleText,
                            ),
                            SizedBox(height: 1.height),
                            Text('Target: ${member.targetProgress}', style: AppTextStyles.bodysubtitleText),
                            SizedBox(height: 1.height),
                            Text('Non PJP: ${member.nonPjp}', style: AppTextStyles.bodysubtitleText),
                            SizedBox(height: 1.height),
                            Text('PJP: ${member.pjp}', style: AppTextStyles.bodysubtitleText),
                            SizedBox(height: 1.height),
                            Text('Pending: ${member.pending}', style: AppTextStyles.bodysubtitleText),
                          ],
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
    );
  }
}
