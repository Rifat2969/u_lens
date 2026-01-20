class TeamAttendance {
  final int totalCM;
  final int present;
  final int absent;
  final double presentPercentage;
  final double absentPercentage;

  TeamAttendance({required this.totalCM, required this.present, required this.absent})
    : presentPercentage = totalCM > 0 ? (present / totalCM) : 0.0,
      absentPercentage = totalCM > 0 ? (absent / totalCM) : 0.0;
}

TeamAttendance teamAttendance = TeamAttendance(totalCM: 12, present: 7, absent: 5);
