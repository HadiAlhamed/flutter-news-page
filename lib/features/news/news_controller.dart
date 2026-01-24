import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:task/core/network/news_api.dart';
import 'package:task/features/news/news_model.dart';

class NewsController extends GetxController {
  final NewsApi _newsApi = NewsApi();
  // I will have two getBuilders one for the entire list of articles
  // and one for the bottom spinner when loading more articles
  //I think this is enough
  List<NewsModel> articles = <NewsModel>[];
  bool isLoading = false;
  bool isMoreLoading = false;
  int _currentPage = 1;
  @override
  void onInit() {
    super.onInit();
    fetchNews(isInitial: true);
  }

  void setIsLoading(bool value) {
    isLoading = value;
    update(['news_list']);
  }

  void setIsMoreLoading(bool value) {
    isMoreLoading = value;
    update(['bottom_spinner']);
  }

  void addArticles(List<NewsModel> newArticles) {
    if (articles.isEmpty) {
      articles = newArticles;
    } else {
      articles.addAll(newArticles);
    }
  }

  Future<void> fetchNews({bool isInitial = false}) async {
    if (isMoreLoading || (isLoading && !isInitial)) {
      return; //we are already fetching right now , no need to fetch more
    }

    try {
      if (isInitial) {
        _currentPage = 1;
        setIsLoading(true);
      } else {
        setIsMoreLoading(true);
      }

      // Fetch data ( 22 articles per page)
      final results = await _newsApi.getNewsArticles(page: _currentPage);

      if (results.isNotEmpty) {
        addArticles(results);
        _currentPage++; //meaning there are more articles to fetch
      } else if (!isInitial) {
        Get.snackbar("Info", "No more news available");
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch news");
    } finally {
      debugPrint("finally reached");
      isLoading = false;
      isMoreLoading = false;
      update(['news_list', 'bottom_spinner']);
    }
  }
}
