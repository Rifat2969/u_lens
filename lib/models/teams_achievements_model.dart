// team_summary_model.dart
class TeamMember {
  final String cmName;
  final int targetShop;
  final int achievement;
  final double achievementPercent;

  TeamMember({required this.cmName, required this.targetShop, required this.achievement})
    : achievementPercent = targetShop > 0 ? (achievement / targetShop) : 0.0;
}

// Team summary data
List<TeamMember> teamMembers = [
  TeamMember(cmName: "John Smith", targetShop: 25, achievement: 20),
  TeamMember(cmName: "Sarah Johnson", targetShop: 30, achievement: 28),
  TeamMember(cmName: "Mike Davis", targetShop: 22, achievement: 18),
  TeamMember(cmName: "Emily Wilson", targetShop: 35, achievement: 32),
  TeamMember(cmName: "David Brown", targetShop: 28, achievement: 25),
  TeamMember(cmName: "Lisa Anderson", targetShop: 32, achievement: 30),
  TeamMember(cmName: "Robert Taylor", targetShop: 26, achievement: 22),
  TeamMember(cmName: "Jennifer Lee", targetShop: 29, achievement: 27),
  TeamMember(cmName: "Emily Wilson", targetShop: 35, achievement: 32),
  TeamMember(cmName: "David Brown", targetShop: 28, achievement: 25),
  TeamMember(cmName: "Lisa Anderson", targetShop: 32, achievement: 30),
  TeamMember(cmName: "Robert Taylor", targetShop: 26, achievement: 22),
  TeamMember(cmName: "Jennifer Lee", targetShop: 29, achievement: 27),
];
