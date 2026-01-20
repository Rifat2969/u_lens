class QuizTypeSelectionModelModel {
  final String quizType;
  final int totalQues;
  final int duration;

  QuizTypeSelectionModelModel({required this.quizType, required this.totalQues, required this.duration});
}

List<QuizTypeSelectionModelModel> allQuizzes = [
  QuizTypeSelectionModelModel(
    quizType: 'Surf Excel GAL PONDS LB New Campaign (Video Based Quiz)',
    totalQues: 4,
    duration: 2,
  ),
  QuizTypeSelectionModelModel(quizType: 'Unilever Bangladesh (Text Based Quiz)', totalQues: 4, duration: 2),
];
