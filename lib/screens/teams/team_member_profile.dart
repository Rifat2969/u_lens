import 'package:flutter/material.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/custom_padding.dart';

import '../../extention/number_exe.dart';
import '../../models/user/user_model.dart';
import '../../theme/colors.dart';
import '../../theme/text_styles.dart';

class TeamMemberProfile extends StatefulWidget {
  final UserModel user;
  const TeamMemberProfile({super.key, required this.user});

  @override
  State<TeamMemberProfile> createState() => _TeamMemberProfileState();
}

class _TeamMemberProfileState extends State<TeamMemberProfile> {
  @override
  Widget build(BuildContext context) {
    final user = widget.user;
    return Scaffold(
      appBar: CustomAppBar(title: 'Team Member Profile'),
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              padding: EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: DynamicColors.primaryColor, width: 2),
                color: Colors.transparent,
              ),
              child: ClipOval(
                child: Image.asset(user.photo, fit: BoxFit.cover, width: double.infinity, height: double.infinity),
              ),
            ),
            SizedBox(height: 1.height),
            Text(user.name, style: AppTextStyles.title.copyWith(color: DynamicColors.primaryColor)),
            SizedBox(height: 5),
            Text('Field Supervisor', style: AppTextStyles.secondaryText.copyWith(color: Color(0xFF48484A))),
            Text(
              'Joined ${user.joinDate}',
              style: TextStyle(
                color: const Color(0xFF48484A),
                fontSize: 12,
                fontFamily: 'Fustat',
                fontWeight: FontWeight.w400,
                height: 2.33,
              ),
            ),
            SizedBox(height: 3.height),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              width: 100.width,
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text('Employee ID', style: AppTextStyles.secondaryText),
                      Spacer(),
                      Text(user.employeeId, style: AppTextStyles.secondaryText),
                    ],
                  ),
                  SizedBox(height: 2.height),
                  Row(
                    children: [
                      Text('Email', style: AppTextStyles.secondaryText),
                      Spacer(),
                      Text(user.email, style: AppTextStyles.secondaryText),
                    ],
                  ),
                  SizedBox(height: 2.height),
                  Row(
                    children: [
                      Text('Phone', style: AppTextStyles.secondaryText),
                      Spacer(),
                      Text(user.phoneNumber, style: AppTextStyles.secondaryText),
                    ],
                  ),
                  SizedBox(height: 2.height),
                  Row(
                    children: [
                      Text('Region', style: AppTextStyles.secondaryText),
                      Spacer(),
                      Text(user.region, style: AppTextStyles.secondaryText),
                    ],
                  ),
                  SizedBox(height: 2.height),
                  Row(
                    children: [
                      Text('Town', style: AppTextStyles.secondaryText),
                      Spacer(),
                      Text(user.territory, style: AppTextStyles.secondaryText),
                    ],
                  ),
                  SizedBox(height: 2.height),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
