class InventoryCountModel {
  String type;
  int quantity;

  InventoryCountModel({required this.type, required this.quantity});
}

List<InventoryCountModel> allCMInventoryCounts = [
  InventoryCountModel(type: "Allocate", quantity: 120),
  InventoryCountModel(type: "Balance", quantity: 80),
  InventoryCountModel(type: "Used", quantity: 40),
];

List<InventoryCountModel> allFSInventoryCounts = [
  InventoryCountModel(type: "Allocate", quantity: 30),
  InventoryCountModel(type: "In-Hand", quantity: 20),
  InventoryCountModel(type: "Used", quantity: 10),
];
