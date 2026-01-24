import 'package:get/get.dart';
import 'package:task/features/news/news_controller.dart';

class NewsBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => NewsController());
  }
}
