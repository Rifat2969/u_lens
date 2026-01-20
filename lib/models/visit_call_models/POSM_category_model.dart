class POSMItem {
  String itemName;
  String value;
  String sampleImage;

  POSMItem({required this.itemName, required this.value, required this.sampleImage});
}

class POSMCategoryWithItems {
  String categoryName;
  List<POSMItem> items;

  POSMCategoryWithItems({required this.categoryName, required this.items});
}

List<POSMCategoryWithItems> allPOSMCategoriesWithItems = [
  POSMCategoryWithItems(
    categoryName: "Health Category",
    items: [
      POSMItem(
        itemName: "PEPSODENT ADVANCED SALT POSTER NOV25 - 1 ",
        value: "135",
        sampleImage: "assets/images/Banner.jpg",
      ),
      POSMItem(itemName: "LUX SUPER STAR BRAND TAG NOV - 25", value: "178", sampleImage: "assets/images/user_1.jpg"),
      POSMItem(itemName: "LUX SUPER STAR BRAND TAG NOV - 25", value: "178", sampleImage: "assets/images/user_1.jpg"),
    ],
  ),
  POSMCategoryWithItems(
    categoryName: "Beauty Category",
    items: [
      POSMItem(itemName: "LUX SUPER STAR BRAND TAG NOV - 25", value: "157", sampleImage: "assets/images/user_3.jpg"),
      POSMItem(itemName: "Vaseline Lotion Stand", value: "69", sampleImage: "assets/images/user_4.jpg"),
      POSMItem(itemName: "Pond's Face Cream Display", value: "143", sampleImage: "assets/images/Banner.jpg"),
    ],
  ),
  POSMCategoryWithItems(
    categoryName: "Cleaning Category",
    items: [
      POSMItem(itemName: "Surf Excel Detergent Display", value: "115", sampleImage: "assets/images/user_2.jpg"),
      POSMItem(itemName: "Domex Floor Cleaner Stand", value: "88", sampleImage: "assets/images/user_1.jpg"),
      POSMItem(itemName: "SOVM", value: "172", sampleImage: "assets/images/Banner.jpg"),
    ],
  ),
];
