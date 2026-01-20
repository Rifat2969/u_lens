class WorkAttendanceRecordModel {
  final int totalWorkingDays;
  final int totalLeaveDays;
  final int totalAbsentDays;
  final int penaltyDays;
  final int additionalWorkingDays;
  final int payableDays;
  final int netDays;
  final int netDaysForVariablePay;

  WorkAttendanceRecordModel({
    required this.totalWorkingDays,
    required this.totalLeaveDays,
    required this.totalAbsentDays,
    required this.penaltyDays,
    required this.additionalWorkingDays,
    required this.payableDays,
    required this.netDays,
    required this.netDaysForVariablePay,
  });
}

List<WorkAttendanceRecordModel> allWorkAttendenceRecord = [
  WorkAttendanceRecordModel(
    totalWorkingDays: 22,
    totalLeaveDays: 2,
    totalAbsentDays: 1,
    penaltyDays: 0,
    additionalWorkingDays: 0,
    payableDays: 21,
    netDays: 22,
    netDaysForVariablePay: 21,
  ),
  WorkAttendanceRecordModel(
    totalWorkingDays: 20,
    totalLeaveDays: 3,
    totalAbsentDays: 2,
    penaltyDays: 1,
    additionalWorkingDays: 1,
    payableDays: 18,
    netDays: 20,
    netDaysForVariablePay: 18,
  ),
  WorkAttendanceRecordModel(
    totalWorkingDays: 23,
    totalLeaveDays: 1,
    totalAbsentDays: 1,
    penaltyDays: 0,
    additionalWorkingDays: 0,
    payableDays: 22,
    netDays: 23,
    netDaysForVariablePay: 22,
  ), // Mar
  WorkAttendanceRecordModel(
    totalWorkingDays: 21,
    totalLeaveDays: 2,
    totalAbsentDays: 2,
    penaltyDays: 1,
    additionalWorkingDays: 1,
    payableDays: 18,
    netDays: 21,
    netDaysForVariablePay: 18,
  ), // Apr
  WorkAttendanceRecordModel(
    totalWorkingDays: 22,
    totalLeaveDays: 1,
    totalAbsentDays: 0,
    penaltyDays: 0,
    additionalWorkingDays: 0,
    payableDays: 22,
    netDays: 22,
    netDaysForVariablePay: 22,
  ), // May
  WorkAttendanceRecordModel(
    totalWorkingDays: 20,
    totalLeaveDays: 2,
    totalAbsentDays: 1,
    penaltyDays: 0,
    additionalWorkingDays: 0,
    payableDays: 19,
    netDays: 20,
    netDaysForVariablePay: 19,
  ), // Jun
];
