class ComplianceReportModel {
  String displayName;
  String status; // This is the status for the compliance report
  int overallCompliance;
  int variantWiseCompliance;
  String planogramAdherence;
  String exclusivity;

  ComplianceReportModel({
    required this.displayName,
    required this.status,
    required this.overallCompliance,
    required this.variantWiseCompliance,
    required this.planogramAdherence,
    required this.exclusivity,
  });
}

List<ComplianceReportModel> allComplianceReports = [
  ComplianceReportModel(
    displayName: "Nutrition",
    status: "Failed", // This is compliance status
    overallCompliance: 67,
    variantWiseCompliance: 56,
    planogramAdherence: 'Yes',
    exclusivity: "N/A",
  ),
];
