class TasksModel {
  String tasks;
  String? time; // Optional - only for non-visit tasks
  String location;
  String result;

  TasksModel({required this.tasks, this.time, required this.location, required this.result});
}

List<TasksModel> alltasks = [
  TasksModel(tasks: "Receive Materials", time: "10 am", location: 'Gulshan 2', result: "Completed"),
  TasksModel(tasks: "Visit Keya Store", location: 'Banani', result: "Pending"),
  TasksModel(tasks: "Visit Jonny Store", location: 'Gulshan 1', result: "Pending"),
  TasksModel(tasks: "Receive Materials", time: "2 pm", location: 'Gulshan 2', result: "Completed"),
  TasksModel(tasks: "Visit Swapno", location: 'Banani', result: "Pending"),
];
