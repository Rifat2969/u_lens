import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ubl/screens/AI_result/AI_result_screen.dart';
import 'package:ubl/screens/custom_bottom_nav_Bar.dart';
import 'package:ubl/theme/custom_buttons.dart';
import 'package:ubl/theme/custom_padding.dart';

import '../../extention/number_exe.dart';
import '../../theme/colors.dart';
import '../../theme/text_styles.dart';

class TaskConfrimationScreen extends StatefulWidget {
  const TaskConfrimationScreen({super.key});

  @override
  State<TaskConfrimationScreen> createState() => _TaskConfrimationScreenState();
}

class _TaskConfrimationScreenState extends State<TaskConfrimationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 30.height),

              Container(
                width: 96,
                height: 96,
                padding: const EdgeInsets.all(28),
                decoration: ShapeDecoration(
                  color: const Color(0xFFACF7B6),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(52)),
                ),
                child: SvgPicture.asset('assets/svg_icons/check.svg'),
              ),
              SizedBox(
                width: 45.width,
                child: Text(
                  'You have completed the steps successfully.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: const Color(0xFF464892),
                    fontSize: 16,
                    fontFamily: 'Archivo',
                    fontWeight: FontWeight.w400,
                    height: 1.50,
                    letterSpacing: 0.16,
                  ),
                ),
              ),
              SizedBox(height: 20.height),
              Container(
                padding: EdgeInsetsGeometry.symmetric(horizontal: 8, vertical: 10),
                width: 100.width,
                decoration: ShapeDecoration(
                  color: const Color(0xFFEAF2FF),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your next outlet',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: const Color(0xFF464892),
                        fontSize: 14,
                        fontFamily: 'Archivo',
                        fontWeight: FontWeight.w600,
                        height: 1.71,
                        letterSpacing: 0.14,
                      ),
                    ),
                    SizedBox(height: 1.height),
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 5),
                      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                      decoration: ShapeDecoration(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          InkWell(
                            onTap: () async {},
                            child: CircleAvatar(
                              radius: 25,
                              backgroundColor: const Color(0xFF1A1A1A),
                              backgroundImage: const AssetImage('assets/images/pinned_location.jpg'),
                              onBackgroundImageError: (_, __) {},
                            ),
                          ),
                          const SizedBox(width: 16),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    'Zakir Store (JD97J9)',
                                    style: AppTextStyles.bodyText.copyWith(
                                      color: Color(0xFF1C1C1E),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),

                                  Container(
                                    width: 13,
                                    height: 13,
                                    alignment: Alignment.center,
                                    decoration: const ShapeDecoration(
                                      color: DynamicColors.primaryColor,
                                      shape: OvalBorder(),
                                    ),
                                    child: Text(
                                      'P',
                                      style: TextStyle(color: Colors.white, fontSize: 11, fontFamily: 'Patrick Hand'),
                                    ),
                                  ),
                                ],
                              ),
                              Text('Task: SOVM, SOS, SACHET', style: AppTextStyles.bodysubtitleText),
                              // Removed AnimatedSize and expansion logic per instructions
                            ],
                          ),
                          Spacer(),
                          Icon(Icons.add, color: DynamicColors.primaryColor, size: 25),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 20, right: 20, bottom: MediaQuery.of(context).viewInsets.bottom + 30),
        child: Row(
          children: [
            Expanded(
              child: CustomButtonStyles.whiteHalfButton(
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const CustomBottomNavBar()),
                    (route) => false,
                  );
                },
                text: 'Go back to Home',
                borderColor: Color(0xFFEAF2FF),
              ),
            ),
            SizedBox(width: 2.width),
            Expanded(
              child: CustomButtonStyles.blueHalfButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => AIResultScreen()));
                },
                text: 'Check AI Result',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
