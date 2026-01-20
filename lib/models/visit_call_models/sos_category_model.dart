class SosCategoryModel {
  final String name;
  final List<String> subCategories;

  SosCategoryModel({required this.name, required this.subCategories});

  static List<SosCategoryModel> dummyCategories() {
    return [
      SosCategoryModel(name: 'Health Care', subCategories: ['Fabsol', 'Home & Hygine']),
      SosCategoryModel(name: 'Personal Care', subCategories: ['Skin Cleansing', 'Oral Care']),
      SosCategoryModel(name: 'Beauty & Well-Being', subCategories: ['Skin care', 'Hair Care']),
      SosCategoryModel(name: 'Nutrition', subCategories: ['Food', 'Mini Snacks']),
    ];
  }
}
