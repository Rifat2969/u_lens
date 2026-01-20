// quiz_question_model.dart
class QuizQuestionModel {
  final String question;
  final List<String> options;
  final int correctAnswerIndex;

  QuizQuestionModel({required this.question, required this.options, required this.correctAnswerIndex});
}

// Quiz questions data
List<QuizQuestionModel> quizQuestions = [
  QuizQuestionModel(
    question: "What is the primary purpose of a control call?",
    options: [
      "To monitor competitor activities",
      "To supervise and guide field staff",
      "To check inventory levels",
      "To collect payments from customers",
    ],
    correctAnswerIndex: 1,
  ),
  QuizQuestionModel(
    question: "Which of the following is NOT a key objective of joint calls?",
    options: [
      "Skill development of field staff",
      "Building relationships with retailers",
      "Direct sales to end consumers",
      "Market intelligence gathering",
    ],
    correctAnswerIndex: 2,
  ),
  QuizQuestionModel(
    question: "What does FAT stand for in sales terminology?",
    options: [
      "Field Activity Tracking",
      "First Available Time",
      "Free Alongside Truck",
      "Financial Accountability Tool",
    ],
    correctAnswerIndex: 0,
  ),
  QuizQuestionModel(
    question: "What is the main purpose of QPDS?",
    options: [
      "Quality Product Display Standards",
      "Quarterly Performance Development System",
      "Quick Product Delivery Service",
      "Quality Price Data System",
    ],
    correctAnswerIndex: 0,
  ),
];
