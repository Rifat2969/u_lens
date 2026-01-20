class StoreStatusModel {
  final String storeName;
  final String address;
  final String code;
  final String status;
  final double? latitude;
  final double? longitude;

  StoreStatusModel({
    required this.storeName,
    required this.address,
    required this.code,
    required this.status,
    required this.latitude,
    required this.longitude,
  });
}

List<StoreStatusModel> allStores = [
  StoreStatusModel(
    storeName: 'Super Mart',
    address: '43 Aga Khan Road, Chalkbazar',
    code: 'SM001',
    status: 'passed',
    latitude: 23.7808875,
    longitude: 90.4142374,
  ),
  StoreStatusModel(
    storeName: 'Quick Stop',
    address: '43 Aga Khan Road, Chalkbazar',
    code: 'QS002',
    status: 'failed',
    latitude: 23.7943284,
    longitude: 90.4068083,
  ),
  StoreStatusModel(
    storeName: 'City Grocery',
    address: '43 Aga Khan Road, Chalkbazar',
    code: 'CG003',
    status: 'passed',
    latitude: 23.7464662,
    longitude: 90.3760155,
  ),
  StoreStatusModel(
    storeName: 'Fresh Market',
    address: '43 Aga Khan Road, Chalkbazar',
    code: 'FM004',
    status: 'failed',
    latitude: 23.8758546,
    longitude: 90.3795435,
  ),
  StoreStatusModel(
    storeName: 'Daily Needs',
    address: '43 Aga Khan Road, Chalkbazar',
    code: 'DN005',
    status: 'passed',
    latitude: 23.8223094,
    longitude: 90.3654163,
  ),
  StoreStatusModel(
    storeName: 'Mega Store',
    address: '43 Aga Khan Road, Chalkbazar',
    code: 'MS006',
    status: 'failed',
    latitude: 23.7334643,
    longitude: 90.4174997,
  ),
  StoreStatusModel(
    storeName: 'Local Mart',
    address: 'Basundhara, Dhaka',
    code: 'LM007',
    status: 'passed',
    latitude: 23.8133166,
    longitude: 90.4241883,
  ),
  StoreStatusModel(
    storeName: 'Express Shop',
    address: 'Mohakhali, Dhaka',
    code: 'ES008',
    status: 'failed',
    latitude: 23.7778176,
    longitude: 90.4053273,
  ),
];
