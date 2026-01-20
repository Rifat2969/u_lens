// sost_ai_result_model.dart
class SostAiResultModel {
  final String sachetName;
  final String company;
  final int visibleQty;
  final bool orientationAdherence;
  final String slotAdherence;
  final String combinedSachetHanger;
  final String brandExclusiveHanger;

  SostAiResultModel({
    required this.sachetName,
    required this.company,
    required this.visibleQty,
    required this.orientationAdherence,
    required this.slotAdherence,
    required this.combinedSachetHanger,
    required this.brandExclusiveHanger,
  });

  // Factory method to create dummy data
  factory SostAiResultModel.dummy() {
    return SostAiResultModel(
      sachetName: "Clear Male Shampoo",
      company: "Unilever Bangladesh Limited",
      visibleQty: 17,
      orientationAdherence: true,
      slotAdherence: "Yes",
      combinedSachetHanger: "Yes",
      brandExclusiveHanger: "No",
    );
  }

  // Method to generate multiple dummy entries
  static List<SostAiResultModel> dummyList() {
    return [
      SostAiResultModel(
        sachetName: "Clear Male Shampoo",
        company: "Unilever Bangladesh Limited",
        visibleQty: 17,
        orientationAdherence: true,
        slotAdherence: "Yes",
        combinedSachetHanger: "Yes",
        brandExclusiveHanger: "Yes",
      ),
      SostAiResultModel(
        sachetName: "Sunsilk Shampoo",
        company: "Unilever Bangladesh Limited",
        visibleQty: 12,
        orientationAdherence: false,
        slotAdherence: "No",
        combinedSachetHanger: "No",
        brandExclusiveHanger: "No",
      ),
      SostAiResultModel(
        sachetName: "Lux Soap",
        company: "Unilever Bangladesh Limited",
        visibleQty: 25,
        orientationAdherence: true,
        slotAdherence: "N/A",
        combinedSachetHanger: "Yes",
        brandExclusiveHanger: "Yes",
      ),
      SostAiResultModel(
        sachetName: "Lifebuoy Soap",
        company: "Unilever Bangladesh Limited",
        visibleQty: 20,
        orientationAdherence: true,
        slotAdherence: "Yes",
        combinedSachetHanger: "Yes",
        brandExclusiveHanger: "No",
      ),
      SostAiResultModel(
        sachetName: "Dove Shampoo",
        company: "Unilever Bangladesh Limited",
        visibleQty: 15,
        orientationAdherence: false,
        slotAdherence: "No",
        combinedSachetHanger: "No",
        brandExclusiveHanger: "Yes",
      ),
    ];
  }

  // Method to get summary data
  static Map<String, dynamic> getSummaryData(List<SostAiResultModel> list) {
    final totalVisibleQty = list.fold<int>(0, (sum, item) => sum + item.visibleQty);
    final totalAdherence = list.where((item) => item.orientationAdherence).length;
    final adherencePercentage = (totalAdherence / list.length * 100).toStringAsFixed(1);

    return {
      'totalVisibleQty': totalVisibleQty,
      'totalAdherence': totalAdherence,
      'adherencePercentage': adherencePercentage,
      'totalItems': list.length,
    };
  }

  // Convert to JSON for API
  Map<String, dynamic> toJson() {
    return {
      'sachetName': sachetName,
      'company': company,
      'visibleQty': visibleQty,
      'orientationAdherence': orientationAdherence,
      'slotAdherence': slotAdherence,
      'combinedSachetHanger': combinedSachetHanger,
      'brandExclusiveHanger': brandExclusiveHanger,
    };
  }

  factory SostAiResultModel.fromJson(Map<String, dynamic> json) {
    return SostAiResultModel(
      sachetName: json['sachetName'] ?? '',
      company: json['company'] ?? '',
      visibleQty: json['visibleQty'] ?? 0,
      orientationAdherence: json['orientationAdherence'] ?? false,
      slotAdherence: json['slotAdherence'] ?? 'N/A',
      combinedSachetHanger: json['combinedSachetHanger'] ?? 'No',
      brandExclusiveHanger: json['brandExclusiveHanger'] ?? 'Not Clear',
    );
  }
}
