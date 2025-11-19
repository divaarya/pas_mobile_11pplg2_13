import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';

class RegisterPage extends StatelessWidget {
  final authC = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade100,
      appBar: AppBar(title: Text('Register'), backgroundColor: Colors.blue),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            SizedBox(height: 10),
            Container(
              padding: EdgeInsets.all(18),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)]),
              child: Column(
                children: [
                  TextField(controller: authC.nameC, decoration: InputDecoration(labelText: 'Full Name', prefixIcon: Icon(Icons.badge), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))),
                  SizedBox(height: 12),
                  TextField(controller: authC.emailC, decoration: InputDecoration(labelText: 'Email', prefixIcon: Icon(Icons.email), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))),
                  SizedBox(height: 12),
                  TextField(controller: authC.usernameC, decoration: InputDecoration(labelText: 'Username', prefixIcon: Icon(Icons.person), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))),
                  SizedBox(height: 12),
                  Obx(() => TextField(controller: authC.passwordC, obscureText: authC.hidePass.value, decoration: InputDecoration(labelText: 'Password', prefixIcon: Icon(Icons.lock), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)), suffixIcon: IconButton(onPressed: () => authC.hidePass.value = !authC.hidePass.value, icon: Icon(authC.hidePass.value ? Icons.visibility_off : Icons.visibility))))),
                  SizedBox(height: 16),
                  Obx(() => ElevatedButton(onPressed: authC.isLoading.value ? null : () => authC.register(), child: authC.isLoading.value ? CircularProgressIndicator(color: Colors.white) : Text('Register'), style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 48)))),
                ],
              ),
            ),
            SizedBox(height: 12),
            TextButton(onPressed: () => Get.back(), child: Text('Sudah punya akun? Login')),
          ],
        ),
      ),
    );
  }
}
