import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_30/component/custom_Button.dart';
import 'package:pas_mobile_11pplg2_30/component/custom_card.dart';
import 'package:pas_mobile_11pplg2_30/component/custom_textfield.dart';
import 'package:pas_mobile_11pplg2_30/controller/login_controller.dart';
import 'package:pas_mobile_11pplg2_30/routes/routes.dart';


class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final controller = Get.find<LoginController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: CustomCard(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Icon(
                  Icons.shopping_bag,
                  size: 60,
                  color: const Color.fromARGB(255, 25, 118, 210),
                ),
                const SizedBox(height: 16),
                const Text(
                  "Selamat Datang",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  "Masuk untuk melanjutkan",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                ),
                const SizedBox(height: 32),
                MyTextField(
                  textEditingController: controller.usernameController,
                  labelText: 'Username',
                  inputDecoration: const InputDecoration(),
                  icon: Icons.person_outline,
                ),
                const SizedBox(height: 16),
                Obx(
                  () => MyTextField(
                    textEditingController: controller.passwordController,
                    labelText: 'Password',
                    inputDecoration: const InputDecoration(),
                    icon: Icons.lock_outline,
                    obscureText: controller.obscurePassword.value,
                    suffixIcon: IconButton(
                      icon: Icon(
                        controller.obscurePassword.value
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed: controller.toggleObscure,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                CustomButton(
                  text: 'Login',
                  textColor: Colors.white,
                  background: Colors.blue,
                  onPressed: () {
                    controller.login();
                  },
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Belum punya akun?"),
                    TextButton(
                      onPressed: () {
                        Get.toNamed(AppRoutes.registerPage);
                      },
                      child: const Text("Daftar"),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
