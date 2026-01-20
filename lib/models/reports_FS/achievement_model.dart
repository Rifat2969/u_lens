class AchievementModel {
  final int achieved;
  final int target;
  final double percentage;

  AchievementModel({required this.achieved, required this.target}) : percentage = (achieved / target) * 100;

  static AchievementModel get sampleData {
    return AchievementModel(achieved: 24, target: 30);
  }
}
