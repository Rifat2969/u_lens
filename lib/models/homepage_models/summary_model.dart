class Summary {
  final String data;
  final String value;

  Summary({required this.data, required this.value});
}

class ComplianceData {
  final String label;
  final String value;
  final String changeText;
  final String status;

  ComplianceData({required this.label, required this.value, required this.changeText, required this.status});
}

class DashboardData {
  final int totalOutlets;
  final int visitedOutlets;
  final List<Summary> summaryList;
  final ComplianceData? compliance;

  DashboardData({required this.totalOutlets, required this.visitedOutlets, required this.summaryList, this.compliance});

  double get progressPercentage => totalOutlets == 0 ? 0.0 : visitedOutlets / totalOutlets;

  String get progressText => '$visitedOutlets/$totalOutlets';
}

// Mock Data Source
class MockSummaryData {
  static DashboardData get fsData => DashboardData(
    totalOutlets: 30,
    visitedOutlets: 20, // Example 20/30
    summaryList: [
      Summary(data: "Category Shelf Display", value: '4/12'),
      Summary(data: "Share of Shelf", value: '4/12'),
    ],
    compliance: ComplianceData(
      label: "Team Compliance",
      value: "80%",
      changeText: "+5% vs yesterday",
      status: "Excellent",
    ),
  );

  static DashboardData get cmData => DashboardData(
    totalOutlets: 30,
    visitedOutlets: 20,
    summaryList: [
      Summary(data: "Category Shelf Display", value: '16'),
      Summary(data: "Share of POSM", value: '9'),
      Summary(data: "Share of Shelf", value: '7'),
      Summary(data: "Share of Sachet", value: '12'),
    ],
    // CM might not show compliance box in the same way or might be null
    compliance: null,
  );
}

// Legacy support (to avoid breaking other files immediately if they use these globally)
List<Summary> allCMdata = MockSummaryData.cmData.summaryList;
List<Summary> allFSdata = MockSummaryData.fsData.summaryList;

class TodaySummaryFsModel {
  final String visitCall;
  final int target;
  final int achievement;
  final int achievementAccuracy;

  TodaySummaryFsModel({
    required this.visitCall,
    required this.target,
    required this.achievement,
    required this.achievementAccuracy,
  });
}

List<TodaySummaryFsModel> allTodaySummaryFs = [
  TodaySummaryFsModel(visitCall: 'Control Call', target: 15, achievement: 0, achievementAccuracy: 0),
  TodaySummaryFsModel(visitCall: 'Joint Call', target: 15, achievement: 0, achievementAccuracy: 0),
];
