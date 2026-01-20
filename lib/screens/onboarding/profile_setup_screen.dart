import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/screens/onboarding/profile_loading.dart';

import '../../../theme/custom_appBar.dart' show CustomAppBar;
import '../../../theme/custom_buttons.dart' show CustomButtonStyles;
import '../../../theme/text_field_styles.dart' show TextFieldStyles;
import '../../../theme/text_styles.dart' show AppTextStyles;
import '../../theme/colors.dart';
import '../../theme/custom_padding.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: ''),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Setup your profile", style: AppTextStyles.title),
            SizedBox(height: 4.1.height),
            Expanded(
              child: ListView.builder(
                itemCount: 3,
                itemBuilder: (context, index) {
                  late String hintText;
                  switch (index) {
                    case 0:
                      hintText = 'Full Name';
                      break;
                    case 1:
                      hintText = 'Employee ID';
                      break;
                    case 2:
                      hintText = 'Phone Number';
                      break;
                  }
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16.0),
                    child: TextField(
                      cursorColor: Colors.black,
                      style: AppTextStyles.secondaryText,
                      decoration: TextFieldStyles.normalField(labelText: null).copyWith(hintText: hintText),
                    ),
                  );
                },
              ),
            ),
            Spacer(),
            CustomButtonStyles.fullButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => ProfileLoading()));
              },
              text: "Continue",
            ),
          ],
        ),
      ),
    );
  }
}
