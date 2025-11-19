import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileController extends GetxController {
  var username = "".obs;
  var fullName = "".obs;
  var email = "".obs;
  

  @override
  void onInit() {
    loadUser();
    super.onInit();
  }

  Future<void> loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    username.value = prefs.getString("username") ?? "-";
    fullName.value = prefs.getString("full_name") ?? "-";
    email.value = prefs.getString("email") ?? "-";

  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    Get.offAllNamed("/login");
  }
}
