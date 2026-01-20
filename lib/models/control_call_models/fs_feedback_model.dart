class FSFeedbackModel {
  final String category;
  double rating;

  FSFeedbackModel({required this.category, this.rating = 0.0});

  FSFeedbackModel copyWith({String? category, double? rating}) {
    return FSFeedbackModel(category: category ?? this.category, rating: rating ?? this.rating);
  }
}
