import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_13/routes/app_routes.dart';
import '../controllers/auth_controller.dart';

class LoginPage extends StatelessWidget {
  final authC = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade100,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),
          child: Column(
            children: [
              Text('Welcome Back!', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.blue.shade900)),
              SizedBox(height: 10),
              Text('Login to continue', style: TextStyle(color: Colors.blueGrey)),
              SizedBox(height: 30),

              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)]),
                child: Column(
                  children: [
                    TextField(controller: authC.usernameC, decoration: InputDecoration(labelText: 'Username', prefixIcon: Icon(Icons.person), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))),
                    SizedBox(height: 16),
                    Obx(() => TextField(controller: authC.passwordC, obscureText: authC.hidePass.value, decoration: InputDecoration(labelText: 'Password', prefixIcon: Icon(Icons.lock), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)), suffixIcon: IconButton(icon: Icon(authC.hidePass.value ? Icons.visibility_off : Icons.visibility), onPressed: () => authC.hidePass.value = !authC.hidePass.value)))),
                    SizedBox(height: 20),
                    Obx(() => ElevatedButton(
                      onPressed: authC.isLoading.value ? null : () => authC.login(),
                      style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 48)),
                      child: authC.isLoading.value ? CircularProgressIndicator(color: Colors.white) : Text('Login'),
                    )),
                  ],
                ),
              ),

              SizedBox(height: 12),
              TextButton(onPressed: () => Get.toNamed(Routes.REGISTER), child: Text('Belum punya akun? Register'))
            ],
          ),
        ),
      ),
    );
  }
}
