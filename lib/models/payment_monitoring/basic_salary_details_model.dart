// basic_salary_details_model.dart
class BasicSalaryDetailsModel {
  final String month;
  final int totalAbsentDays;
  final int penaltyDays;
  final int netDaysForBasic;
  final double totalBasicSalary;

  BasicSalaryDetailsModel({
    required this.month,
    required this.totalAbsentDays,
    required this.penaltyDays,
    required this.netDaysForBasic,
    required this.totalBasicSalary,
  });
}

List<BasicSalaryDetailsModel> basicSalaryDetailsData = [
  BasicSalaryDetailsModel(
    month: "January",
    totalAbsentDays: 3,
    penaltyDays: 0,
    netDaysForBasic: 30,
    totalBasicSalary: 13500,
  ),
  BasicSalaryDetailsModel(
    month: "February",
    totalAbsentDays: 2,
    penaltyDays: 1,
    netDaysForBasic: 29,
    totalBasicSalary: 13050,
  ),
  BasicSalaryDetailsModel(
    month: "March",
    totalAbsentDays: 1,
    penaltyDays: 0,
    netDaysForBasic: 31,
    totalBasicSalary: 13950,
  ),
  BasicSalaryDetailsModel(
    month: "April",
    totalAbsentDays: 4,
    penaltyDays: 2,
    netDaysForBasic: 28,
    totalBasicSalary: 12600,
  ),
  BasicSalaryDetailsModel(
    month: "May",
    totalAbsentDays: 0,
    penaltyDays: 0,
    netDaysForBasic: 31,
    totalBasicSalary: 13950,
  ),
  BasicSalaryDetailsModel(
    month: "June",
    totalAbsentDays: 5,
    penaltyDays: 1,
    netDaysForBasic: 27,
    totalBasicSalary: 12150,
  ),
  BasicSalaryDetailsModel(
    month: "July",
    totalAbsentDays: 2,
    penaltyDays: 0,
    netDaysForBasic: 31,
    totalBasicSalary: 13950,
  ),
  BasicSalaryDetailsModel(
    month: "August",
    totalAbsentDays: 1,
    penaltyDays: 1,
    netDaysForBasic: 30,
    totalBasicSalary: 13500,
  ),
  BasicSalaryDetailsModel(
    month: "September",
    totalAbsentDays: 3,
    penaltyDays: 0,
    netDaysForBasic: 29,
    totalBasicSalary: 13050,
  ),
  BasicSalaryDetailsModel(
    month: "October",
    totalAbsentDays: 0,
    penaltyDays: 0,
    netDaysForBasic: 31,
    totalBasicSalary: 13950,
  ),
  BasicSalaryDetailsModel(
    month: "November",
    totalAbsentDays: 2,
    penaltyDays: 2,
    netDaysForBasic: 28,
    totalBasicSalary: 12600,
  ),
];
