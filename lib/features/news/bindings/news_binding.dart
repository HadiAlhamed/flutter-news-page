import 'package:get/get.dart';
import 'package:my_news_app/features/news/controllers/news_controller.dart';

class NewsBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => NewsController());
  }
}
