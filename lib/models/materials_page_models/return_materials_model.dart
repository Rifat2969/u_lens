class ReturnMaterialsModel {
  final String productName;
  final String productType;
  final double value;

  const ReturnMaterialsModel({required this.productName, required this.productType, required this.value});
}

List<ReturnMaterialsModel> returnMaterialsList = [
  ReturnMaterialsModel(productName: 'Products Name', productType: 'Products Type', value: 250),
  ReturnMaterialsModel(productName: 'Product Brochures', productType: 'Print Materials', value: 50),
  ReturnMaterialsModel(productName: 'Products Name', productType: 'Products Type', value: 250),
  ReturnMaterialsModel(productName: 'Product Brochures', productType: 'Print Materials', value: 50),
  ReturnMaterialsModel(productName: 'Products Name', productType: 'Products Type', value: 250),
  ReturnMaterialsModel(productName: 'Product Brochures', productType: 'Print Materials', value: 50),
  ReturnMaterialsModel(productName: 'Products Name', productType: 'Products Type', value: 250),
];
