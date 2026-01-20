class ProductCategoryModel {
  final int id;
  final String name;
  final String type;
  final String? icon;
  final String? validationPeriod;
  final String? sampleDisplay; // ← from API

  ProductCategoryModel({
    required this.id,
    required this.name,
    this.icon,
    this.validationPeriod,
    this.sampleDisplay,
    required this.type,
  });

  factory ProductCategoryModel.fromJson(Map<String, dynamic> json) {
    return ProductCategoryModel(
      id: json["id"],
      name: json["name"],
      icon: json["icon"],
      type: json["Fixed"],
      validationPeriod: json["validation_period"],
      sampleDisplay: json["sample_display"],
    );
  }

  static List<ProductCategoryModel> dummyList() {
    return [
      ProductCategoryModel(id: 1, name: "Skin Care", sampleDisplay: null, type: 'Fixed'),
      ProductCategoryModel(id: 2, name: "Nutrition", sampleDisplay: null, type: 'Waved'),
      ProductCategoryModel(id: 3, name: "Hair Care", sampleDisplay: null, type: 'Waved'),
      ProductCategoryModel(id: 3, name: "Health Care", sampleDisplay: null, type: 'Fixed'),
    ];
  }
}
