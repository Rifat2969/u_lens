class POSMDamageLostModel {
  String areaName;
  List<POSMDamageLostItem> items;

  POSMDamageLostModel({required this.areaName, required this.items});
}

class POSMDamageLostItem {
  String posmName;
  int damageQuantity;
  int lostQuantity;

  POSMDamageLostItem({required this.posmName, this.damageQuantity = 0, this.lostQuantity = 0});
}

List<POSMDamageLostModel> posmDamageLostData = [
  POSMDamageLostModel(
    areaName: "Mirpur",
    items: [
      POSMDamageLostItem(posmName: "Shelf Talker"),
      POSMDamageLostItem(posmName: "Display Stand"),
      POSMDamageLostItem(posmName: "Banners"),
      POSMDamageLostItem(posmName: "Posters"),
    ],
  ),
  POSMDamageLostModel(
    areaName: "Gulshan",
    items: [
      POSMDamageLostItem(posmName: "Shelf Talker"),
      POSMDamageLostItem(posmName: "Display Stand"),
      POSMDamageLostItem(posmName: "Banners"),
    ],
  ),
];
