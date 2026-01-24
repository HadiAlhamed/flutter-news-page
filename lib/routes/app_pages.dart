import 'package:get/get.dart';
import 'package:task/features/news/bindings/news_binding.dart';
import 'package:task/features/news/pages/article_page.dart';
import 'package:task/features/news/pages/news_page.dart';
import 'package:task/routes/app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: Routes.NEWS,
      page: () => const NewsPage(),
      binding: NewsBindings(),
    ),
    GetPage(name: Routes.ARTICLE_DETAIL, page: () => const ArticlePage()),
  ];
}
