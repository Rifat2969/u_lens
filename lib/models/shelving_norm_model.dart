class ShelvingNormModel {
  final String category;
  final String brand;
  final int minReqQty;

  ShelvingNormModel({required this.category, required this.brand, required this.minReqQty});

  static List<ShelvingNormModel> dummyList() {
    return [
      ShelvingNormModel(category: 'Health Care', brand: 'Fabsol', minReqQty: 10),
      ShelvingNormModel(category: 'Personal Care', brand: 'Oral Care', minReqQty: 15),
      ShelvingNormModel(category: 'Beauty & Well-Being', brand: 'Hair Care', minReqQty: 8),
      ShelvingNormModel(category: 'Nutrition', brand: 'Mini Snacks', minReqQty: 20),
      ShelvingNormModel(category: 'Health Care', brand: 'Fabsol', minReqQty: 10),
      ShelvingNormModel(category: 'Personal Care', brand: 'Oral Care', minReqQty: 15),
      ShelvingNormModel(category: 'Beauty & Well-Being', brand: 'Hair Care', minReqQty: 8),
      ShelvingNormModel(category: 'Nutrition', brand: 'Mini Snacks', minReqQty: 20),
      ShelvingNormModel(category: 'Nutrition', brand: 'Mini Snacks', minReqQty: 20),
    ];
  }
}
