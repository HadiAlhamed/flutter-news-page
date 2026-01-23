import 'package:flutter/material.dart';
import 'package:task/features/news/widgets/article_card.dart';
import 'package:task/features/news/widgets/news_grid_delegate.dart';

class NewsGrid extends StatelessWidget {
  const NewsGrid({super.key});

  final int totalItems = 15; // total number of news articles

  @override
  Widget build(BuildContext context) {
    return GridView.custom(
      gridDelegate: NewsGridDelegate(),
      childrenDelegate: SliverChildBuilderDelegate(
        (context, index) => ArticleCard(index: index),
        childCount: totalItems,
      ),
    );
  }
}
