import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/models/training_materials_model/quiz_question_model.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../theme/colors.dart';
import '../custom_bottom_nav_Bar.dart';

class VideoBasedQuiz extends StatefulWidget {
  const VideoBasedQuiz({super.key});

  @override
  State<VideoBasedQuiz> createState() => _VideoBasedQuizState();
}

class _VideoBasedQuizState extends State<VideoBasedQuiz> {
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

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      height: 55.height,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
      ),
      child: _isQuizCompleted
          ? SizedBox(
              height: 55.height,
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            'Quiz Results',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: DynamicColors.primaryColor,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Your score: $_score/${quizQuestions.length}',
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black),
                          ),
                          const SizedBox(height: 20),
                          ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: quizQuestions.length,
                            itemBuilder: (context, index) {
                              final question = quizQuestions[index];
                              final userAnswer = _userAnswers[index];
                              final isCorrect = userAnswer == question.correctAnswerIndex;
                              return Container(
                                margin: const EdgeInsets.only(bottom: 16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Q${index + 1}: ${question.question}',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      'Your answer: ${userAnswer != null ? question.options[userAnswer] : 'Not answered'}',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: isCorrect ? DynamicColors.primaryColor : Colors.red,
                                      ),
                                    ),
                                    if (!isCorrect)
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
                            },
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
                    child: SizedBox(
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
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text(
                          'Continue',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Quiz Time!',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: DynamicColors.primaryColor),
                      ),
                      Text(
                        '${_currentQuestionIndex + 1}/${quizQuestions.length}',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.grey),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Divider(),
                  const SizedBox(height: 20),

                  // Question
                  Text(currentQuestion.question, style: AppTextStyles.bodyTitleText),
                  const SizedBox(height: 25),

                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: currentQuestion.options.length,
                    itemBuilder: (context, index) {
                      final option = currentQuestion.options[index];
                      final isSelected = _selectedAnswerIndex == index;

                      return InkWell(
                        onTap: () {
                          _selectAnswer(index);
                        },
                        child: Row(
                          children: [
                            Checkbox(
                              value: isSelected,
                              onChanged: (bool? value) {
                                _selectAnswer(index);
                              },
                              activeColor: DynamicColors.primaryColor,
                            ),
                            Flexible(
                              child: Text(
                                option,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: isSelected ? DynamicColors.primaryColor : Colors.black87,
                                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _selectedAnswerIndex != null ? _submitAnswer : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: DynamicColors.primaryColor,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        disabledBackgroundColor: Colors.grey.shade300,
                      ),
                      child: Text(
                        _currentQuestionIndex < quizQuestions.length - 1 ? 'Submit Answer' : 'Finish Quiz',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
