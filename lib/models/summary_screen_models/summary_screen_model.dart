class SummaryScreenModel {
  String title;
  int value;

  SummaryScreenModel({required this.title, required this.value});
}

List<SummaryScreenModel> todaysSummaryData = [
  SummaryScreenModel(title: "Total Target", value: 20),
  SummaryScreenModel(title: "Completed Call", value: 10),
  SummaryScreenModel(title: "Remaining Call", value: 10),
  SummaryScreenModel(title: "Pending Outlet Call", value: 8),
];
List<SummaryScreenModel> LastDaySummaryData = [
  SummaryScreenModel(title: "Total Target", value: 20),
  SummaryScreenModel(title: "Completed Call", value: 10),
  SummaryScreenModel(title: "Remaining Call", value: 10),
  SummaryScreenModel(title: "Pending Outlet Call", value: 8),
];
List<SummaryScreenModel> MTDSummaryData = [
  SummaryScreenModel(title: "Total Target", value: 20),
  SummaryScreenModel(title: "Completed Call", value: 10),
  SummaryScreenModel(title: "Remaining Call", value: 10),
  SummaryScreenModel(title: "Pending Outlet Call", value: 8),
];
