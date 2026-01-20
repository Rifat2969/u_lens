class CsdAchievementModel {
  final String type;
  final int value;

  CsdAchievementModel({required this.type, required this.value});
}

List<CsdAchievementModel> allCsdAchievementData = [
  CsdAchievementModel(type: "Overall Compliance", value: 102),
  CsdAchievementModel(type: "Variant Compliance", value: 102),
  CsdAchievementModel(type: "Shelf-Talker Visibility", value: 102),
  CsdAchievementModel(type: "Visit Interval Adherence", value: 102),
  CsdAchievementModel(type: "Planogram Adherence", value: 102),
  CsdAchievementModel(type: "Exclusivity", value: 102),
];
