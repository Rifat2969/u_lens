import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/screens/custom_bottom_nav_Bar.dart';

import '../../../provider/otp_provider.dart';
import '../../../theme/custom_appBar.dart' show CustomAppBar;
import '../../../theme/custom_buttons.dart' show CustomButtonStyles;
import '../../../theme/text_styles.dart' show AppTextStyles;
import '../../theme/colors.dart';
import '../../theme/custom_padding.dart';

class OTPScreen extends StatefulWidget {
  const OTPScreen({super.key});

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
  late OtpProvider viewModel;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      viewModel.initFocus();
    });
  }

  @override
  void didChangeDependencies() {
    viewModel = Provider.of<OtpProvider>(context);
    super.didChangeDependencies();
  }

  Widget _buildOtpField(int index) {
    return Container(
      alignment: Alignment.center,
      width: 14.width,
      decoration: ShapeDecoration(
        shape: RoundedRectangleBorder(
          side: const BorderSide(width: 1, color: DynamicColors.primaryColor),
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      child: TextField(
        controller: viewModel.controllers[index],
        focusNode: viewModel.focusNodes[index],
        textAlign: TextAlign.center,
        style: AppTextStyles.bodyText.copyWith(
          color: DynamicColors.primaryColor,
          fontSize: 24,
          fontWeight: FontWeight.w500,
        ),
        keyboardType: TextInputType.number,
        maxLength: 1,
        decoration: const InputDecoration(counterText: '', border: InputBorder.none, contentPadding: EdgeInsets.zero),
        onChanged: (value) => viewModel.onTextChanged(index, value),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'OTP Verification'),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Verify your phone number",
              style: AppTextStyles.bodyText.copyWith(fontWeight: FontWeight.w600, color: DynamicColors.primaryColor),
            ),
            SizedBox(height: 1.7.height),
            SizedBox(
              width: 75.6.width,
              child: Text(
                "A code was sent to your registered email. Check your email and enter the code below.",
                style: AppTextStyles.bodysubtitleText,
              ),
            ),
            SizedBox(height: 2.height),

            // OTP Fields
            SizedBox(
              height: 64,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(5, (index) => _buildOtpField(index)),
              ),
            ),

            SizedBox(height: 3.1.height),
            Center(
              child: InkWell(
                onTap: () {
                  viewModel.clearOtp();
                },
                child: Text("02 : 30", style: AppTextStyles.bodysubtitleText),
              ),
            ),

            const Spacer(),
            Center(
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'By continuing, you agree to our ',
                      style: TextStyle(
                        color: const Color(0xFF48484A),
                        fontSize: 12,
                        fontFamily: 'Fustat',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    TextSpan(
                      text: 'Terms & Conditions.',
                      style: TextStyle(
                        color: const Color(0xFF464892),
                        fontSize: 12,
                        fontFamily: 'Fustat',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
            ),

            // Continue Button
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsetsGeometry.all(30),
        child: CustomButtonStyles.fullButton(
          text: "Continue",
          onPressed: () {
            if (!viewModel.isOtpComplete) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text("Please enter the full OTP code")));
              return;
            }

            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const CustomBottomNavBar()));
          },
        ),
      ),
    );
  }
}
