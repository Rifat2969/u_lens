class LeaveDetailsModel {
  final String date;
  final String type;
  final String duration;
  final String status;

  LeaveDetailsModel({required this.date, required this.type, required this.duration, required this.status});
}

List<LeaveDetailsModel> allCMLeaveDetails = [
  LeaveDetailsModel(date: "15 Jan 2025", type: "Sick Leave", duration: "2 days", status: "Approved"),
  LeaveDetailsModel(date: "3 May 2025", type: "Casual Leave", duration: "3 days", status: "Rejected"),
  LeaveDetailsModel(date: "17 Jun 2025", type: "Annual Leave", duration: "1 days", status: "Approved"),
  LeaveDetailsModel(date: "22 Aug 2025", type: "Casual Leave", duration: "4 days", status: "Approved"),
];

List<LeaveDetailsModel> allFSLeaveDetails = [
  LeaveDetailsModel(date: "15 Jan 2025", type: "Sick Leave", duration: "4 days", status: "Approved"),
  LeaveDetailsModel(date: "3 May 2025", type: "Casual Leave", duration: "5 days", status: "Rejected"),
  LeaveDetailsModel(date: "17 Jun 2025", type: "Annual Leave", duration: "7 days", status: "Approved"),
  LeaveDetailsModel(date: "22 Aug 2025", type: "Casual Leave", duration: "2 days", status: "Approved"),
];
