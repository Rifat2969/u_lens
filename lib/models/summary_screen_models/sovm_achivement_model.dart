class SovmAchievementModel {
  final String type;
  final int value;

  SovmAchievementModel({required this.type, required this.value});
}

List<SovmAchievementModel> allSovmAchievementData = [
  SovmAchievementModel(type: "Usage Input vs AI Detected qty with in execution window", value: 102),
  SovmAchievementModel(type: "Visited Sch. Scope vs Execution Outlet", value: 102),
  SovmAchievementModel(type: "POSM Durability vs POSM Lifetime Tracking", value: 102),
  SovmAchievementModel(type: "Share of Visibility", value: 102),
];
