class ProfileDataModel {
  final String label;
  final String value;

  ProfileDataModel({required this.label, required this.value});
}

List<ProfileDataModel> allProfileData = [
  ProfileDataModel(label: "Employee ID", value: "CM 7076"),
  ProfileDataModel(label: "Email", value: "john@unilever.com"),
  ProfileDataModel(label: "Phone", value: "0192478424"),
  ProfileDataModel(label: "Region", value: "Islam"),
  ProfileDataModel(label: "Town", value: "Gulshan"),
];
