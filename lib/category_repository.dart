import 'dart:convert';
import 'dart:io';

import 'package:ubl/utils/api_url.dart';

import 'api_service.dart';
import 'models/visit_call_models/product_category_model.dart';

class CategoryRepository {
  final api = ApiService();

  Future<List<ProductCategoryModel>> fetchCategories() async {
    final res = await api.get(ApiUrl().categories);

    final data = jsonDecode(res.body);

    return (data['data'] as List).map((e) => ProductCategoryModel.fromJson(e)).toList();
  }

  Future<bool> uploadActualImage({required int categoryId, required File file, String? remarks}) async {
    final res = await api.uploadImage(ApiUrl().actualImage, file, {
      "category_id": categoryId.toString(),
      "remarks": remarks ?? "",
    });

    return res.statusCode == 200;
  }
}
