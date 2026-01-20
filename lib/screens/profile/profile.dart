import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ubl/auth/auth_service.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/models/profile_models/profile_items_model.dart';
import 'package:ubl/screens/profile/payment_screen.dart';
import 'package:ubl/screens/profile/training_materials_screen.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../models/user/user_model.dart';
import '../teams/my_team.dart';
import 'attendence_screen.dart';
import 'edit_profile.dart';
import 'leave_screen.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});
  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  bool _notificationEnabled = true;
  final isFS = AuthService.isFS;
  late final userProfile = isFS ? allFSProfileItems : allCMProfileItems;
  late final user = isFS ? fsEmployees.first : cmEmployees.first;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: '   Profile', showBackButton: false),
      backgroundColor: DynamicColors.backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 100,
                  height: 100,
                  padding: EdgeInsetsGeometry.all(2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: DynamicColors.primaryColor, width: 2),
                    color: Colors.transparent,
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      'assets/images/user.jpg',
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                    ),
                  ),
                ),
                SizedBox(height: 1.height),
                InkWell(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => EditProfile(name: user.name)));
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(width: 10),
                      Text(user.name, style: AppTextStyles.title.copyWith(color: DynamicColors.primaryColor)),
                      SizedBox(width: 10),
                      Icon(Icons.arrow_forward_ios, size: 15, color: Color(0xFF9575CD)),
                    ],
                  ),
                ),
                isFS
                    ? Text('Field Supervisor', style: AppTextStyles.secondaryText.copyWith(color: Color(0xFF48484A)))
                    : Text(
                        'Customer Merchandiser ',
                        style: AppTextStyles.secondaryText.copyWith(color: Color(0xFF48484A)),
                      ),
                SizedBox(height: 2.5.height),
                Container(
                  width: 100.width,
                  height: 6.height,
                  decoration: ShapeDecoration(
                    color: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    children: [
                      Text('Synced', style: AppTextStyles.secondaryText),
                      const Spacer(),
                      Text('5 mins ago', style: AppTextStyles.secondaryText),
                    ],
                  ),
                ),
                SizedBox(height: 2.5.height),
                Container(
                  width: 100.width,
                  padding: const EdgeInsets.all(20),
                  decoration: ShapeDecoration(
                    color: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: userProfile.length,
                    itemBuilder: (context, index) {
                      final profileItems = userProfile[index];
                      return Column(
                        children: [
                          InkWell(
                            onTap: () {
                              if (index == 0) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => isFS ? MyTeam() : AttendenceScreen()),
                                );
                              } else if (index == 1) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => TrainingMaterialsScreen()),
                                );
                              } else if (index == 2) {
                                Navigator.push(context, MaterialPageRoute(builder: (context) => PaymentScreen()));
                              } else if (index == 3) {
                                Navigator.push(context, MaterialPageRoute(builder: (context) => LeaveScreen()));
                              }
                            },
                            child: isFS
                                ? Row(
                                    children: [
                                      Text(profileItems.title, style: AppTextStyles.secondaryText),
                                      const Spacer(),
                                      if (index == 4) Text('English', style: AppTextStyles.secondaryText),
                                      if (index == 4) const SizedBox(width: 10),
                                      if (index == 4)
                                        SvgPicture.asset('assets/svg_icons/dropdown.svg')
                                      else if (index == 5)
                                        Switch(
                                          value: _notificationEnabled,
                                          onChanged: (value) {
                                            setState(() {
                                              _notificationEnabled = value;
                                            });
                                          },
                                          activeThumbColor: Colors.white,
                                          activeTrackColor: DynamicColors.primaryColor,
                                          inactiveThumbColor: Colors.white,
                                          inactiveTrackColor: DynamicColors.primaryColor,
                                          trackOutlineColor: WidgetStateProperty.resolveWith<Color>((
                                            Set<WidgetState> states,
                                          ) {
                                            return Colors.grey;
                                          }),
                                        )
                                      else
                                        const Icon(Icons.arrow_forward_ios, color: DynamicColors.primaryColor),
                                    ],
                                  )
                                : Row(
                                    children: [
                                      Text(profileItems.title, style: AppTextStyles.secondaryText),
                                      const Spacer(),
                                      if (index == 4) Text('English', style: AppTextStyles.secondaryText),
                                      if (index == 4) const SizedBox(width: 10),
                                      if (index == 4)
                                        SvgPicture.asset('assets/svg_icons/dropdown.svg')
                                      else if (index == 5)
                                        Switch(
                                          value: _notificationEnabled,
                                          onChanged: (value) {
                                            setState(() {
                                              _notificationEnabled = value;
                                            });
                                          },
                                          activeThumbColor: Colors.white,
                                          activeTrackColor: DynamicColors.primaryColor,
                                          inactiveThumbColor: Colors.white,
                                          inactiveTrackColor: DynamicColors.primaryColor,
                                          trackOutlineColor: WidgetStateProperty.resolveWith<Color>((
                                            Set<WidgetState> states,
                                          ) {
                                            return Colors.grey;
                                          }),
                                        )
                                      else
                                        const Icon(Icons.arrow_forward_ios, color: DynamicColors.primaryColor),
                                    ],
                                  ),
                          ),
                          if (index < allCMProfileItems.length - 1) SizedBox(height: 2.height),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
