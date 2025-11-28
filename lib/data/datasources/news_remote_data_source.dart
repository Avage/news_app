import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/constants/constants.dart';
import '../../core/error/failures.dart';
import '../models/article_model.dart';

abstract class NewsRemoteDataSource {
  Future<List<ArticleModel>> getTopHeadlines({String? category, String? query});
}

class NewsRemoteDataSourceImpl implements NewsRemoteDataSource {
  final http.Client client;

  NewsRemoteDataSourceImpl({required this.client});

  @override
  Future<List<ArticleModel>> getTopHeadlines({
    String? category,
    String? query,
  }) async {
    String url =
        '${Constants.baseUrl}${Constants.topHeadlinesEndpoint}?country=us&apiKey=${Constants.apiKey}';
    if (category != null) {
      url += '&category=$category';
    }
    if (query != null) {
      url += '&q=$query';
    }

    final response = await client.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonResponse = json.decode(response.body);
      final List<dynamic> articlesJson = jsonResponse['articles'];
      return articlesJson.map((json) => ArticleModel.fromJson(json)).toList();
    } else {
      throw const ServerFailure('Failed to load news');
    }
  }
}
