// confirm_materials_model.dart
class ConfirmMaterialsModel {
  final String townName;
  final List<CategoryItem> items;

  ConfirmMaterialsModel({required this.townName, required this.items});
}

class CategoryItem {
  final String category;
  final String name;
  final int allocated;
  final int balance;

  CategoryItem({required this.category, required this.name, required this.allocated, required this.balance});
}

// Sample data organized by categories
List<ConfirmMaterialsModel> confirmMaterialsData = [
  ConfirmMaterialsModel(
    townName: "Dhanmondi",
    items: [
      // Beauty Category
      CategoryItem(category: "Beauty", name: "Lipstick Display", allocated: 50, balance: 25),
      CategoryItem(category: "Beauty", name: "Foundation Stand", allocated: 30, balance: 10),
      CategoryItem(category: "Beauty", name: "Makeup Banner", allocated: 40, balance: 15),

      // Health Category
      CategoryItem(category: "Health", name: "Moisturizer Display", allocated: 60, balance: 20),
      CategoryItem(category: "Health", name: "Sunscreen Stand", allocated: 45, balance: 15),
      CategoryItem(category: "Health", name: "Cleanser Rack", allocated: 35, balance: 10),

      // Hair Category
      CategoryItem(category: "Hair", name: "Shampoo Display", allocated: 80, balance: 30),
      CategoryItem(category: "Hair", name: "Conditioner Stand", allocated: 55, balance: 20),
      CategoryItem(category: "Hair", name: "Hair Oil Banner", allocated: 40, balance: 15),
    ],
  ),
];
