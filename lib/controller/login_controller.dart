import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:pas_mobile_11pplg2_30/database/APIService.dart';
import 'package:pas_mobile_11pplg2_30/model/login_model.dart';
import 'package:pas_mobile_11pplg2_30/routes/routes.dart';
import 'package:shared_preferences/shared_preferences.dart';


class LoginController extends GetxController {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final obscurePassword = true.obs;
  final isLoading = false.obs;

  void toggleObscure() {
    obscurePassword.value = !obscurePassword.value;
  }

  Future<void> login() async {
    final username = usernameController.text.trim();
    final password = passwordController.text.trim();

    if (username.isEmpty || password.isEmpty) {
      Get.snackbar("Error", "Semua field harus diisi!");
      return;
    }

    isLoading.value = true;

    try {
      LoginModel user = await ApiService.login(username, password);

      // Simpan token di SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', user.token);
      await prefs.setString('username', username);

      Get.offAllNamed(AppRoutes.homePage);
    } catch (e) {
      Get.snackbar("Login Gagal", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');

    Get.offAllNamed(AppRoutes.loginPage);
  }
}