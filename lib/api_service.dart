import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:ubl/utils/api_helper.dart';

class ApiService {
  Future<http.Response> get(String url) async {
    return await http.get(Uri.parse(url), headers: ApiHelper.getHeaders());
  }

  Future<http.Response> uploadImage(String url, File file, Map<String, String> fields) async {
    final req = http.MultipartRequest("POST", Uri.parse(url));

    req.headers.addAll(ApiHelper.getHeaders());
    req.fields.addAll(fields);

    req.files.add(await http.MultipartFile.fromPath("image", file.path));

    final streamed = await req.send();
    return await http.Response.fromStream(streamed);
  }
}
