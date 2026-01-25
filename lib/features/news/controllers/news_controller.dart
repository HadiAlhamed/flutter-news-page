import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_news_app/core/network/news_api.dart';
import 'package:my_news_app/features/news/models/news_model.dart';

class NewsController extends GetxController {
  final NewsApi _newsApi = NewsApi();
  // I will have two getBuilders one for the entire list of articles
  // and one for the bottom spinner when loading more articles
  //I think this is enough
  List<NewsModel> articles = <NewsModel>[];
  bool isLoading = false;
  bool isMoreLoading = false;
  bool hasInternetConnection = true;
  int _currentPage = 1;
  final ScrollController scrollController = ScrollController();
  bool hasNextPage = true;
  @override
  void onInit() {
    super.onInit();
    _setupScrollListener();
    fetchNews(isInitial: true);
  }

  void _setupScrollListener() {
    scrollController.addListener(() {
      // Calculate how close we are to the bottom
      double maxScroll = scrollController.position.maxScrollExtent;
      double currentScroll = scrollController.position.pixels;
      double delta =
          200.0; // Threshold to start loading before reaching the end
      if (hasNextPage && maxScroll - currentScroll <= delta) {
        fetchNews();
      }
    });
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
      articles.assignAll(newArticles);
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
      hasInternetConnection = true;
      if (results.isNotEmpty) {
        addArticles(results);
        _currentPage++; //meaning there are more articles to fetch
      } else {
        hasNextPage = false;
        Get.snackbar("Info", "No more news available");
      }
    } catch (error) {
      if (error is DioException &&
          error.type == DioExceptionType.connectionTimeout) {
        hasInternetConnection = false;
        Get.snackbar("Error", "Connection timed out. Please try again.");
      } else {
        Get.snackbar("Error", "Failed to get news");
      }
    } finally {
      isLoading = false;
      isMoreLoading = false;
      update(['news_list', 'bottom_spinner']);
    }
  }

  @override
  void onClose() {
    scrollController.dispose(); //dispose your controller to avoid memory leaks
    super.onClose();
  }
}
