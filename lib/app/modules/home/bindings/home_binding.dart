import 'package:get/get.dart';
import 'package:newsapp/app/modules/home/controllers/news_controller.dart';
// 1. Class Binding harus implements interface Bindings dari GetX
class HomeBinding implements Bindings {
  
  // 2. Method dependencies() dipanggil saat route ke HomeView dibuka
  @override
  void dependencies() {
    // 3. Get.lazyPut artinya:
    //    - Controller hanya dibuat saat pertama kali dibutuhkan (lazy)
    //    - Controller akan otomatis didestroy saat HomeView ditutup
    Get.lazyPut<NewsController>(() => NewsController());
  }
}
