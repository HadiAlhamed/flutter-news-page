import 'package:flutter/material.dart';
import 'package:task/features/news/widgets/news_grid.dart';

class NewsPage extends StatelessWidget {
  const NewsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(240, 242, 245, 1),
      appBar: AppBar(
        title: const Text(
          'News',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color.fromRGBO(26, 26, 26, 1),
          ),
        ),
      ),
      body: const NewsGrid(),
    );
  }
}
