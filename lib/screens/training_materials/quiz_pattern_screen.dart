import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/screens/training_materials/video_quiz_screen.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/custom_padding.dart';
import 'package:ubl/theme/text_styles.dart';

class QuizPatternScreen extends StatefulWidget {
  const QuizPatternScreen({super.key});

  @override
  State<QuizPatternScreen> createState() => _QuizPatternScreenState();
}

class _QuizPatternScreenState extends State<QuizPatternScreen> {
  void _showStartTrainingBottomSheet() {
    showModalBottomSheet(
      context: context,

      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
        ),
        child: SizedBox(
          height: 40.height,
          child: Column(
            children: [
              Container(
                width: 44,
                height: 4,
                decoration: ShapeDecoration(
                  color: const Color(0xFFDEDEDE),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                ),
              ),
              SizedBox(height: 7.height),

              Text('Start Training Session', style: AppTextStyles.bodyTitleText),
              SizedBox(height: 2.height),
              SizedBox(
                width: 275,
                height: 71,
                child: Text(
                  'Once started, you must complete both the video and all quiz questions before exiting.\n',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: const Color(0xFF48484A),
                    fontSize: 15,
                    fontFamily: 'Archivo',
                    fontWeight: FontWeight.w500,
                    height: 1.60,
                    letterSpacing: 0.15,
                  ),
                ),
              ),
              SizedBox(height: 1.height),
              Text(
                'Are you ready to begin?',
                style: TextStyle(
                  color: const Color(0xFF5482CC),
                  fontSize: 15,
                  fontFamily: 'Archivo',
                  fontWeight: FontWeight.w500,
                  height: 1.60,
                  letterSpacing: 0.15,
                ),
              ),
              SizedBox(height: 1.height),
              Divider(color: Colors.grey, indent: 40, endIndent: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Text('Cancel', style: AppTextStyles.bodyTitleText),
                  ),
                  SizedBox(width: 15.width),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => VideoQuizScreen()));
                    },
                    child: Text(
                      'Start Training',
                      style: AppTextStyles.bodyTitleText.copyWith(color: Color(0xA530D158)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Training Materials'),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: Column(
          children: [
            Container(
              width: 100.width,
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
              decoration: ShapeDecoration(
                color: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text('Ready To Start Training?', style: AppTextStyles.bodyTitleText),
                  SizedBox(height: 1.height),
                  SizedBox(
                    width: 55.width,
                    child: Text(
                      'This interactive training includes 4 quiz questions that will appear during the video. You must watch the entire video and answer a questions correctly to complete the training\n',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.bodysubtitleText,
                    ),
                  ),
                  InkWell(
                    onTap: _showStartTrainingBottomSheet,
                    child: Container(
                      width: 45.width,
                      padding: EdgeInsets.all(10),
                      alignment: Alignment.center,
                      decoration: ShapeDecoration(
                        color: const Color(0xFF464892),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: Text(
                        'Begin Training Session',
                        style: AppTextStyles.bodyText.copyWith(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
