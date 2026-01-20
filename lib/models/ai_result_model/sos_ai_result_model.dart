class CompanyShelfModel {
  final String companyName;
  final String brand;
  final int? minQty; // nullable to support N/A
  final int visibleQty;
  final String? shelvingNorm; // nullable to support N/A

  CompanyShelfModel({
    required this.companyName,
    required this.brand,
    this.minQty,
    required this.visibleQty,
    this.shelvingNorm,
  });

  factory CompanyShelfModel.fromJson(Map<String, dynamic> json) {
    return CompanyShelfModel(
      companyName: json['companyName'],
      brand: json['brand'],
      minQty: json['minQty'], // can be null
      visibleQty: json['visibleQty'],
      shelvingNorm: json['shelvingNorm'], // can be null
    );
  }

  static Map<String, List<CompanyShelfModel>> dummyListByCategory() {
    return {
      'Skin Care': [
        CompanyShelfModel(companyName: "UBL", brand: "Lux", minQty: 80, visibleQty: 65, shelvingNorm: "Yes"),
        CompanyShelfModel(companyName: "ABC Corp", brand: "Dove", minQty: null, visibleQty: 27, shelvingNorm: "Yes"),
      ],
      'Nutrition': [
        CompanyShelfModel(companyName: "XYZ Ltd", brand: "Lux", minQty: 20, visibleQty: 18, shelvingNorm: "No"),
        CompanyShelfModel(companyName: "PQR Inc", brand: "Olay", minQty: null, visibleQty: 16, shelvingNorm: null),
      ],
      'Hair Care': [
        CompanyShelfModel(companyName: "UBL", brand: "Tresemme", minQty: 15, visibleQty: 12, shelvingNorm: "Yes"),
        CompanyShelfModel(companyName: "ABC Corp", brand: "Pantene", minQty: 10, visibleQty: 9, shelvingNorm: "Yes"),
      ],
      'Health Care': [
        CompanyShelfModel(companyName: "XYZ Ltd", brand: "Dettol", minQty: 20, visibleQty: 18, shelvingNorm: "No"),
        CompanyShelfModel(companyName: "PQR Inc", brand: "Himalaya", minQty: null, visibleQty: 16, shelvingNorm: null),
      ],
    };
  }
}
