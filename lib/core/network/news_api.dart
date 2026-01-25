import 'package:flutter/foundation.dart';
import 'package:task/core/network/api_endpoints.dart';
import 'package:task/core/network/dio_client.dart';
import 'package:task/features/news/models/news_model.dart';

class NewsApi {
  final DioClient _dioClient = DioClient();

  Future<List<NewsModel>> getNewsArticles({required int page}) async {
    try {
      final response = await _dioClient.dio.get(
        ApiEndpoints.topHeadlines,
        queryParameters: {'page': page, 'language': 'en'},
      );

      if (response.statusCode == 200) {
        if (kDebugMode) {
          debugPrint("Fetched data successfully for page $page");
        }

        final data = response.data;
        // Ensure articles is treated as a List
        final articlesList = data['articles'] as List? ?? [];

        return articlesList
            .map(
              (article) => NewsModel.fromJson(article as Map<String, dynamic>),
            )
            .toList();
      } else {
        throw Exception("Server Error: ${response.statusCode}");
      }
    } catch (err) {
      if (kDebugMode) {
        debugPrint("Error fetching news: $err");
      }
      rethrow;
    }
  }
}
