import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_news_app/features/news/controllers/news_controller.dart';
import 'package:my_news_app/features/news/widgets/article_card.dart';
import 'package:my_news_app/features/news/widgets/news_grid_delegate.dart';

class NewsGrid extends StatelessWidget {
  const NewsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final NewsController newsController = Get.find<NewsController>();
    return GridView.custom(
      controller: newsController.scrollController,
      gridDelegate: NewsGridDelegate(),
      childrenDelegate: SliverChildBuilderDelegate(
        (context, index) =>
            ArticleCard(index: index, article: newsController.articles[index]),
        childCount: newsController.articles.length,
      ),
    );
  }
}
