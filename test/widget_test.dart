import 'package:flutter_test/flutter_test.dart';
import 'package:my_news_app/core/network/news_api.dart';
import 'package:my_news_app/features/news/models/news_model.dart';

void main() {
  test(
    'getNewsArticles should return list of articles or throw error',
    () async {
      final service = NewsApi(); // Your service class

      try {
        final articles = await service.getNewsArticles(page: 1);
        expect(articles, isA<List<NewsModel>>());
        print("Found ${articles.length} articles");
      } catch (e) {
        // This proves your rethrow works!
        print("Caught expected error: $e");
        fail("API call failed, but at least we caught the error: $e");
      }
    },
  );
}
