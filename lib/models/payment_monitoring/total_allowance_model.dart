// total_allowance_model.dart
class TotalAllowanceModel {
  final String month;
  final int totalWorkingDays;
  final int totalLeave;
  final int totalAbsent;
  final int penaltyDays;
  final int additionalWorkingDays;
  final int payableDays;
  final double totalTravelAllowance;

  TotalAllowanceModel({
    required this.month,
    required this.totalWorkingDays,
    required this.totalLeave,
    required this.totalAbsent,
    required this.penaltyDays,
    required this.additionalWorkingDays,
    required this.payableDays,
    required this.totalTravelAllowance,
  });
}

List<TotalAllowanceModel> totalAllowanceData = [
  TotalAllowanceModel(
    month: "January",
    totalWorkingDays: 26,
    totalLeave: 2,
    totalAbsent: 3,
    penaltyDays: 0,
    additionalWorkingDays: 2,
    payableDays: 28,
    totalTravelAllowance: 5270,
  ),
  TotalAllowanceModel(
    month: "February",
    totalWorkingDays: 24,
    totalLeave: 3,
    totalAbsent: 2,
    penaltyDays: 1,
    additionalWorkingDays: 1,
    payableDays: 26,
    totalTravelAllowance: 4890,
  ),
  TotalAllowanceModel(
    month: "March",
    totalWorkingDays: 27,
    totalLeave: 1,
    totalAbsent: 1,
    penaltyDays: 0,
    additionalWorkingDays: 3,
    payableDays: 30,
    totalTravelAllowance: 5750,
  ),
  TotalAllowanceModel(
    month: "April",
    totalWorkingDays: 25,
    totalLeave: 2,
    totalAbsent: 4,
    penaltyDays: 2,
    additionalWorkingDays: 1,
    payableDays: 26,
    totalTravelAllowance: 4980,
  ),
  TotalAllowanceModel(
    month: "May",
    totalWorkingDays: 28,
    totalLeave: 1,
    totalAbsent: 0,
    penaltyDays: 0,
    additionalWorkingDays: 2,
    payableDays: 30,
    totalTravelAllowance: 5750,
  ),
  TotalAllowanceModel(
    month: "June",
    totalWorkingDays: 23,
    totalLeave: 2,
    totalAbsent: 5,
    penaltyDays: 1,
    additionalWorkingDays: 0,
    payableDays: 24,
    totalTravelAllowance: 4620,
  ),
  TotalAllowanceModel(
    month: "July",
    totalWorkingDays: 27,
    totalLeave: 1,
    totalAbsent: 2,
    penaltyDays: 0,
    additionalWorkingDays: 2,
    payableDays: 29,
    totalTravelAllowance: 5560,
  ),
  TotalAllowanceModel(
    month: "August",
    totalWorkingDays: 26,
    totalLeave: 2,
    totalAbsent: 1,
    penaltyDays: 1,
    additionalWorkingDays: 1,
    payableDays: 28,
    totalTravelAllowance: 5270,
  ),
  TotalAllowanceModel(
    month: "September",
    totalWorkingDays: 25,
    totalLeave: 3,
    totalAbsent: 3,
    penaltyDays: 0,
    additionalWorkingDays: 1,
    payableDays: 27,
    totalTravelAllowance: 5120,
  ),
  TotalAllowanceModel(
    month: "October",
    totalWorkingDays: 28,
    totalLeave: 1,
    totalAbsent: 0,
    penaltyDays: 0,
    additionalWorkingDays: 2,
    payableDays: 30,
    totalTravelAllowance: 5750,
  ),
  TotalAllowanceModel(
    month: "November",
    totalWorkingDays: 24,
    totalLeave: 2,
    totalAbsent: 2,
    penaltyDays: 2,
    additionalWorkingDays: 0,
    payableDays: 24,
    totalTravelAllowance: 4620,
  ),
];
