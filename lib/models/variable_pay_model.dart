// variable_pay_model.dart
class VariablePayModel {
  final String month;
  final List<VariablePayChart> charts;
  final double totalEarnedAmount;

  VariablePayModel({required this.month, required this.charts, required this.totalEarnedAmount});
}

class VariablePayChart {
  final String chartTitle;
  final List<VariablePayCriteria> criteria;

  VariablePayChart({required this.chartTitle, required this.criteria});
}

class VariablePayCriteria {
  final String criteriaName;
  final double achievement;
  final double earnedAmount;

  VariablePayCriteria({required this.criteriaName, required this.achievement, required this.earnedAmount});
}

List<VariablePayModel> variablePayData = [
  VariablePayModel(
    month: "January",
    totalEarnedAmount: 4721,
    charts: [
      VariablePayChart(
        chartTitle: "Store Compliance",
        criteria: [
          VariablePayCriteria(criteriaName: "Overall Compliance", achievement: 80, earnedAmount: 2500),
          VariablePayCriteria(criteriaName: "Shelf Talker visibility", achievement: 75, earnedAmount: 100),
        ],
      ),
      VariablePayChart(
        chartTitle: "Product Availability",
        criteria: [
          VariablePayCriteria(
            criteriaName: "Shelving Norm (Planned) Vs SKU Availability",
            achievement: 85,
            earnedAmount: 2000,
          ),
          VariablePayCriteria(criteriaName: "Share of Shelf", achievement: 78, earnedAmount: 2233),
        ],
      ),
      VariablePayChart(
        chartTitle: "Sachet Performance",
        criteria: [
          VariablePayCriteria(criteriaName: "Share of Sachet Slot Adherence", achievement: 82, earnedAmount: 1800),
          VariablePayCriteria(criteriaName: "Share of Shelf", achievement: 79, earnedAmount: 1500),
        ],
      ),
      VariablePayChart(
        chartTitle: "Field Activities",
        criteria: [
          VariablePayCriteria(criteriaName: "Joint Call", achievement: 88, earnedAmount: 1500),
          VariablePayCriteria(criteriaName: "Control Call", achievement: 76, earnedAmount: 1200),
        ],
      ),
      VariablePayChart(
        chartTitle: "Quality Control",
        criteria: [
          VariablePayCriteria(criteriaName: "Invalid Challenges", achievement: 90, earnedAmount: 800),
          VariablePayCriteria(criteriaName: "Malpractices detection", achievement: 72, earnedAmount: 600),
        ],
      ),
      VariablePayChart(
        chartTitle: "Additional Metrics",
        criteria: [
          VariablePayCriteria(criteriaName: "Planogram Compliance", achievement: 81, earnedAmount: 1100),
          VariablePayCriteria(criteriaName: "POSM Placement", achievement: 74, earnedAmount: 900),
        ],
      ),
    ],
  ),
  VariablePayModel(
    month: "February",
    totalEarnedAmount: 4850,
    charts: [
      VariablePayChart(
        chartTitle: "Store Compliance",
        criteria: [
          VariablePayCriteria(criteriaName: "Overall Compliance", achievement: 82, earnedAmount: 2600),
          VariablePayCriteria(criteriaName: "Shelf Talker visibility", achievement: 78, earnedAmount: 120),
        ],
      ),
      VariablePayChart(
        chartTitle: "Product Availability",
        criteria: [
          VariablePayCriteria(
            criteriaName: "Shelving Norm (Planned) Vs SKU Availability",
            achievement: 87,
            earnedAmount: 2100,
          ),
          VariablePayCriteria(criteriaName: "Share of Shelf", achievement: 80, earnedAmount: 2300),
        ],
      ),
      VariablePayChart(
        chartTitle: "Sachet Performance",
        criteria: [
          VariablePayCriteria(criteriaName: "Share of Sachet Slot Adherence", achievement: 85, earnedAmount: 1900),
          VariablePayCriteria(criteriaName: "Share of Shelf", achievement: 81, earnedAmount: 1600),
        ],
      ),
      VariablePayChart(
        chartTitle: "Field Activities",
        criteria: [
          VariablePayCriteria(criteriaName: "Joint Call", achievement: 90, earnedAmount: 1600),
          VariablePayCriteria(criteriaName: "Control Call", achievement: 79, earnedAmount: 1250),
        ],
      ),
      VariablePayChart(
        chartTitle: "Quality Control",
        criteria: [
          VariablePayCriteria(criteriaName: "Invalid Challenges", achievement: 92, earnedAmount: 850),
          VariablePayCriteria(criteriaName: "Malpractices detection", achievement: 75, earnedAmount: 650),
        ],
      ),
      VariablePayChart(
        chartTitle: "Additional Metrics",
        criteria: [
          VariablePayCriteria(criteriaName: "Planogram Compliance", achievement: 83, earnedAmount: 1150),
          VariablePayCriteria(criteriaName: "POSM Placement", achievement: 76, earnedAmount: 950),
        ],
      ),
    ],
  ),
  VariablePayModel(
    month: "March",
    totalEarnedAmount: 5100,
    charts: [
      VariablePayChart(
        chartTitle: "Store Compliance",
        criteria: [
          VariablePayCriteria(criteriaName: "Overall Compliance", achievement: 85, earnedAmount: 2700),
          VariablePayCriteria(criteriaName: "Shelf Talker visibility", achievement: 80, earnedAmount: 150),
        ],
      ),
      VariablePayChart(
        chartTitle: "Product Availability",
        criteria: [
          VariablePayCriteria(
            criteriaName: "Shelving Norm (Planned) Vs SKU Availability",
            achievement: 88,
            earnedAmount: 2200,
          ),
          VariablePayCriteria(criteriaName: "Share of Shelf", achievement: 82, earnedAmount: 2400),
        ],
      ),
      VariablePayChart(
        chartTitle: "Sachet Performance",
        criteria: [
          VariablePayCriteria(criteriaName: "Share of Sachet Slot Adherence", achievement: 87, earnedAmount: 2000),
          VariablePayCriteria(criteriaName: "Share of Shelf", achievement: 83, earnedAmount: 1700),
        ],
      ),
      VariablePayChart(
        chartTitle: "Field Activities",
        criteria: [
          VariablePayCriteria(criteriaName: "Joint Call", achievement: 92, earnedAmount: 1700),
          VariablePayCriteria(criteriaName: "Control Call", achievement: 81, earnedAmount: 1300),
        ],
      ),
      VariablePayChart(
        chartTitle: "Quality Control",
        criteria: [
          VariablePayCriteria(criteriaName: "Invalid Challenges", achievement: 94, earnedAmount: 900),
          VariablePayCriteria(criteriaName: "Malpractices detection", achievement: 78, earnedAmount: 700),
        ],
      ),
      VariablePayChart(
        chartTitle: "Additional Metrics",
        criteria: [
          VariablePayCriteria(criteriaName: "Planogram Compliance", achievement: 86, earnedAmount: 1200),
          VariablePayCriteria(criteriaName: "POSM Placement", achievement: 79, earnedAmount: 1000),
        ],
      ),
    ],
  ),
  VariablePayModel(
    month: "April",
    totalEarnedAmount: 4950,
    charts: [
      VariablePayChart(
        chartTitle: "Store Compliance",
        criteria: [
          VariablePayCriteria(criteriaName: "Overall Compliance", achievement: 83, earnedAmount: 2650),
          VariablePayCriteria(criteriaName: "Shelf Talker visibility", achievement: 77, earnedAmount: 130),
        ],
      ),
      VariablePayChart(
        chartTitle: "Product Availability",
        criteria: [
          VariablePayCriteria(
            criteriaName: "Shelving Norm (Planned) Vs SKU Availability",
            achievement: 86,
            earnedAmount: 2150,
          ),
          VariablePayCriteria(criteriaName: "Share of Shelf", achievement: 79, earnedAmount: 2350),
        ],
      ),
      VariablePayChart(
        chartTitle: "Sachet Performance",
        criteria: [
          VariablePayCriteria(criteriaName: "Share of Sachet Slot Adherence", achievement: 84, earnedAmount: 1950),
          VariablePayCriteria(criteriaName: "Share of Shelf", achievement: 80, earnedAmount: 1650),
        ],
      ),
      VariablePayChart(
        chartTitle: "Field Activities",
        criteria: [
          VariablePayCriteria(criteriaName: "Joint Call", achievement: 89, earnedAmount: 1650),
          VariablePayCriteria(criteriaName: "Control Call", achievement: 78, earnedAmount: 1275),
        ],
      ),
      VariablePayChart(
        chartTitle: "Quality Control",
        criteria: [
          VariablePayCriteria(criteriaName: "Invalid Challenges", achievement: 91, earnedAmount: 875),
          VariablePayCriteria(criteriaName: "Malpractices detection", achievement: 74, earnedAmount: 675),
        ],
      ),
      VariablePayChart(
        chartTitle: "Additional Metrics",
        criteria: [
          VariablePayCriteria(criteriaName: "Planogram Compliance", achievement: 84, earnedAmount: 1175),
          VariablePayCriteria(criteriaName: "POSM Placement", achievement: 77, earnedAmount: 975),
        ],
      ),
    ],
  ),
  VariablePayModel(
    month: "May",
    totalEarnedAmount: 5200,
    charts: [
      VariablePayChart(
        chartTitle: "Store Compliance",
        criteria: [
          VariablePayCriteria(criteriaName: "Overall Compliance", achievement: 86, earnedAmount: 2750),
          VariablePayCriteria(criteriaName: "Shelf Talker visibility", achievement: 81, earnedAmount: 160),
        ],
      ),
      VariablePayChart(
        chartTitle: "Product Availability",
        criteria: [
          VariablePayCriteria(
            criteriaName: "Shelving Norm (Planned) Vs SKU Availability",
            achievement: 89,
            earnedAmount: 2250,
          ),
          VariablePayCriteria(criteriaName: "Share of Shelf", achievement: 83, earnedAmount: 2450),
        ],
      ),
      VariablePayChart(
        chartTitle: "Sachet Performance",
        criteria: [
          VariablePayCriteria(criteriaName: "Share of Sachet Slot Adherence", achievement: 88, earnedAmount: 2050),
          VariablePayCriteria(criteriaName: "Share of Shelf", achievement: 84, earnedAmount: 1750),
        ],
      ),
      VariablePayChart(
        chartTitle: "Field Activities",
        criteria: [
          VariablePayCriteria(criteriaName: "Joint Call", achievement: 93, earnedAmount: 1750),
          VariablePayCriteria(criteriaName: "Control Call", achievement: 82, earnedAmount: 1350),
        ],
      ),
      VariablePayChart(
        chartTitle: "Quality Control",
        criteria: [
          VariablePayCriteria(criteriaName: "Invalid Challenges", achievement: 95, earnedAmount: 950),
          VariablePayCriteria(criteriaName: "Malpractices detection", achievement: 79, earnedAmount: 750),
        ],
      ),
      VariablePayChart(
        chartTitle: "Additional Metrics",
        criteria: [
          VariablePayCriteria(criteriaName: "Planogram Compliance", achievement: 87, earnedAmount: 1250),
          VariablePayCriteria(criteriaName: "POSM Placement", achievement: 80, earnedAmount: 1050),
        ],
      ),
    ],
  ),
  VariablePayModel(
    month: "June",
    totalEarnedAmount: 4680,
    charts: [
      VariablePayChart(
        chartTitle: "Store Compliance",
        criteria: [
          VariablePayCriteria(criteriaName: "Overall Compliance", achievement: 79, earnedAmount: 2450),
          VariablePayCriteria(criteriaName: "Shelf Talker visibility", achievement: 74, earnedAmount: 90),
        ],
      ),
      VariablePayChart(
        chartTitle: "Product Availability",
        criteria: [
          VariablePayCriteria(
            criteriaName: "Shelving Norm (Planned) Vs SKU Availability",
            achievement: 84,
            earnedAmount: 1950,
          ),
          VariablePayCriteria(criteriaName: "Share of Shelf", achievement: 76, earnedAmount: 2150),
        ],
      ),
      VariablePayChart(
        chartTitle: "Sachet Performance",
        criteria: [
          VariablePayCriteria(criteriaName: "Share of Sachet Slot Adherence", achievement: 80, earnedAmount: 1750),
          VariablePayCriteria(criteriaName: "Share of Shelf", achievement: 77, earnedAmount: 1450),
        ],
      ),
      VariablePayChart(
        chartTitle: "Field Activities",
        criteria: [
          VariablePayCriteria(criteriaName: "Joint Call", achievement: 86, earnedAmount: 1450),
          VariablePayCriteria(criteriaName: "Control Call", achievement: 74, earnedAmount: 1150),
        ],
      ),
      VariablePayChart(
        chartTitle: "Quality Control",
        criteria: [
          VariablePayCriteria(criteriaName: "Invalid Challenges", achievement: 88, earnedAmount: 750),
          VariablePayCriteria(criteriaName: "Malpractices detection", achievement: 70, earnedAmount: 550),
        ],
      ),
      VariablePayChart(
        chartTitle: "Additional Metrics",
        criteria: [
          VariablePayCriteria(criteriaName: "Planogram Compliance", achievement: 80, earnedAmount: 1050),
          VariablePayCriteria(criteriaName: "POSM Placement", achievement: 73, earnedAmount: 850),
        ],
      ),
    ],
  ),
  VariablePayModel(
    month: "July",
    totalEarnedAmount: 4900,
    charts: [
      VariablePayChart(
        chartTitle: "Store Compliance",
        criteria: [
          VariablePayCriteria(criteriaName: "Overall Compliance", achievement: 81, earnedAmount: 2550),
          VariablePayCriteria(criteriaName: "Shelf Talker visibility", achievement: 76, earnedAmount: 110),
        ],
      ),
      VariablePayChart(
        chartTitle: "Product Availability",
        criteria: [
          VariablePayCriteria(
            criteriaName: "Shelving Norm (Planned) Vs SKU Availability",
            achievement: 85,
            earnedAmount: 2050,
          ),
          VariablePayCriteria(criteriaName: "Share of Shelf", achievement: 78, earnedAmount: 2250),
        ],
      ),
      VariablePayChart(
        chartTitle: "Sachet Performance",
        criteria: [
          VariablePayCriteria(criteriaName: "Share of Sachet Slot Adherence", achievement: 83, earnedAmount: 1850),
          VariablePayCriteria(criteriaName: "Share of Shelf", achievement: 79, earnedAmount: 1550),
        ],
      ),
      VariablePayChart(
        chartTitle: "Field Activities",
        criteria: [
          VariablePayCriteria(criteriaName: "Joint Call", achievement: 87, earnedAmount: 1550),
          VariablePayCriteria(criteriaName: "Control Call", achievement: 77, earnedAmount: 1225),
        ],
      ),
      VariablePayChart(
        chartTitle: "Quality Control",
        criteria: [
          VariablePayCriteria(criteriaName: "Invalid Challenges", achievement: 89, earnedAmount: 825),
          VariablePayCriteria(criteriaName: "Malpractices detection", achievement: 73, earnedAmount: 625),
        ],
      ),
      VariablePayChart(
        chartTitle: "Additional Metrics",
        criteria: [
          VariablePayCriteria(criteriaName: "Planogram Compliance", achievement: 82, earnedAmount: 1125),
          VariablePayCriteria(criteriaName: "POSM Placement", achievement: 75, earnedAmount: 925),
        ],
      ),
    ],
  ),
  VariablePayModel(
    month: "August",
    totalEarnedAmount: 5150,
    charts: [
      VariablePayChart(
        chartTitle: "Store Compliance",
        criteria: [
          VariablePayCriteria(criteriaName: "Overall Compliance", achievement: 84, earnedAmount: 2680),
          VariablePayCriteria(criteriaName: "Shelf Talker visibility", achievement: 79, earnedAmount: 140),
        ],
      ),
      VariablePayChart(
        chartTitle: "Product Availability",
        criteria: [
          VariablePayCriteria(
            criteriaName: "Shelving Norm (Planned) Vs SKU Availability",
            achievement: 87,
            earnedAmount: 2180,
          ),
          VariablePayCriteria(criteriaName: "Share of Shelf", achievement: 81, earnedAmount: 2380),
        ],
      ),
      VariablePayChart(
        chartTitle: "Sachet Performance",
        criteria: [
          VariablePayCriteria(criteriaName: "Share of Sachet Slot Adherence", achievement: 86, earnedAmount: 1980),
          VariablePayCriteria(criteriaName: "Share of Shelf", achievement: 82, earnedAmount: 1680),
        ],
      ),
      VariablePayChart(
        chartTitle: "Field Activities",
        criteria: [
          VariablePayCriteria(criteriaName: "Joint Call", achievement: 91, earnedAmount: 1680),
          VariablePayCriteria(criteriaName: "Control Call", achievement: 80, earnedAmount: 1325),
        ],
      ),
      VariablePayChart(
        chartTitle: "Quality Control",
        criteria: [
          VariablePayCriteria(criteriaName: "Invalid Challenges", achievement: 93, earnedAmount: 925),
          VariablePayCriteria(criteriaName: "Malpractices detection", achievement: 77, earnedAmount: 725),
        ],
      ),
      VariablePayChart(
        chartTitle: "Additional Metrics",
        criteria: [
          VariablePayCriteria(criteriaName: "Planogram Compliance", achievement: 85, earnedAmount: 1225),
          VariablePayCriteria(criteriaName: "POSM Placement", achievement: 78, earnedAmount: 1025),
        ],
      ),
    ],
  ),
  VariablePayModel(
    month: "September",
    totalEarnedAmount: 4750,
    charts: [
      VariablePayChart(
        chartTitle: "Store Compliance",
        criteria: [
          VariablePayCriteria(criteriaName: "Overall Compliance", achievement: 78, earnedAmount: 2420),
          VariablePayCriteria(criteriaName: "Shelf Talker visibility", achievement: 73, earnedAmount: 80),
        ],
      ),
      VariablePayChart(
        chartTitle: "Product Availability",
        criteria: [
          VariablePayCriteria(
            criteriaName: "Shelving Norm (Planned) Vs SKU Availability",
            achievement: 83,
            earnedAmount: 1920,
          ),
          VariablePayCriteria(criteriaName: "Share of Shelf", achievement: 75, earnedAmount: 2120),
        ],
      ),
      VariablePayChart(
        chartTitle: "Sachet Performance",
        criteria: [
          VariablePayCriteria(criteriaName: "Share of Sachet Slot Adherence", achievement: 79, earnedAmount: 1720),
          VariablePayCriteria(criteriaName: "Share of Shelf", achievement: 76, earnedAmount: 1420),
        ],
      ),
      VariablePayChart(
        chartTitle: "Field Activities",
        criteria: [
          VariablePayCriteria(criteriaName: "Joint Call", achievement: 85, earnedAmount: 1420),
          VariablePayCriteria(criteriaName: "Control Call", achievement: 73, earnedAmount: 1120),
        ],
      ),
      VariablePayChart(
        chartTitle: "Quality Control",
        criteria: [
          VariablePayCriteria(criteriaName: "Invalid Challenges", achievement: 87, earnedAmount: 720),
          VariablePayCriteria(criteriaName: "Malpractices detection", achievement: 69, earnedAmount: 520),
        ],
      ),
      VariablePayChart(
        chartTitle: "Additional Metrics",
        criteria: [
          VariablePayCriteria(criteriaName: "Planogram Compliance", achievement: 79, earnedAmount: 1020),
          VariablePayCriteria(criteriaName: "POSM Placement", achievement: 72, earnedAmount: 820),
        ],
      ),
    ],
  ),
  VariablePayModel(
    month: "October",
    totalEarnedAmount: 5250,
    charts: [
      VariablePayChart(
        chartTitle: "Store Compliance",
        criteria: [
          VariablePayCriteria(criteriaName: "Overall Compliance", achievement: 87, earnedAmount: 2800),
          VariablePayCriteria(criteriaName: "Shelf Talker visibility", achievement: 82, earnedAmount: 170),
        ],
      ),
      VariablePayChart(
        chartTitle: "Product Availability",
        criteria: [
          VariablePayCriteria(
            criteriaName: "Shelving Norm (Planned) Vs SKU Availability",
            achievement: 90,
            earnedAmount: 2300,
          ),
          VariablePayCriteria(criteriaName: "Share of Shelf", achievement: 84, earnedAmount: 2500),
        ],
      ),
      VariablePayChart(
        chartTitle: "Sachet Performance",
        criteria: [
          VariablePayCriteria(criteriaName: "Share of Sachet Slot Adherence", achievement: 89, earnedAmount: 2100),
          VariablePayCriteria(criteriaName: "Share of Shelf", achievement: 85, earnedAmount: 1800),
        ],
      ),
      VariablePayChart(
        chartTitle: "Field Activities",
        criteria: [
          VariablePayCriteria(criteriaName: "Joint Call", achievement: 94, earnedAmount: 1800),
          VariablePayCriteria(criteriaName: "Control Call", achievement: 83, earnedAmount: 1400),
        ],
      ),
      VariablePayChart(
        chartTitle: "Quality Control",
        criteria: [
          VariablePayCriteria(criteriaName: "Invalid Challenges", achievement: 96, earnedAmount: 1000),
          VariablePayCriteria(criteriaName: "Malpractices detection", achievement: 80, earnedAmount: 800),
        ],
      ),
      VariablePayChart(
        chartTitle: "Additional Metrics",
        criteria: [
          VariablePayCriteria(criteriaName: "Planogram Compliance", achievement: 88, earnedAmount: 1300),
          VariablePayCriteria(criteriaName: "POSM Placement", achievement: 81, earnedAmount: 1100),
        ],
      ),
    ],
  ),
  VariablePayModel(
    month: "November",
    totalEarnedAmount: 5300,
    charts: [
      VariablePayChart(
        chartTitle: "Store Compliance",
        criteria: [
          VariablePayCriteria(criteriaName: "Overall Compliance", achievement: 88, earnedAmount: 2850),
          VariablePayCriteria(criteriaName: "Shelf Talker visibility", achievement: 83, earnedAmount: 180),
        ],
      ),
      VariablePayChart(
        chartTitle: "Product Availability",
        criteria: [
          VariablePayCriteria(
            criteriaName: "Shelving Norm (Planned) Vs SKU Availability",
            achievement: 91,
            earnedAmount: 2350,
          ),
          VariablePayCriteria(criteriaName: "Share of Shelf", achievement: 85, earnedAmount: 2550),
        ],
      ),
      VariablePayChart(
        chartTitle: "Sachet Performance",
        criteria: [
          VariablePayCriteria(criteriaName: "Share of Sachet Slot Adherence", achievement: 90, earnedAmount: 2150),
          VariablePayCriteria(criteriaName: "Share of Shelf", achievement: 86, earnedAmount: 1850),
        ],
      ),
      VariablePayChart(
        chartTitle: "Field Activities",
        criteria: [
          VariablePayCriteria(criteriaName: "Joint Call", achievement: 95, earnedAmount: 1850),
          VariablePayCriteria(criteriaName: "Control Call", achievement: 84, earnedAmount: 1450),
        ],
      ),
      VariablePayChart(
        chartTitle: "Quality Control",
        criteria: [
          VariablePayCriteria(criteriaName: "Invalid Challenges", achievement: 97, earnedAmount: 1050),
          VariablePayCriteria(criteriaName: "Malpractices detection", achievement: 81, earnedAmount: 850),
        ],
      ),
      VariablePayChart(
        chartTitle: "Additional Metrics",
        criteria: [
          VariablePayCriteria(criteriaName: "Planogram Compliance", achievement: 89, earnedAmount: 1350),
          VariablePayCriteria(criteriaName: "POSM Placement", achievement: 82, earnedAmount: 1150),
        ],
      ),
    ],
  ),
];
