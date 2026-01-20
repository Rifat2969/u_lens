class FSStoreDetailsModel {
  final List<String> photoLinks;
  final String cmName;
  final String time;
  final String date;

  FSStoreDetailsModel({required this.photoLinks, required this.cmName, required this.time, required this.date});
}

List<FSStoreDetailsModel> fsStoreDetails = [
  FSStoreDetailsModel(
    photoLinks: [
      'https://example.com/photo1.jpg',
      'https://example.com/photo2.jpg',
      'https://example.com/photo3.jpg',
      'https://example.com/photo4.jpg',
      'https://example.com/photo5.jpg',
    ],
    cmName: 'John Doe',
    time: '10:30 AM',
    date: '1 Aug 2025',
  ),
];
