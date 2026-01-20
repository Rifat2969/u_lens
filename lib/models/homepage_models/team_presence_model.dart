class TeamPresenceModel {
  String title;
  int value;

  TeamPresenceModel({required this.title, required this.value});
}

List<TeamPresenceModel> allTeams = [
  TeamPresenceModel(title: "Total CM", value: 12),
  TeamPresenceModel(title: "Present", value: 8),
  TeamPresenceModel(title: "Absent", value: 4),
];
