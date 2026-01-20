class LeaveModel {
  final String type;
  final int days;

  LeaveModel({required this.type, required this.days});
}

List<LeaveModel> allCMLeaves = [
  LeaveModel(type: "All", days: 30),
  LeaveModel(type: "Sick", days: 10),
  LeaveModel(type: "Casual", days: 7),
  LeaveModel(type: "Annual", days: 13),
];
List<LeaveModel> allFSLeaves = [
  LeaveModel(type: "All", days: 28),
  LeaveModel(type: "Sick", days: 8),
  LeaveModel(type: "Casual", days: 3),
  LeaveModel(type: "Annual", days: 9),
];
