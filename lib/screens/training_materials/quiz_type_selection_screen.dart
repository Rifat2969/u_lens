// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/models/training_materials_model/quiz_type_selection_model.dart';
import 'package:ubl/screens/training_materials/text_based_quizzs.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/custom_padding.dart';
import 'package:ubl/theme/text_styles.dart';

import 'quiz_pattern_screen.dart';

class QuizTypeSelectionScreen extends StatefulWidget {
  const QuizTypeSelectionScreen({super.key});

  @override
  State<QuizTypeSelectionScreen> createState() => _QuizTypeSelectionScreenState();
}

class _QuizTypeSelectionScreenState extends State<QuizTypeSelectionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Training Materials'),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: allQuizzes.length,
          itemBuilder: (context, index) {
            var quizzes = allQuizzes[index];
            return Container(
              padding: const EdgeInsets.all(10),
              margin: EdgeInsets.symmetric(vertical: 10),
              decoration: ShapeDecoration(
                color: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    quizzes.quizType,
                    style: AppTextStyles.secondaryText.copyWith(
                      color: DynamicColors.primaryColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 1.height),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                SvgPicture.asset('assets/svg_icons/question.svg'),
                                SizedBox(width: 8),
                                Text('${quizzes.totalQues} Questions', style: AppTextStyles.bodysubtitleText),
                              ],
                            ),
                            SizedBox(height: 5),
                            Row(
                              children: [
                                SvgPicture.asset(
                                  'assets/svg_icons/clock.svg',
                                  height: 24,
                                  color: DynamicColors.primaryColor,
                                ),
                                SizedBox(width: 8),
                                Text('${quizzes.duration} Mins', style: AppTextStyles.bodysubtitleText),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Spacer(),
                      InkWell(
                        onTap: () {
                          if (quizzes.quizType.toLowerCase().contains('video')) {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => QuizPatternScreen()));
                          } else {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => TextBasedQuiz()));
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                          alignment: Alignment.center,
                          decoration: ShapeDecoration(
                            color: const Color(0xFF464892),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          child: Text('Start Quiz', style: AppTextStyles.bodyText.copyWith(color: Colors.white)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
