class MyAttendenceModel {
  final String locationStatus;
  final String facialStatus;
  final String attendenceStatus;
  final String date;

  MyAttendenceModel({
    required this.locationStatus,
    required this.facialStatus,
    required this.attendenceStatus,
    required this.date,
  });
}

final List<MyAttendenceModel> allMyAttendenceData = [
  MyAttendenceModel(locationStatus: 'Error', facialStatus: 'Error', attendenceStatus: 'Late', date: '20 Dec 2025'),
  MyAttendenceModel(locationStatus: '', facialStatus: '', attendenceStatus: '', date: '19 Dec 2025'),
  MyAttendenceModel(locationStatus: 'Error', facialStatus: 'Error', attendenceStatus: 'Late', date: '18 Dec 2025'),
  MyAttendenceModel(locationStatus: 'Error', facialStatus: 'Error', attendenceStatus: 'Late', date: '17 Dec 2025'),
];
