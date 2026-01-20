class AchievementModel {
  final String period;
  final List<AchievementItem> items;

  AchievementModel({required this.period, required this.items});
}

class AchievementItem {
  final String visitCall;
  final int target;
  final int achievement;

  AchievementItem({required this.visitCall, required this.target, required this.achievement});

  double get achievementPercent => target > 0 ? (achievement / target) : 0.0;
}

// Define allAchievements list
List<AchievementModel> allAchievements = [
  AchievementModel(
    period: "Today's Achievement",
    items: [
      AchievementItem(visitCall: "Control Call", target: 25, achievement: 5),
      AchievementItem(visitCall: "Joint Call", target: 27, achievement: 9),
      AchievementItem(visitCall: "Merchandiser Performance", target: 40, achievement: 27),
    ],
  ),
  AchievementModel(
    period: "Last Day's Achievement",
    items: [
      AchievementItem(visitCall: "Control Call", target: 30, achievement: 12),
      AchievementItem(visitCall: "Joint Call", target: 35, achievement: 18),
      AchievementItem(visitCall: "Merchandiser Performance", target: 45, achievement: 32),
    ],
  ),
  AchievementModel(
    period: "Monthly Achievement (MTD)",
    items: [
      AchievementItem(visitCall: "Control Call", target: 150, achievement: 89),
      AchievementItem(visitCall: "Joint Call", target: 180, achievement: 112),
      AchievementItem(visitCall: "Merchandiser Performance", target: 220, achievement: 187),
    ],
  ),
];
