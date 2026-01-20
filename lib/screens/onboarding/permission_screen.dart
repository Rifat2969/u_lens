import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';

import '../../../theme/custom_appBar.dart' show CustomAppBar;
import '../../../theme/custom_buttons.dart' show CustomButtonStyles;
import '../../../theme/text_styles.dart' show AppTextStyles;
import '../../theme/colors.dart';

class PermissionScreen extends StatefulWidget {
  const PermissionScreen({super.key});

  @override
  State<PermissionScreen> createState() => _PermissionScreenState();
}

class _PermissionScreenState extends State<PermissionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: ''),
      backgroundColor: DynamicColors.backgroundColor,
      body: Container(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Permission needed", style: AppTextStyles.title),
            SizedBox(height: 1.7.height), // Keep your title spacing
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(".", style: TextStyle(fontSize: 30)),
                SizedBox(width: 8),
                Text("Your camera", style: AppTextStyles.bodyText),
              ],
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(".", style: TextStyle(fontSize: 30)),
                SizedBox(width: 8),
                Text("Your location", style: AppTextStyles.bodyText),
              ],
            ),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomButtonStyles.whiteHalfButton(
                  text: 'Deny',
                  onPressed: () {
                    // Deny button action
                  },
                ),
                SizedBox(width: 16), // space between buttons
                CustomButtonStyles.blueHalfButton(text: 'Allow', onPressed: () {}),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
