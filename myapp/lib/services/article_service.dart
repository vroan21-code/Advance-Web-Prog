import 'dart:convert';

import 'package:http/http.dart' as http;

import '../constants.dart';

class ArticleService {
  Future<List> getAllArticle() async {
    final response = await http.get(Uri.parse('$host/posts'));

    if (response.statusCode == 200) {
      return jsonDecode(response.body) as List;
    }

    throw Exception('Failed to load data from the API.');
  }
}