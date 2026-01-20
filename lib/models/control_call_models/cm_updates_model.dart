class CMVisitCallUpdatesModel {
  final String name;
  final int task;
  final int quality;

  CMVisitCallUpdatesModel({required this.name, required this.task, required this.quality});
}

List<CMVisitCallUpdatesModel> allCMVisitCallUpdates = [
  CMVisitCallUpdatesModel(name: 'John Smith', task: 8, quality: 75),
  CMVisitCallUpdatesModel(name: 'Emma Johnson', task: 5, quality: 82),
  CMVisitCallUpdatesModel(name: 'Michael Brown', task: 10, quality: 90),
  CMVisitCallUpdatesModel(name: 'Sarah Davis', task: 6, quality: 78),
  CMVisitCallUpdatesModel(name: 'David Wilson', task: 7, quality: 85),
  CMVisitCallUpdatesModel(name: 'Jennifer Miller', task: 9, quality: 88),
  CMVisitCallUpdatesModel(name: 'Robert Taylor', task: 4, quality: 79),
  CMVisitCallUpdatesModel(name: 'Lisa Anderson', task: 11, quality: 92),
];
