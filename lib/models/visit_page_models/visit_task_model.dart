class VisitTasksModel {
  String task;
  String requirements;
  VisitTasksModel({required this.task, required this.requirements});
}

List<VisitTasksModel> allTasks = [
  VisitTasksModel(task: "Category Shelf Display", requirements: 'Category Shelf Display'),
  VisitTasksModel(task: "Share of Shelf", requirements: 'Quantity & photo required'),
  VisitTasksModel(task: "Share of Sachet", requirements: 'Quality Perfect Display Store'),
  VisitTasksModel(task: "Share of POSM", requirements: 'Brand, asset type, status'),
];
