import 'package:get/get.dart';
import '../routes/app_routes.dart';
import '../pages/splash_page.dart';
import '../pages/login_page.dart';
import '../pages/register_page.dart';
import '../pages/main_page.dart';
import '../pages/home/tvshow_page.dart';
import '../pages/bookmark/bookmark_page.dart';
import '../pages/profile/profile_page.dart';
import '../bindings/auth_binding.dart';
import '../bindings/main_binding.dart';

class AppPages {
  static final pages = [
    GetPage(name: Routes.SPLASH,page: () => SplashPage(),),
    GetPage(name: Routes.LOGIN,page: () => LoginPage(),binding: AuthBinding(),),
    GetPage(name: Routes.REGISTER,page: () => RegisterPage(),binding: AuthBinding(),),
    GetPage(name: Routes.MAIN,page: () => MainPage(),binding: MainBinding(),),
    GetPage(name: Routes.BOOKMARK,page: () => BookmarkPage(),binding: MainBinding(),),
    GetPage(name: Routes.PROFILE,page: () => ProfilePage(),binding: MainBinding(),),
    GetPage(name: '/detail',page: () => TvShowPage(tv: Get.arguments),binding: MainBinding(),),
  ];
}
