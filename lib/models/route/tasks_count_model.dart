class TasksCountModel {
  final int da;
  final int p;
  final int fat;
  final int qpds;

  TasksCountModel({required this.da, required this.p, required this.fat, required this.qpds});
}

List<TasksCountModel> alltasksCount = [
  TasksCountModel(da: 12, p: 10, fat: 15, qpds: 14),
  TasksCountModel(da: 8, p: 6, fat: 11, qpds: 9),
  TasksCountModel(da: 15, p: 12, fat: 18, qpds: 16),
  TasksCountModel(da: 21, p: 8, fat: 11, qpds: 19),
  TasksCountModel(da: 17, p: 15, fat: 13, qpds: 10),
];
