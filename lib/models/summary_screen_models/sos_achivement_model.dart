class SosAchievementModel {
  final String type;
  final int value;

  SosAchievementModel({required this.type, required this.value});
}

List<SosAchievementModel> allSosAchievementData = [
  SosAchievementModel(type: "Share of Shelf", value: 102),
  SosAchievementModel(type: "Shelving Norm Vs SKU Availability", value: 102),
];
