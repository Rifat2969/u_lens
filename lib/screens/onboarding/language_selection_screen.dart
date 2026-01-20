import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/screens/onboarding/permission_screen.dart';
import 'package:ubl/theme/custom_buttons.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../../theme/custom_appBar.dart' show CustomAppBar;
import '../../theme/colors.dart';

class LanguageSelectionScreen extends StatefulWidget {
  const LanguageSelectionScreen({super.key});

  @override
  State<LanguageSelectionScreen> createState() => _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen> {
  bool _isEnglishSelected = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: ''),
      backgroundColor: DynamicColors.backgroundColor,
      body: Container(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 80.width,
              child: Text('Select your preferred language', style: AppTextStyles.title),
            ),
            SizedBox(height: 3.3.height),
            Row(
              children: [
                _buildCustomRadio(selected: _isEnglishSelected),
                SizedBox(width: 10),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _isEnglishSelected = true;
                    });
                  },
                  child: const Text("English", style: AppTextStyles.secondaryText),
                ),
              ],
            ),
            SizedBox(height: 1.5.height),
            Row(
              children: [
                _buildCustomRadio(selected: !_isEnglishSelected),
                SizedBox(width: 10),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _isEnglishSelected = false;
                    });
                  },
                  child: const Text("Bangla", style: AppTextStyles.secondaryText),
                ),
              ],
            ),
            Spacer(),
            CustomButtonStyles.fullButton(
              text: "Continue", // set the text for this button
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => PermissionScreen()));
              },
            ),
          ],
        ),
      ),
    );
  }
}

Widget _buildCustomRadio({required bool selected}) {
  return Container(
    width: 24,
    height: 24,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      border: Border.all(color: Colors.black, width: 2),
    ),
    child: Center(
      child: selected
          ? Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(color: Colors.black, shape: BoxShape.circle),
            )
          : SizedBox.shrink(),
    ),
  );
}
