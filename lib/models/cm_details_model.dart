class CmDetailsModel {
  final String fsName;
  final String userCode;
  final int qty;

  CmDetailsModel({required this.fsName, required this.userCode, required this.qty});
}

List<CmDetailsModel> cmDetailsList = [
  CmDetailsModel(fsName: "Gulam Mahmud", userCode: "M0020385898", qty: 7),
  CmDetailsModel(fsName: "Abdul Karim", userCode: "M0020385899", qty: 12),
  CmDetailsModel(fsName: "Mohammad Ali", userCode: "M0020385900", qty: 9),
  CmDetailsModel(fsName: "Rahman Khan", userCode: "M0020385901", qty: 15),
  CmDetailsModel(fsName: "Sultan Ahmed", userCode: "M0020385902", qty: 6),
  CmDetailsModel(fsName: "Jamal Uddin", userCode: "M0020385903", qty: 11),
  CmDetailsModel(fsName: "Farid Hossain", userCode: "M0020385904", qty: 8),
  CmDetailsModel(fsName: "Nasir Islam", userCode: "M0020385905", qty: 13),
];
