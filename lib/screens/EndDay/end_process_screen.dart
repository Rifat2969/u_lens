import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/screens/custom_bottom_nav_Bar.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../../theme/colors.dart';
import '../../../theme/custom_buttons.dart' show CustomButtonStyles;

class EndProcessScreen extends StatelessWidget {
  const EndProcessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.backgroundColor,
      body: Center(
        child: SizedBox(
          width: 60.width,
          child: Text(
            'Thank you for your service. Have a good day.',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyText.copyWith(color: DynamicColors.primaryColor),
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 20, right: 20, bottom: MediaQuery.of(context).padding.bottom),
        child: CustomButtonStyles.fullButton(
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const CustomBottomNavBar()),
              (route) => false,
            );
          },
          text: "Done",
        ),
      ),
    );
  }
}
