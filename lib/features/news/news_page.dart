import 'package:flutter/material.dart';
import 'package:task/features/news/widgets/news_grid.dart';

class NewsPage extends StatelessWidget {
  const NewsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('News')),
      body: NewsGrid(),
    );
  }
}
