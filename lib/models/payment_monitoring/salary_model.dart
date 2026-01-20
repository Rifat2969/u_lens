class SalaryModel {
  final String month;
  final double basic;
  final double ta;
  final double variable;
  final double mobile;
  final double bonus;
  final double total;
  final bool received;

  SalaryModel({
    required this.month,
    required this.basic,
    required this.ta,
    required this.variable,
    required this.mobile,
    required this.bonus,
    required this.received,
  }) : total = basic + ta + variable + mobile + bonus;
}

List<SalaryModel> salaryData = [
  SalaryModel(month: "January", basic: 13500, ta: 5750, variable: 4721, mobile: 1000, bonus: 2000, received: true),
  SalaryModel(month: "February", basic: 13500, ta: 5750, variable: 5200, mobile: 1000, bonus: 1500, received: true),
  SalaryModel(month: "March", basic: 13500, ta: 5750, variable: 4850, mobile: 1000, bonus: 2200, received: true),
  SalaryModel(month: "April", basic: 13500, ta: 5750, variable: 5100, mobile: 1000, bonus: 1800, received: true),
  SalaryModel(month: "May", basic: 13500, ta: 5750, variable: 4950, mobile: 1000, bonus: 2500, received: true),
  SalaryModel(month: "June", basic: 13500, ta: 5750, variable: 5300, mobile: 1000, bonus: 2000, received: false),
  SalaryModel(month: "July", basic: 13500, ta: 5750, variable: 4680, mobile: 1000, bonus: 2100, received: true),
  SalaryModel(month: "August", basic: 13500, ta: 5750, variable: 4900, mobile: 1000, bonus: 1900, received: true),
  SalaryModel(month: "September", basic: 13500, ta: 5750, variable: 5150, mobile: 1000, bonus: 2300, received: true),
  SalaryModel(month: "October", basic: 13500, ta: 5750, variable: 4750, mobile: 1000, bonus: 1700, received: false),
  SalaryModel(month: "November", basic: 13500, ta: 5750, variable: 5250, mobile: 1000, bonus: 2400, received: true),
];
