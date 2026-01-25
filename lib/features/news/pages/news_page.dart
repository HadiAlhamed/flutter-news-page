import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_news_app/features/news/controllers/news_controller.dart';
import 'package:my_news_app/features/news/widgets/news_grid.dart';

class NewsPage extends StatelessWidget {
  const NewsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final NewsController newsController = Get.find<NewsController>();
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
      body: Column(
        children: [
          Expanded(
            child: GetBuilder<NewsController>(
              init: newsController,
              id: 'news_list',
              builder: (controller) {
                if (controller.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                return const NewsGrid();
              },
            ),
          ),
          GetBuilder<NewsController>(
            init: newsController,
            id: 'bottom_spinner',
            builder: (controller) {
              // Only takes up space when actually loading more
              return controller.isMoreLoading
                  ? const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: CircularProgressIndicator(),
                    )
                  : const SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }
}
