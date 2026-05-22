import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../views/login_view.dart';
import '../views/home_view.dart';

class AuthController extends GetxController {
  void login(String username, String password) async {
    if (username.length < 5) {
      Get.snackbar(
        'Error',
        'Username minimal 5 karakter',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (password == '123230099') {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLoggedIn', true);
      await prefs.setString('username', username);

      Get.offAll(() => const HomeView());
    } else {
      Get.snackbar(
        'Error',
        'Password salah',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  void logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    Get.offAll(() => const LoginView());
  }
}
