import 'package:get/get.dart';
import 'package:newsapp/app/modules/home/controllers/news_controller.dart';

class AppBinding implements Bindings {
  
  @override
  void dependencies() {
    Get.put<NewsController>(NewsController(), permanent: true);
  }
}