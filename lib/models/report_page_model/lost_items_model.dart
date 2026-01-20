// ignore_for_file: non_constant_identifier_names

class LostItemsModel {
  String ProductName;
  String DamagedDate;

  LostItemsModel({required this.ProductName, required this.DamagedDate});
}

List<LostItemsModel> allLostItems = [LostItemsModel(ProductName: 'POSH Name:', DamagedDate: 'Damaged on 7 sep 2025')];
