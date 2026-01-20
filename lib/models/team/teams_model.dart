class TeamsModel {
  final String name;
  final String time;
  final String id;
  final int outletCompleted;
  final int outletTotal;
  final int target;
  final int targetTotal;
  final int nonPjp;
  final int pjp;
  final int pending;
  final String photo;

  TeamsModel({
    required this.name,
    required this.time,
    required this.id,
    required this.outletCompleted,
    required this.outletTotal,
    required this.target,
    required this.targetTotal,
    required this.nonPjp,
    required this.pjp,
    required this.pending,
    required this.photo,
  });

  String get outletProgress =>
      '$outletCompleted/$outletTotal (${(outletCompleted / outletTotal * 100).toStringAsFixed(0)}% done)';
  String get targetProgress => '$target/$targetTotal';
}

List<TeamsModel> teamData = [
  TeamsModel(
    name: 'Kabir Khan',
    time: '9:15 am',
    id: 'FS 7076',
    outletCompleted: 8,
    outletTotal: 10,
    target: 90,
    targetTotal: 100,
    nonPjp: 60,
    pjp: 60,
    pending: 60,
    photo: 'assets/images/user_1.jpg',
  ),
  TeamsModel(
    name: 'John Doe',
    time: '10:30 am',
    id: 'FS 7086',
    outletCompleted: 6,
    outletTotal: 8,
    target: 75,
    targetTotal: 100,
    nonPjp: 45,
    pjp: 55,
    pending: 20,
    photo: 'assets/images/user_2.jpg',
  ),
  TeamsModel(
    name: 'Sarah Smith',
    time: '11:45 am',
    id: 'FS 7156',
    outletCompleted: 9,
    outletTotal: 12,
    target: 85,
    targetTotal: 100,
    nonPjp: 50,
    pjp: 70,
    pending: 30,
    photo: 'assets/images/user_3.jpg',
  ),
  TeamsModel(
    name: 'Mike Johnson',
    time: '1:20 pm',
    id: 'FS 7456',
    outletCompleted: 7,
    outletTotal: 9,
    target: 80,
    targetTotal: 100,
    nonPjp: 40,
    pjp: 65,
    pending: 25,
    photo: 'assets/images/user_4.jpg',
  ),
];
