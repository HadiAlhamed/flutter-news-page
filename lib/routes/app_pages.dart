import 'package:get/get.dart';
import 'package:task/features/news/bindings/news_binding.dart';
import 'package:task/features/news/news_page.dart';
import 'package:task/routes/app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: Routes.NEWS,
      page: () => const NewsPage(),
      binding: NewsBindings(),
    ),

    //add the article details page later
  ];
}
