import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../controllers/splash_controller.dart';
import '../controllers/tvshow_controller.dart';
import '../controllers/bookmark_controller.dart';
import '../controllers/bottom_nav_controller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthController>(() => AuthController(), fenix: true);
    Get.lazyPut<SplashController>(() => SplashController(), fenix: true);
    Get.lazyPut<TvShowController>(() => TvShowController(), fenix: true);
    Get.lazyPut<BookmarkController>(() => BookmarkController(), fenix: true);
    Get.lazyPut<BottomNavController>(() => BottomNavController(), fenix: true);
  }
}
