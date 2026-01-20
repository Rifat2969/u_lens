class TeamAttendanceModel {
  final String photo;
  final String name;
  final String date;
  final String time;
  final String locationStatus;
  final String facialStatus;
  final String attendenceStatus;

  TeamAttendanceModel({
    required this.photo,
    required this.name,
    required this.date,
    required this.time,
    required this.locationStatus,
    required this.facialStatus,
    required this.attendenceStatus,
  });
}

final List<TeamAttendanceModel> allTeamAttendanceData = [
  TeamAttendanceModel(
    photo: 'assets/images/user_1.jpg',
    name: 'John Doe',
    date: '20 Dec 2025',
    time: '09:10 am',
    locationStatus: 'Error',
    facialStatus: 'Error',
    attendenceStatus: 'Error',
  ),
  TeamAttendanceModel(
    photo: 'assets/images/user_2.jpg',
    name: 'Jane Smith',
    date: '20 Dec 2025',
    time: '09:15 am',
    locationStatus: '',
    facialStatus: '',
    attendenceStatus: '',
  ),
  TeamAttendanceModel(
    photo: 'assets/images/user_3.jpg',
    name: 'Jane Smith',
    date: '20 Dec 2025',
    time: '09:15 am',
    locationStatus: '',
    facialStatus: '',
    attendenceStatus: '',
  ),
  TeamAttendanceModel(
    photo: 'assets/images/user_4.jpg',
    name: 'Jane Smith',
    date: '20 Dec 2025',
    time: '09:15 am',
    locationStatus: 'Error',
    facialStatus: 'Error',
    attendenceStatus: 'Error',
  ),
];
