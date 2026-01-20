import 'dart:io';

import 'package:flutter/material.dart';

import '../category_repository.dart';
import '../models/visit_call_models/product_category_model.dart';

class CategoryShelfController with ChangeNotifier {
  final repo = CategoryRepository();

  List<ProductCategoryModel> categories = [];
  Map<int, File?> actualImages = {};
  Map<int, String?> remarks = {};

  Future<void> loadCategories() async {
    categories = await repo.fetchCategories();
    notifyListeners();
  }

  void setActualImage(int categoryId, File file) {
    actualImages[categoryId] = file;
    notifyListeners();
  }

  void setRemark(int categoryId, String remark) {
    remarks[categoryId] = remark;
    notifyListeners();
  }

  Future<void> uploadAll() async {
    for (var cat in categories) {
      final img = actualImages[cat.id];
      if (img != null) {
        await repo.uploadActualImage(categoryId: cat.id, file: img, remarks: remarks[cat.id]);
      }
    }
  }
}
