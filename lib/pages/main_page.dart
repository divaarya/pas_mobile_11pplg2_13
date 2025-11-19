import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_13/pages/bookmark/bookmark_page.dart';
import 'package:pas_mobile_11pplg2_13/pages/home/home_page.dart';
import 'package:pas_mobile_11pplg2_13/pages/profile/profile_page.dart';
import '../controllers/home_controller.dart';
import '../controllers/profile_controller.dart';

class MainPage extends StatelessWidget {
  final HomeController homeC = Get.put(HomeController());
  final ProfileController profileC = Get.put(ProfileController());

  final RxInt index = 0.obs;

  final List<Widget> pages = [
    HomePage(),
    BookmarkPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        body: pages[index.value],

        bottomNavigationBar: BottomNavigationBar(
          currentIndex: index.value,
          onTap: (i) => index.value = i,
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.grey,
          showUnselectedLabels: true,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.tv),
              label: "TV Shows",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.bookmark),
              label: "Favorite",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: "Profile",
            ),
          ],
        ),
      );
    });
  }
}
