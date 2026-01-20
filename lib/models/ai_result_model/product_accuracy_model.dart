class ProductAccuracyModel {
  final String productName;
  final int plannedQty;
  final int visibleQty;
  final double accuracy;

  ProductAccuracyModel({
    required this.productName,
    required this.plannedQty,
    required this.visibleQty,
    required this.accuracy,
  });
}

List<ProductAccuracyModel> allProductAccuracyList = [
  ProductAccuracyModel(productName: "Lorem ipsum", plannedQty: 3, visibleQty: 2, accuracy: 66),
  ProductAccuracyModel(productName: "Lorem ipsum", plannedQty: 3, visibleQty: 2, accuracy: 66),
  ProductAccuracyModel(productName: "Lorem ipsum", plannedQty: 3, visibleQty: 2, accuracy: 66),
];
