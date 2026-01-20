class MaterialsDistributionModel {
  final List<DistributionPoint> distributionPoints;

  MaterialsDistributionModel({required this.distributionPoints});

  factory MaterialsDistributionModel.dummy() {
    return MaterialsDistributionModel(
      distributionPoints: [
        DistributionPoint(
          userName: "Trump",
          materials: [
            MaterialItem(name: "Shelf Talker", count: 12),
            MaterialItem(name: "Display Stand", count: 8),
            MaterialItem(name: "Banners", count: 15),
            MaterialItem(name: "Posters", count: 25),
            MaterialItem(name: "Cutout", count: 5),
          ],
        ),
        DistributionPoint(
          userName: "Hitler",
          materials: [
            MaterialItem(name: "Shelf Talker", count: 7),
            MaterialItem(name: "Display Stand", count: 3),
            MaterialItem(name: "Banners", count: 10),
            MaterialItem(name: "Posters", count: 18),
            MaterialItem(name: "Cutout", count: 2),
          ],
        ),
        DistributionPoint(
          userName: "Putin",
          materials: [
            MaterialItem(name: "Shelf Talker", count: 15),
            MaterialItem(name: "Display Stand", count: 12),
            MaterialItem(name: "Banners", count: 8),
            MaterialItem(name: "Posters", count: 30),
            MaterialItem(name: "Cutout", count: 7),
          ],
        ),
        DistributionPoint(
          userName: "Kim",
          materials: [
            MaterialItem(name: "Shelf Talker", count: 9),
            MaterialItem(name: "Display Stand", count: 6),
            MaterialItem(name: "Banners", count: 12),
            MaterialItem(name: "Posters", count: 22),
            MaterialItem(name: "Cutout", count: 4),
          ],
        ),
        DistributionPoint(
          userName: "Modi",
          materials: [
            MaterialItem(name: "Shelf Talker", count: 11),
            MaterialItem(name: "Display Stand", count: 9),
            MaterialItem(name: "Banners", count: 14),
            MaterialItem(name: "Posters", count: 28),
            MaterialItem(name: "Cutout", count: 6),
          ],
        ),
      ],
    );
  }
}

class DistributionPoint {
  final String userName;
  final List<MaterialItem> materials;

  DistributionPoint({required this.userName, required this.materials});

  int getCountByName(String materialName) {
    try {
      return materials.firstWhere((material) => material.name == materialName).count;
    } catch (e) {
      return 0;
    }
  }
}

class MaterialItem {
  final String name;
  final int count;

  MaterialItem({required this.name, required this.count});
}
