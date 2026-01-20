class POSMReturnModel {
  String areaName;
  List<POSMReturnItem> items;

  POSMReturnModel({required this.areaName, required this.items});
}

class POSMReturnItem {
  String posmName;
  int inHand;
  int returnQuantity;

  POSMReturnItem({required this.posmName, required this.inHand, this.returnQuantity = 0});
}

// Sample data
List<POSMReturnModel> posmReturnData = [
  POSMReturnModel(
    areaName: "Mirpur",
    items: [
      POSMReturnItem(posmName: "Shelf Talker", inHand: 15),
      POSMReturnItem(posmName: "Display Stand", inHand: 8),
      POSMReturnItem(posmName: "Banners", inHand: 12),
      POSMReturnItem(posmName: "Posters", inHand: 20),
    ],
  ),
  POSMReturnModel(
    areaName: "Gulshan",
    items: [
      POSMReturnItem(posmName: "Shelf Talker", inHand: 10),
      POSMReturnItem(posmName: "Display Stand", inHand: 5),
      POSMReturnItem(posmName: "Banners", inHand: 8),
    ],
  ),
];
