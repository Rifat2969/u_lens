import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../../theme/custom_buttons.dart' show CustomButtonStyles;
import 'end_process_screen.dart';

class ReportSuccessScreen extends StatelessWidget {
  const ReportSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.backgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 10.height, // set width equal to height for a circle
              height: 10.height,
              decoration: BoxDecoration(color: const Color(0xFFACF7B6), shape: BoxShape.circle),
              child: Center(child: Icon(Icons.check_rounded, color: Colors.green, size: 40)),
            ),
            SizedBox(height: 2.height),
            Text(
              'Your report was submitted successfully.\nThank you.',
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyText.copyWith(color: DynamicColors.primaryColor),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 20, right: 20, bottom: MediaQuery.of(context).padding.bottom),
        child: CustomButtonStyles.fullButton(
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => EndProcessScreen()));
          },
          text: "Done",
        ),
      ),
    );
  }
}
