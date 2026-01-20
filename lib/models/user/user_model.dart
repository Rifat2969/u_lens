class UserModel {
  final String phoneNumber;
  final String userType;
  final String name;
  final String employeeId;
  final String territory;
  final String email;
  final String region;
  final String joinDate;
  final String photo;

  UserModel({
    required this.phoneNumber,
    required this.userType,
    required this.name,
    required this.employeeId,
    required this.territory,
    required this.email,
    required this.region,
    required this.joinDate,
    required this.photo,
  });
}

List<UserModel> cmEmployees = [
  UserModel(
    phoneNumber: "01234567890",
    userType: "CM",
    name: "Rashed Mahmud",
    employeeId: "MS4359",
    territory: 'Tejgaon',
    email: "rashed.mahmud@example.com",
    region: "Dhaka North",
    joinDate: "April, 2024",
    photo: 'assets/images/user_1.jpg',
  ),
  UserModel(
    phoneNumber: "01234567891",
    userType: "CM",
    name: "Tanvir Hasan",
    employeeId: "CM002",
    territory: "Mirpur",
    email: "tanvir.hasan@example.com",
    region: "Dhaka",
    joinDate: "2019-05-20",
    photo: 'assets/images/user_2.jpg',
  ),
  UserModel(
    phoneNumber: "01234567892",
    userType: "CM",
    name: "Sajid Hossain",
    employeeId: "CM003",
    territory: "Dhanmondi",
    email: "sajid.hossain@example.com",
    region: "Dhaka",
    joinDate: "2018-11-10",
    photo: 'assets/images/user_3.jpg',
  ),
  UserModel(
    phoneNumber: "01234567893",
    userType: "CM",
    name: "Mahfuz Rahman",
    employeeId: "CM004",
    territory: "Uttara",
    email: "mahfuz.rahman@example.com",
    region: "Dhaka",
    joinDate: "2021-03-05",
    photo: 'assets/images/user_4.jpg',
  ),
  UserModel(
    phoneNumber: "01234567894",
    userType: "CM",
    name: "Imran Ahmed",
    employeeId: "CM005",
    territory: "Gulshan",
    email: "imran.ahmed@example.com",
    region: "Dhaka",
    joinDate: "2017-07-22",
    photo: 'assets/images/user_5.jpg',
  ),
  UserModel(
    phoneNumber: "01234567895",
    userType: "CM",
    name: "Nafis Chowdhury",
    employeeId: "CM006",
    territory: "Banani",
    email: "nafis.chowdhury@example.com",
    region: "Dhaka",
    joinDate: "2020-09-30",
    photo: 'assets/images/user_1.jpg',
  ),
  UserModel(
    phoneNumber: "01234567896",
    userType: "CM",
    name: "Shakib Al Hasan",
    employeeId: "CM007",
    territory: "Mohakhali",
    email: "shakib.alhasan@example.com",
    region: "Dhaka",
    joinDate: "2016-12-18",
    photo: 'assets/images/user_3.jpg',
  ),
];

List<UserModel> fsEmployees = [
  UserModel(
    phoneNumber: "01234567001",
    userType: "FS",
    name: "Farhan Kabir",
    employeeId: "FS001",
    territory: "Tejgaon",
    email: "farhan.kabir@example.com",
    region: "Dhaka-North",
    joinDate: "April, 2024",
    photo: 'assets/images/user_1.jpg',
  ),
  UserModel(
    phoneNumber: "01234567002",
    userType: "FS",
    name: "Mehedi Hasan",
    employeeId: "FS002",
    territory: "Rampura",
    email: "mehedi.hasan@example.com",
    region: "Dhaka",
    joinDate: "2020-04-25",
    photo: 'assets/images/user_2.jpg',
  ),
  UserModel(
    phoneNumber: "01234567003",
    userType: "FS",
    name: "Arif Hossain",
    employeeId: "FS003",
    territory: "Badda",
    email: "arif.hossain@example.com",
    region: "Dhaka",
    joinDate: "2018-06-12",
    photo: 'assets/images/user_3.jpg',
  ),
  UserModel(
    phoneNumber: "01234567004",
    userType: "FS",
    name: "Rakibul Islam",
    employeeId: "FS004",
    territory: "Jatrabari",
    email: "rakibul.islam@example.com",
    region: "Dhaka",
    joinDate: "2017-10-08",
    photo: 'assets/images/user_4.jpg',
  ),
  UserModel(
    phoneNumber: "01234567005",
    userType: "FS",
    name: "Sabbir Rahman",
    employeeId: "FS005",
    territory: "Motijheel",
    email: "sabbir.rahman@example.com",
    region: "Dhaka",
    joinDate: "2021-01-19",
    photo: 'assets/images/user_1.jpg',
  ),
];

List<UserModel> allEmployees = [...cmEmployees, ...fsEmployees];
