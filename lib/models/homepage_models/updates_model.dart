class Updates {
  String quarry;
  String targetValue;
  String completedValue;

  Updates({required this.quarry, required this.targetValue, required this.completedValue});
}

List<Updates> allCMUpdates = [
  Updates(quarry: "Today's PJP", targetValue: '12', completedValue: '8'),
  Updates(quarry: "Pending Routes", targetValue: '2', completedValue: ''),
  Updates(quarry: "Strike Rate", targetValue: '', completedValue: '87'),
  Updates(quarry: "Materials in Hand", targetValue: '45', completedValue: ''),
];

List<Updates> allFSUpdates = [
  Updates(quarry: "Pending Route", targetValue: '', completedValue: '8'),
  Updates(quarry: "Pending Outlets", targetValue: '', completedValue: '32'),
  Updates(quarry: "Passed Outlets", targetValue: '', completedValue: '45'),
  Updates(quarry: "Failed Outlets", targetValue: '', completedValue: '5'),
];
