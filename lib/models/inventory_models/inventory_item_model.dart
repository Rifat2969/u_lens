class InventoryItem {
  final String name;
  int quantity;

  InventoryItem({required this.name, required this.quantity});
}

class InventoryCategory {
  final String name;
  final List<InventoryItem> items;

  InventoryCategory({required this.name, required this.items});
}

List<InventoryCategory> allInventoryItems = [
  InventoryCategory(
    name: "Skin Category",
    items: [
      InventoryItem(name: "Shampoo", quantity: 30),
      InventoryItem(name: "Face Wash", quantity: 45),
      InventoryItem(name: "Moisturizer", quantity: 25),
      InventoryItem(name: "Sunscreen", quantity: 60),
      InventoryItem(name: "Toner", quantity: 35),
      InventoryItem(name: "Serum", quantity: 20),
    ],
  ),
  InventoryCategory(
    name: "Hair Category",
    items: [
      InventoryItem(name: "Conditioner", quantity: 40),
      InventoryItem(name: "Hair Oil", quantity: 50),
      InventoryItem(name: "Hair Mask", quantity: 15),
      InventoryItem(name: "Hair Gel", quantity: 30),
      InventoryItem(name: "Hair Spray", quantity: 25),
    ],
  ),
  InventoryCategory(
    name: "Bath & Body",
    items: [
      InventoryItem(name: "Soap", quantity: 80),
      InventoryItem(name: "Body Wash", quantity: 55),
      InventoryItem(name: "Body Lotion", quantity: 40),
      InventoryItem(name: "Bath Salt", quantity: 30),
      InventoryItem(name: "Body Scrub", quantity: 25),
    ],
  ),
  InventoryCategory(
    name: "Makeup",
    items: [
      InventoryItem(name: "Foundation", quantity: 35),
      InventoryItem(name: "Lipstick", quantity: 60),
      InventoryItem(name: "Mascara", quantity: 40),
      InventoryItem(name: "Eyeshadow", quantity: 50),
      InventoryItem(name: "Blush", quantity: 30),
    ],
  ),
  InventoryCategory(
    name: "Accessories",
    items: [
      InventoryItem(name: "Display Stand", quantity: 12),
      InventoryItem(name: "Shelf Talker", quantity: 25),
      InventoryItem(name: "Banners", quantity: 8),
      InventoryItem(name: "Posters", quantity: 15),
      InventoryItem(name: "Signage", quantity: 10),
    ],
  ),
];
