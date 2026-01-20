class VariablePayRowModel {
  final String criteria;
  final String achievement;
  final double earnedAmount;

  VariablePayRowModel({required this.criteria, required this.achievement, required this.earnedAmount});
}

class VariablePayTableModel {
  final String title;
  final String achievement;
  final double totalAmount;
  final List<VariablePayRowModel> rows;

  VariablePayTableModel({
    required this.title,
    required this.achievement,
    required this.totalAmount,
    required this.rows,
  });
}

final List<VariablePayTableModel> variablePayTablesJan = [
  VariablePayTableModel(
    title: 'Display Audit',
    achievement: '15%',
    totalAmount: 1580,
    rows: [
      VariablePayRowModel(criteria: 'Overall Compliance', achievement: '80%', earnedAmount: 220),
      VariablePayRowModel(criteria: 'Shelf Talker Visibility', achievement: '75%', earnedAmount: 2160),
    ],
  ),

  VariablePayTableModel(
    title: 'Share of Shelf',
    achievement: '40%',
    totalAmount: 2090,
    rows: [
      VariablePayRowModel(criteria: 'SKU Availability', achievement: '85%', earnedAmount: 1200),
      VariablePayRowModel(criteria: 'Planned vs Actual Shelf', achievement: '78%', earnedAmount: 1290),
    ],
  ),

  VariablePayTableModel(
    title: 'Share of Sachet',
    achievement: '25%',
    totalAmount: 3000,
    rows: [
      VariablePayRowModel(criteria: 'Slot Adherence', achievement: '82%', earnedAmount: 1500),
      VariablePayRowModel(criteria: 'Facing Accuracy', achievement: '88%', earnedAmount: 1500),
    ],
  ),

  VariablePayTableModel(
    title: 'Store Visibility Material (POSM)',
    achievement: '10%',
    totalAmount: 2000,
    rows: [
      VariablePayRowModel(criteria: 'POSM Placement', achievement: '90%', earnedAmount: 1000),
      VariablePayRowModel(criteria: 'POSM Condition', achievement: '85%', earnedAmount: 1000),
    ],
  ),

  VariablePayTableModel(
    title: 'Resource & Relationship Management',
    achievement: '20%',
    totalAmount: 3050,
    rows: [
      VariablePayRowModel(criteria: 'Requirement of Merchandiser', achievement: '88%', earnedAmount: 610),
      VariablePayRowModel(criteria: 'Material Confirmation vs MS Split', achievement: '70%', earnedAmount: 610),
      VariablePayRowModel(criteria: 'Trade Relationship', achievement: '80%', earnedAmount: 610),
      VariablePayRowModel(criteria: 'Joint Call', achievement: '75%', earnedAmount: 610),
      VariablePayRowModel(criteria: 'Control Call', achievement: '82%', earnedAmount: 610),
    ],
  ),

  VariablePayTableModel(
    title: 'Team Performance Monitoring',
    achievement: '10%',
    totalAmount: 2040,
    rows: [
      VariablePayRowModel(criteria: 'Team Management', achievement: '85%', earnedAmount: 1020),
      VariablePayRowModel(criteria: 'Invalid Challenges', achievement: '78%', earnedAmount: 1020),
    ],
  ),

  VariablePayTableModel(
    title: 'Penalty',
    achievement: '28%',
    totalAmount: 3400,
    rows: [
      VariablePayRowModel(criteria: 'Malpractice Detection', achievement: '88%', earnedAmount: 1700),
      VariablePayRowModel(criteria: 'Policy Violation', achievement: '75%', earnedAmount: 1700),
    ],
  ),
];

final List<VariablePayTableModel> variablePayTablesFeb = [
  VariablePayTableModel(
    title: 'Display Audit',
    achievement: '15%',
    totalAmount: 2380,
    rows: [
      VariablePayRowModel(criteria: 'Overall Compliance', achievement: '80%', earnedAmount: 220),
      VariablePayRowModel(criteria: 'Shelf Talker Visibility', achievement: '75%', earnedAmount: 2160),
    ],
  ),

  VariablePayTableModel(
    title: 'Share of Shelf',
    achievement: '40%',
    totalAmount: 2490,
    rows: [
      VariablePayRowModel(criteria: 'SKU Availability', achievement: '85%', earnedAmount: 1200),
      VariablePayRowModel(criteria: 'Planned vs Actual Shelf', achievement: '78%', earnedAmount: 1290),
    ],
  ),

  VariablePayTableModel(
    title: 'Share of Sachet',
    achievement: '25%',
    totalAmount: 3000,
    rows: [
      VariablePayRowModel(criteria: 'Slot Adherence', achievement: '82%', earnedAmount: 1500),
      VariablePayRowModel(criteria: 'Facing Accuracy', achievement: '88%', earnedAmount: 1500),
    ],
  ),

  VariablePayTableModel(
    title: 'Store Visibility Material (POSM)',
    achievement: '10%',
    totalAmount: 2000,
    rows: [
      VariablePayRowModel(criteria: 'POSM Placement', achievement: '90%', earnedAmount: 1000),
      VariablePayRowModel(criteria: 'POSM Condition', achievement: '85%', earnedAmount: 1000),
    ],
  ),

  VariablePayTableModel(
    title: 'Resource & Relationship Management',
    achievement: '20%',
    totalAmount: 3050,
    rows: [
      VariablePayRowModel(criteria: 'Requirement of Merchandiser', achievement: '88%', earnedAmount: 610),
      VariablePayRowModel(criteria: 'Material Confirmation vs MS Split', achievement: '70%', earnedAmount: 610),
      VariablePayRowModel(criteria: 'Trade Relationship', achievement: '80%', earnedAmount: 610),
      VariablePayRowModel(criteria: 'Joint Call', achievement: '75%', earnedAmount: 610),
      VariablePayRowModel(criteria: 'Control Call', achievement: '82%', earnedAmount: 610),
    ],
  ),

  VariablePayTableModel(
    title: 'Team Performance Monitoring',
    achievement: '10%',
    totalAmount: 2040,
    rows: [
      VariablePayRowModel(criteria: 'Team Management', achievement: '85%', earnedAmount: 1020),
      VariablePayRowModel(criteria: 'Invalid Challenges', achievement: '78%', earnedAmount: 1020),
    ],
  ),

  VariablePayTableModel(
    title: 'Penalty',
    achievement: '28%',
    totalAmount: 3400,
    rows: [
      VariablePayRowModel(criteria: 'Malpractice Detection', achievement: '88%', earnedAmount: 1700),
      VariablePayRowModel(criteria: 'Policy Violation', achievement: '75%', earnedAmount: 1700),
    ],
  ),
];

final List<VariablePayTableModel> variablePayTablesMar = [
  VariablePayTableModel(
    title: 'Display Audit',
    achievement: '18%',
    totalAmount: 2450,
    rows: [
      VariablePayRowModel(criteria: 'Overall Compliance', achievement: '85%', earnedAmount: 230),
      VariablePayRowModel(criteria: 'Shelf Talker Visibility', achievement: '80%', earnedAmount: 2220),
    ],
  ),

  VariablePayTableModel(
    title: 'Share of Shelf',
    achievement: '42%',
    totalAmount: 2550,
    rows: [
      VariablePayRowModel(criteria: 'SKU Availability', achievement: '87%', earnedAmount: 1250),
      VariablePayRowModel(criteria: 'Planned vs Actual Shelf', achievement: '79%', earnedAmount: 1300),
    ],
  ),

  VariablePayTableModel(
    title: 'Share of Sachet',
    achievement: '28%',
    totalAmount: 3100,
    rows: [
      VariablePayRowModel(criteria: 'Slot Adherence', achievement: '84%', earnedAmount: 1550),
      VariablePayRowModel(criteria: 'Facing Accuracy', achievement: '89%', earnedAmount: 1550),
    ],
  ),

  VariablePayTableModel(
    title: 'Store Visibility Material (POSM)',
    achievement: '12%',
    totalAmount: 2100,
    rows: [
      VariablePayRowModel(criteria: 'POSM Placement', achievement: '91%', earnedAmount: 1050),
      VariablePayRowModel(criteria: 'POSM Condition', achievement: '86%', earnedAmount: 1050),
    ],
  ),

  VariablePayTableModel(
    title: 'Resource & Relationship Management',
    achievement: '22%',
    totalAmount: 3100,
    rows: [
      VariablePayRowModel(criteria: 'Requirement of Merchandiser', achievement: '89%', earnedAmount: 620),
      VariablePayRowModel(criteria: 'Material Confirmation vs MS Split', achievement: '72%', earnedAmount: 620),
      VariablePayRowModel(criteria: 'Trade Relationship', achievement: '81%', earnedAmount: 620),
      VariablePayRowModel(criteria: 'Joint Call', achievement: '77%', earnedAmount: 620),
      VariablePayRowModel(criteria: 'Control Call', achievement: '83%', earnedAmount: 620),
    ],
  ),

  VariablePayTableModel(
    title: 'Team Performance Monitoring',
    achievement: '11%',
    totalAmount: 2080,
    rows: [
      VariablePayRowModel(criteria: 'Team Management', achievement: '87%', earnedAmount: 1040),
      VariablePayRowModel(criteria: 'Invalid Challenges', achievement: '80%', earnedAmount: 1040),
    ],
  ),

  VariablePayTableModel(
    title: 'Penalty',
    achievement: '30%',
    totalAmount: 3450,
    rows: [
      VariablePayRowModel(criteria: 'Malpractice Detection', achievement: '90%', earnedAmount: 1725),
      VariablePayRowModel(criteria: 'Policy Violation', achievement: '77%', earnedAmount: 1725),
    ],
  ),
];

final List<VariablePayTableModel> variablePayTablesApr = [
  VariablePayTableModel(
    title: 'Display Audit',
    achievement: '19%',
    totalAmount: 2500,
    rows: [
      VariablePayRowModel(criteria: 'Overall Compliance', achievement: '86%', earnedAmount: 240),
      VariablePayRowModel(criteria: 'Shelf Talker Visibility', achievement: '82%', earnedAmount: 2260),
    ],
  ),

  VariablePayTableModel(
    title: 'Share of Shelf',
    achievement: '41%',
    totalAmount: 2600,
    rows: [
      VariablePayRowModel(criteria: 'SKU Availability', achievement: '88%', earnedAmount: 1300),
      VariablePayRowModel(criteria: 'Planned vs Actual Shelf', achievement: '80%', earnedAmount: 1300),
    ],
  ),

  VariablePayTableModel(
    title: 'Share of Sachet',
    achievement: '27%',
    totalAmount: 3150,
    rows: [
      VariablePayRowModel(criteria: 'Slot Adherence', achievement: '85%', earnedAmount: 1575),
      VariablePayRowModel(criteria: 'Facing Accuracy', achievement: '90%', earnedAmount: 1575),
    ],
  ),

  VariablePayTableModel(
    title: 'Store Visibility Material (POSM)',
    achievement: '13%',
    totalAmount: 2150,
    rows: [
      VariablePayRowModel(criteria: 'POSM Placement', achievement: '92%', earnedAmount: 1075),
      VariablePayRowModel(criteria: 'POSM Condition', achievement: '88%', earnedAmount: 1075),
    ],
  ),

  VariablePayTableModel(
    title: 'Resource & Relationship Management',
    achievement: '23%',
    totalAmount: 3150,
    rows: [
      VariablePayRowModel(criteria: 'Requirement of Merchandiser', achievement: '90%', earnedAmount: 630),
      VariablePayRowModel(criteria: 'Material Confirmation vs MS Split', achievement: '73%', earnedAmount: 630),
      VariablePayRowModel(criteria: 'Trade Relationship', achievement: '83%', earnedAmount: 630),
      VariablePayRowModel(criteria: 'Joint Call', achievement: '78%', earnedAmount: 630),
      VariablePayRowModel(criteria: 'Control Call', achievement: '84%', earnedAmount: 630),
    ],
  ),

  VariablePayTableModel(
    title: 'Team Performance Monitoring',
    achievement: '12%',
    totalAmount: 2100,
    rows: [
      VariablePayRowModel(criteria: 'Team Management', achievement: '89%', earnedAmount: 1050),
      VariablePayRowModel(criteria: 'Invalid Challenges', achievement: '82%', earnedAmount: 1050),
    ],
  ),

  VariablePayTableModel(
    title: 'Penalty',
    achievement: '29%',
    totalAmount: 3500,
    rows: [
      VariablePayRowModel(criteria: 'Malpractice Detection', achievement: '91%', earnedAmount: 1750),
      VariablePayRowModel(criteria: 'Policy Violation', achievement: '78%', earnedAmount: 1750),
    ],
  ),
];

final List<VariablePayTableModel> variablePayTablesMay = [
  VariablePayTableModel(
    title: 'Display Audit',
    achievement: '17%',
    totalAmount: 2480,
    rows: [
      VariablePayRowModel(criteria: 'Overall Compliance', achievement: '83%', earnedAmount: 235),
      VariablePayRowModel(criteria: 'Shelf Talker Visibility', achievement: '78%', earnedAmount: 2245),
    ],
  ),

  VariablePayTableModel(
    title: 'Share of Shelf',
    achievement: '43%',
    totalAmount: 2580,
    rows: [
      VariablePayRowModel(criteria: 'SKU Availability', achievement: '89%', earnedAmount: 1280),
      VariablePayRowModel(criteria: 'Planned vs Actual Shelf', achievement: '81%', earnedAmount: 1300),
    ],
  ),

  VariablePayTableModel(
    title: 'Share of Sachet',
    achievement: '29%',
    totalAmount: 3180,
    rows: [
      VariablePayRowModel(criteria: 'Slot Adherence', achievement: '86%', earnedAmount: 1590),
      VariablePayRowModel(criteria: 'Facing Accuracy', achievement: '91%', earnedAmount: 1590),
    ],
  ),

  VariablePayTableModel(
    title: 'Store Visibility Material (POSM)',
    achievement: '14%',
    totalAmount: 2200,
    rows: [
      VariablePayRowModel(criteria: 'POSM Placement', achievement: '93%', earnedAmount: 1100),
      VariablePayRowModel(criteria: 'POSM Condition', achievement: '89%', earnedAmount: 1100),
    ],
  ),

  VariablePayTableModel(
    title: 'Resource & Relationship Management',
    achievement: '21%',
    totalAmount: 3120,
    rows: [
      VariablePayRowModel(criteria: 'Requirement of Merchandiser', achievement: '91%', earnedAmount: 624),
      VariablePayRowModel(criteria: 'Material Confirmation vs MS Split', achievement: '74%', earnedAmount: 624),
      VariablePayRowModel(criteria: 'Trade Relationship', achievement: '84%', earnedAmount: 624),
      VariablePayRowModel(criteria: 'Joint Call', achievement: '79%', earnedAmount: 624),
      VariablePayRowModel(criteria: 'Control Call', achievement: '85%', earnedAmount: 624),
    ],
  ),

  VariablePayTableModel(
    title: 'Team Performance Monitoring',
    achievement: '13%',
    totalAmount: 2120,
    rows: [
      VariablePayRowModel(criteria: 'Team Management', achievement: '90%', earnedAmount: 1060),
      VariablePayRowModel(criteria: 'Invalid Challenges', achievement: '83%', earnedAmount: 1060),
    ],
  ),

  VariablePayTableModel(
    title: 'Penalty',
    achievement: '31%',
    totalAmount: 3550,
    rows: [
      VariablePayRowModel(criteria: 'Malpractice Detection', achievement: '92%', earnedAmount: 1775),
      VariablePayRowModel(criteria: 'Policy Violation', achievement: '80%', earnedAmount: 1775),
    ],
  ),
];

final List<VariablePayTableModel> variablePayTablesJun = [
  VariablePayTableModel(
    title: 'Display Audit',
    achievement: '16%',
    totalAmount: 2520,
    rows: [
      VariablePayRowModel(criteria: 'Overall Compliance', achievement: '84%', earnedAmount: 245),
      VariablePayRowModel(criteria: 'Shelf Talker Visibility', achievement: '79%', earnedAmount: 2275),
    ],
  ),

  VariablePayTableModel(
    title: 'Share of Shelf',
    achievement: '44%',
    totalAmount: 2630,
    rows: [
      VariablePayRowModel(criteria: 'SKU Availability', achievement: '90%', earnedAmount: 1315),
      VariablePayRowModel(criteria: 'Planned vs Actual Shelf', achievement: '82%', earnedAmount: 1315),
    ],
  ),

  VariablePayTableModel(
    title: 'Share of Sachet',
    achievement: '30%',
    totalAmount: 3200,
    rows: [
      VariablePayRowModel(criteria: 'Slot Adherence', achievement: '87%', earnedAmount: 1600),
      VariablePayRowModel(criteria: 'Facing Accuracy', achievement: '92%', earnedAmount: 1600),
    ],
  ),

  VariablePayTableModel(
    title: 'Store Visibility Material (POSM)',
    achievement: '15%',
    totalAmount: 2250,
    rows: [
      VariablePayRowModel(criteria: 'POSM Placement', achievement: '94%', earnedAmount: 1125),
      VariablePayRowModel(criteria: 'POSM Condition', achievement: '90%', earnedAmount: 1125),
    ],
  ),

  VariablePayTableModel(
    title: 'Resource & Relationship Management',
    achievement: '24%',
    totalAmount: 3200,
    rows: [
      VariablePayRowModel(criteria: 'Requirement of Merchandiser', achievement: '92%', earnedAmount: 640),
      VariablePayRowModel(criteria: 'Material Confirmation vs MS Split', achievement: '75%', earnedAmount: 640),
      VariablePayRowModel(criteria: 'Trade Relationship', achievement: '85%', earnedAmount: 640),
      VariablePayRowModel(criteria: 'Joint Call', achievement: '80%', earnedAmount: 640),
      VariablePayRowModel(criteria: 'Control Call', achievement: '86%', earnedAmount: 640),
    ],
  ),

  VariablePayTableModel(
    title: 'Team Performance Monitoring',
    achievement: '14%',
    totalAmount: 2150,
    rows: [
      VariablePayRowModel(criteria: 'Team Management', achievement: '92%', earnedAmount: 1075),
      VariablePayRowModel(criteria: 'Invalid Challenges', achievement: '85%', earnedAmount: 1075),
    ],
  ),

  VariablePayTableModel(
    title: 'Penalty',
    achievement: '32%',
    totalAmount: 3600,
    rows: [
      VariablePayRowModel(criteria: 'Malpractice Detection', achievement: '93%', earnedAmount: 1800),
      VariablePayRowModel(criteria: 'Policy Violation', achievement: '82%', earnedAmount: 1800),
    ],
  ),
];
