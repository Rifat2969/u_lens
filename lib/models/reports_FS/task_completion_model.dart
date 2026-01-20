class TaskCompletionModel {
  final String title;
  final int achieved;
  final int total;
  final double percentage;

  TaskCompletionModel({required this.title, required this.achieved, required this.total})
    : percentage = (achieved / total) * 100;

  static List<TaskCompletionModel> get sampleData {
    return [
      TaskCompletionModel(title: 'Display Audit', achieved: 120, total: 250),
      TaskCompletionModel(title: 'POSM Execution', achieved: 210, total: 250),
      TaskCompletionModel(title: 'QPDS', achieved: 100, total: 250),
      TaskCompletionModel(title: 'Fixed Asset Tracking', achieved: 180, total: 250),
    ];
  }
}
