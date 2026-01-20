class PerformanceModel {
  final String title;
  final int achieved;
  final int total;
  final double percentage;

  PerformanceModel({required this.title, required this.achieved, required this.total})
    : percentage = (achieved / total) * 100;

  static List<PerformanceModel> get sampleData {
    return [
      PerformanceModel(title: 'Compliance Rate', achieved: 80, total: 100),
      PerformanceModel(title: 'Team Attendance', achieved: 80, total: 100),
    ];
  }
}
