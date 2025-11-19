import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import '../controllers/bookmark_controller.dart';

class TvBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(HomeController());
    Get.put(BookmarkController());
    
  }
}
