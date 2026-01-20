class StoreDetailsModel {
  String name;
  String task;
  String phone;
  String address;
  String status;
  String channel;
  String outletCode;
  double latitude;
  double longitude;
  String storeID;

  StoreDetailsModel({
    required this.name,
    required this.task,
    required this.phone,
    required this.address,
    required this.status,
    required this.latitude,
    required this.longitude,
    required this.channel,
    required this.outletCode,
    required this.storeID,
  });
}

List<StoreDetailsModel> allStoreDetails = [
  StoreDetailsModel(
    name: "Zakir Store ",
    task: "SOVM, SOS, SACHET ",
    phone: '+880123456789',
    address: '123 Main Street, Dhaka',
    status: 'Success',
    channel: 'GBS',
    outletCode: '23652772',
    storeID: 'JD97J9',
    latitude: 23.7808875,
    longitude: 90.2792371,
  ),
  StoreDetailsModel(
    name: "Mahir Store",
    task: "Task: POSM, SOS, SACHET ",
    phone: 'Phone: +880123456789',
    address: 'Address: 123 Main Street, Dhaka',
    status: 'Failed',
    channel: 'BGS',
    outletCode: '11652772',
    storeID: 'JD97J9',

    latitude: 23.7900000,
    longitude: 90.2800000,
  ),
  StoreDetailsModel(
    name: "Rakib Store",
    task: "Task: CSD, SOS, SACHET ",
    phone: 'Phone: +880123456789',
    address: 'Address: 123 Main Street, Dhaka',
    status: 'Failed',
    outletCode: '25686772',
    storeID: 'JD97J9',

    channel: 'SBG',
    latitude: 23.7950000,
    longitude: 90.2850000,
  ),
];
