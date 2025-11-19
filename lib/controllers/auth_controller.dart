import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../routes/app_routes.dart';

class AuthController extends GetxController {
  final usernameC = TextEditingController();
  final passwordC = TextEditingController();
  final nameC = TextEditingController();
  final emailC = TextEditingController();

  RxBool hidePass = true.obs;
  RxBool isLoading = false.obs;

  Future<void> register() async {
    if (usernameC.text.isEmpty ||
        passwordC.text.isEmpty ||
        nameC.text.isEmpty ||
        emailC.text.isEmpty) {
      Get.snackbar("Error", "Semua field harus diisi!");
      return;
    }

    isLoading(true);

    final res = await http.post(
      Uri.parse("https://mediadwi.com/api/latihan/register-user"),
      body: {
        "username": usernameC.text,
        "password": passwordC.text,
        "full_name": nameC.text,
        "email": emailC.text,
      },
    );

    isLoading(false);

    final data = jsonDecode(res.body);

    if (data["status"] == true) {
      Get.snackbar("Success", "Register berhasil!");
      Get.offNamed(Routes.LOGIN); // FIX
    } else {
      Get.snackbar("Error", data["message"] ?? "Register gagal");
    }
  }

  Future<void> login() async {
    if (usernameC.text.isEmpty || passwordC.text.isEmpty) {
      Get.snackbar("Error", "Username & Password wajib diisi!");
      return;
    }

    isLoading(true);

    final res = await http.post(
      Uri.parse("https://mediadwi.com/api/latihan/login"),
      body: {
        "username": usernameC.text,
        "password": passwordC.text,
      },
    );

    isLoading(false);

    final data = jsonDecode(res.body);

    if (data["status"] == true) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString("token", data["token"] ?? "");
      await prefs.setString("username", usernameC.text);

      usernameC.clear();
      passwordC.clear();

      Get.offAllNamed(Routes.MAIN);
    } else {
      Get.snackbar("Login Gagal", data["message"]);
    }
  }
}
