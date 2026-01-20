class ReceiveMaterialsModel {
  final String productName;
  final String productType;
  final double value;

  const ReceiveMaterialsModel({required this.productName, required this.productType, required this.value});
}

List<ReceiveMaterialsModel> receiveMaterialsList = [
  ReceiveMaterialsModel(productName: 'Products Name', productType: 'Products Type', value: 250),
  ReceiveMaterialsModel(productName: 'Product Brochures', productType: 'Print Materials', value: 50),
  ReceiveMaterialsModel(productName: 'Products Name', productType: 'Products Type', value: 250),
  ReceiveMaterialsModel(productName: 'Product Brochures', productType: 'Print Materials', value: 50),
  ReceiveMaterialsModel(productName: 'Products Name', productType: 'Products Type', value: 250),
  ReceiveMaterialsModel(productName: 'Product Brochures', productType: 'Print Materials', value: 50),
  ReceiveMaterialsModel(productName: 'Products Name', productType: 'Products Type', value: 250),
  ReceiveMaterialsModel(productName: 'Product Brochures', productType: 'Print Materials', value: 50),
];
