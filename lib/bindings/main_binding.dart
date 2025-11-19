import 'package:get/get.dart';
import '../controllers/tvshow_controller.dart';
import '../controllers/bookmark_controller.dart';
import '../controllers/bottom_nav_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(TvShowController());
    Get.put(BookmarkController());
    Get.put(BottomNavController());
  }
}
