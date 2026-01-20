class VisitCallArealModel {
  String location;
  String counts;

  VisitCallArealModel({required this.location, required this.counts});
}

List<VisitCallArealModel> allVisitCallAreas = [
  VisitCallArealModel(location: "Gulshan 1", counts: '12 Outlets - 10 Visited'),
  VisitCallArealModel(location: "Gulshan 2", counts: '12 Outlets - 10 Visited'),
  VisitCallArealModel(location: "Banani", counts: '12 Outlets - 10 Visited'),
];

class TasksModel {
  String task;
  String requirements;
  TasksModel({required this.task, required this.requirements});
}

List<TasksModel> allTasks = [
  TasksModel(task: "Category Shelf Display", requirements: 'Photo evidence required'),
  TasksModel(task: "POSM", requirements: 'Brand, asset type, status'),
  TasksModel(task: "Share of Shelf", requirements: 'Quantity & photo required'),
  TasksModel(task: "Share of Sachet", requirements: 'Quality Perfect Display Store'),
];
