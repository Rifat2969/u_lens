// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/models/training_materials_model/quiz_question_model.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/custom_padding.dart';
import 'package:ubl/theme/text_styles.dart';

import '../custom_bottom_nav_Bar.dart';

class TextBasedQuiz extends StatefulWidget {
  const TextBasedQuiz({super.key});

  @override
  State<TextBasedQuiz> createState() => _TextBasedQuizState();
}

class _TextBasedQuizState extends State<TextBasedQuiz> {
  int _currentQuestionIndex = 0;
  int? _selectedAnswerIndex;
  int _score = 0;
  final List<int?> _userAnswers = List.filled(4, null);
  bool _isQuizCompleted = false;

  void _selectAnswer(int selectedIndex) {
    setState(() {
      _selectedAnswerIndex = selectedIndex;
    });
  }

  void _submitAnswer() {
    if (_selectedAnswerIndex != null) {
      _userAnswers[_currentQuestionIndex] = _selectedAnswerIndex;

      if (_selectedAnswerIndex == quizQuestions[_currentQuestionIndex].correctAnswerIndex) {
        _score++;
      }

      if (_currentQuestionIndex < quizQuestions.length - 1) {
        setState(() {
          _currentQuestionIndex++;
          _selectedAnswerIndex = null;
        });
      } else {
        setState(() {
          _isQuizCompleted = true;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = quizQuestions[_currentQuestionIndex];

    return Scaffold(
      appBar: CustomAppBar(title: 'Training Materials'),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: _isQuizCompleted ? _buildResultsScreen() : _buildQuizScreen(currentQuestion),
      ),
    );
  }

  Widget _buildQuizScreen(QuizQuestionModel currentQuestion) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Progress indicator
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Question ${_currentQuestionIndex + 1}/${quizQuestions.length}', style: AppTextStyles.bodyTitleText),
            Text(
              '${((_currentQuestionIndex + 1) / quizQuestions.length * 100).toInt()}%',
              style: AppTextStyles.secondaryText,
            ),
          ],
        ),
        SizedBox(height: 2.height),
        LinearProgressIndicator(
          value: (_currentQuestionIndex + 1) / quizQuestions.length,
          backgroundColor: Colors.grey[300],
          color: DynamicColors.primaryColor,
        ),
        SizedBox(height: 3.height),

        // Question
        Text(currentQuestion.question, style: AppTextStyles.bodyTitleText),
        SizedBox(height: 3.height),

        // Options
        Expanded(
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: currentQuestion.options.length,
            itemBuilder: (context, index) {
              final option = currentQuestion.options[index];
              final isSelected = _selectedAnswerIndex == index;

              return InkWell(
                onTap: () => _selectAnswer(index),
                child: Container(
                  width: 100.width,
                  height: 5.5.height,
                  margin: EdgeInsets.only(bottom: 2.height),
                  alignment: Alignment.centerLeft,
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  decoration: ShapeDecoration(
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      side: BorderSide(
                        width: 1,
                        color: isSelected ? DynamicColors.primaryColor : const Color(0xFFBFBFBF),
                      ),
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: Text(
                    option,
                    style: TextStyle(
                      color: isSelected ? DynamicColors.primaryColor : Colors.black87,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _selectedAnswerIndex != null ? _submitAnswer : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: DynamicColors.primaryColor,
              padding: EdgeInsets.symmetric(vertical: 2.height),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: Text(
              _currentQuestionIndex < quizQuestions.length - 1 ? 'Next' : 'Finish Quiz',
              style: AppTextStyles.bodyText.copyWith(color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildResultsScreen() {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  padding: EdgeInsets.all(4.height),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                  child: Column(
                    children: [
                      Text(
                        'Quiz Completed!',
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: DynamicColors.primaryColor),
                      ),
                      SizedBox(height: 2.height),
                      Text(
                        'Your Score: $_score/${quizQuestions.length}',
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                      ),
                      SizedBox(height: 3.height),

                      ...quizQuestions.asMap().entries.map((entry) {
                        final index = entry.key;
                        final question = entry.value;
                        final userAnswer = _userAnswers[index];
                        final isCorrect = userAnswer == question.correctAnswerIndex;

                        return Container(
                          margin: EdgeInsets.only(bottom: 2.height),
                          padding: EdgeInsets.all(3.width),
                          decoration: BoxDecoration(
                            color: isCorrect ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: isCorrect ? Colors.green : Colors.red),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Q${index + 1}: ${question.question}',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: isCorrect ? Colors.green : Colors.red,
                                ),
                              ),
                              SizedBox(height: 1.height),
                              Text(
                                'Your answer: ${userAnswer != null ? question.options[userAnswer] : 'Not answered'}',
                                style: const TextStyle(fontSize: 14),
                              ),
                              if (!isCorrect && userAnswer != null)
                                Text(
                                  'Correct answer: ${question.options[question.correctAnswerIndex]}',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.green,
                                  ),
                                ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 2.height),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (context) => CustomBottomNavBar()),
                (Route<dynamic> route) => false,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: DynamicColors.primaryColor,
              padding: EdgeInsets.symmetric(vertical: 2.height),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: Text('Back to Home', style: AppTextStyles.bodyText.copyWith(color: Colors.white)),
          ),
        ),
      ],
    );
  }
}
