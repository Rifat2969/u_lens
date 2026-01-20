// posm_ai_result_model.dart

class PosmAiResultModel {
  final double aiAccuracy;
  final List<MaterialItem> materials;
  final List<TypeItem> typeAnalysis;

  PosmAiResultModel({required this.aiAccuracy, required this.materials, required this.typeAnalysis});

  // Dummy data for testing
  factory PosmAiResultModel.dummy() {
    return PosmAiResultModel(
      aiAccuracy: 92.5,
      materials: [
        MaterialItem(materialName: 'Standee - Clear Shampoo', inputQty: 10, visibleQty: 8, accuracy: 80.0),
        MaterialItem(materialName: 'Poster - Lux Body Wash', inputQty: 15, visibleQty: 14, accuracy: 93.3),
        MaterialItem(materialName: 'Sticker - Sunsilk', inputQty: 50, visibleQty: 45, accuracy: 90.0),
        MaterialItem(materialName: 'Hanger - Lifebuoy', inputQty: 20, visibleQty: 18, accuracy: 90.0),
        MaterialItem(materialName: 'Banner - Dove', inputQty: 5, visibleQty: 4, accuracy: 80.0),
        MaterialItem(materialName: 'Leaflet - Rexona', inputQty: 100, visibleQty: 85, accuracy: 85.0),
      ],
      typeAnalysis: [TypeItem(type: 'Unilever Bangladesh', presenceCount: 4, sovmByCount: 100, sovmBySurface: 100)],
    );
  }

  // Additional dummy data variations
  factory PosmAiResultModel.dummyHighAccuracy() {
    return PosmAiResultModel(
      aiAccuracy: 98.7,
      materials: [
        MaterialItem(materialName: 'Standee - Clear Shampoo', inputQty: 10, visibleQty: 10, accuracy: 100.0),
        MaterialItem(materialName: 'Poster - Lux Body Wash', inputQty: 15, visibleQty: 15, accuracy: 100.0),
      ],
      typeAnalysis: [
        TypeItem(type: 'Standee', presenceCount: 10, sovmByCount: 50.0, sovmBySurface: 45.5),
        TypeItem(type: 'Poster', presenceCount: 15, sovmByCount: 75.0, sovmBySurface: 54.5),
      ],
    );
  }

  // Get total input quantity
  int get totalInputQty {
    return materials.fold(0, (sum, item) => sum + item.inputQty);
  }

  // Get total visible quantity
  int get totalVisibleQty {
    return materials.fold(0, (sum, item) => sum + item.visibleQty);
  }

  // Get overall accuracy
  double get overallAccuracy {
    if (materials.isEmpty) return 0.0;
    final totalAccuracy = materials.fold(0.0, (sum, item) => sum + item.accuracy);
    return totalAccuracy / materials.length;
  }

  // Get total presence count
  int get totalPresenceCount {
    return typeAnalysis.fold(0, (sum, item) => sum + item.presenceCount);
  }

  // Get total SOVM by count
  double get totalSovmByCount {
    return typeAnalysis.fold(0.0, (sum, item) => sum + item.sovmByCount);
  }

  // Get total SOVM by surface
  double get totalSovmBySurface {
    return typeAnalysis.fold(0.0, (sum, item) => sum + item.sovmBySurface);
  }
}

class MaterialItem {
  final String materialName;
  final int inputQty;
  final int visibleQty;
  final double accuracy;

  MaterialItem({required this.materialName, required this.inputQty, required this.visibleQty, required this.accuracy});

  // Helper method for display
  String get accuracyFormatted => '${accuracy.toStringAsFixed(1)}%';
}

class TypeItem {
  final String type;
  final int presenceCount;
  final double sovmByCount; // percentage
  final double sovmBySurface; // percentage

  TypeItem({required this.type, required this.presenceCount, required this.sovmByCount, required this.sovmBySurface});

  // Helper methods for display
  String get sovmByCountFormatted => '${sovmByCount.toStringAsFixed(1)}%';
  String get sovmBySurfaceFormatted => '${sovmBySurface.toStringAsFixed(1)}%';
}

// Extension for JSON conversion
extension PosmAiResultModelExtensions on PosmAiResultModel {
  Map<String, dynamic> toJson() {
    return {
      'aiAccuracy': aiAccuracy,
      'materials': materials.map((item) => item.toJson()).toList(),
      'typeAnalysis': typeAnalysis.map((item) => item.toJson()).toList(),
    };
  }
}

extension MaterialItemExtensions on MaterialItem {
  Map<String, dynamic> toJson() {
    return {'materialName': materialName, 'inputQty': inputQty, 'visibleQty': visibleQty, 'accuracy': accuracy};
  }
}

extension TypeItemExtensions on TypeItem {
  Map<String, dynamic> toJson() {
    return {'type': type, 'presenceCount': presenceCount, 'sovmByCount': sovmByCount, 'sovmBySurface': sovmBySurface};
  }
}

class PosmSummaryData {
  final double aiAccuracy;
  final int totalMaterials;
  final int totalInputQty;
  final int totalVisibleQty;
  final double overallAccuracy;
  final int totalTypes;
  final int totalPresenceCount;

  PosmSummaryData({
    required this.aiAccuracy,
    required this.totalMaterials,
    required this.totalInputQty,
    required this.totalVisibleQty,
    required this.overallAccuracy,
    required this.totalTypes,
    required this.totalPresenceCount,
  });

  factory PosmSummaryData.fromModel(PosmAiResultModel model) {
    return PosmSummaryData(
      aiAccuracy: model.aiAccuracy,
      totalMaterials: model.materials.length,
      totalInputQty: model.totalInputQty,
      totalVisibleQty: model.totalVisibleQty,
      overallAccuracy: model.overallAccuracy,
      totalTypes: model.typeAnalysis.length,
      totalPresenceCount: model.totalPresenceCount,
    );
  }
}
