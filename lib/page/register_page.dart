import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_30/component/custom_Button.dart';
import 'package:pas_mobile_11pplg2_30/component/custom_card.dart';
import 'package:pas_mobile_11pplg2_30/component/custom_textfield.dart';
import 'package:pas_mobile_11pplg2_30/controller/register_controller.dart';


class RegisterPage extends StatelessWidget {
  RegisterPage({super.key});

  final controller = Get.find<RegisterController>();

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
                  Icons.person_add_alt_1_rounded,
                  size: 60,
                  color: Colors.blue[700],
                ),
                const SizedBox(height: 16),
                const Text(
                  "Buat Akun Baru",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  "Isi data untuk mendaftar",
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
                MyTextField(
                  textEditingController: controller.fullnameController,
                  labelText: 'Fullname',
                  inputDecoration: const InputDecoration(),
                  icon: Icons.badge_outlined,
                ),
                const SizedBox(height: 16),
                MyTextField(
                  textEditingController: controller.emailController,
                  labelText: 'Email',
                  inputDecoration: const InputDecoration(),
                  icon: Icons.email_outlined,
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
                  text: 'Daftar',
                  textColor: Colors.white,
                  background: Colors.blue,
                  onPressed: () {
                    controller.register();
                  },
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Sudah punya akun?"),
                    TextButton(
                      onPressed: () {
                        Get.back();
                      },
                      child: const Text("Masuk"),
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
