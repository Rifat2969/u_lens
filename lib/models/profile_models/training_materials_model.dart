class TrainingMaterialModel {
  final String title;
  final String type;
  final String duration;

  TrainingMaterialModel({required this.title, required this.type, required this.duration});
}

List<TrainingMaterialModel> allTrainingMaterials = [
  TrainingMaterialModel(title: "Product Display Guidelines", type: "Video", duration: "20 min"),
  TrainingMaterialModel(title: "POSM Execution Manual", type: "PDF", duration: "15 pages"),
  TrainingMaterialModel(title: "Display Examples", type: "Images", duration: "12 photos"),
  TrainingMaterialModel(title: "Customer Communication Tips", type: "Audio", duration: "20 min"),
  TrainingMaterialModel(title: "New Product Training", type: "Video", duration: "20 min"),
];
