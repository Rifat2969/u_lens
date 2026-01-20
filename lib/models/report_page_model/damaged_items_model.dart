// ignore_for_file: non_constant_identifier_names

class DamagedItemsModel {
  String ProductName;
  String DamagedDate;

  DamagedItemsModel({required this.ProductName, required this.DamagedDate});
}

List<DamagedItemsModel> allDamagedItems = [
  DamagedItemsModel(ProductName: 'POSH Name:', DamagedDate: 'Damaged on 7 sep 2025'),
  DamagedItemsModel(ProductName: 'POSH Name:', DamagedDate: 'Damaged on 7 sep 2025'),
  DamagedItemsModel(ProductName: 'POSH Name:', DamagedDate: 'Damaged on 7 sep 2025'),
];
