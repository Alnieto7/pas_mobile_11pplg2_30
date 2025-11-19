import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:pas_mobile_11pplg2_30/controller/splash_controller.dart';


class SplashScreenPage extends StatelessWidget {
  SplashScreenPage({super.key});

  final controller = Get.find<SplashscreenController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueAccent,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 48,
              backgroundColor: Colors.white,
              child: Icon(
                Icons.shopping_bag_rounded,
                size: 60,
                color: Colors.blueAccent,
              ),
            ),
            SizedBox(height: 24),
            // Judul aplikasi
            Text(
              'PAS Mobile 11 PPLG 2',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 1.2,
              ),
            ),
            SizedBox(height: 16),
            // Deskripsi singkat
            Text(
              'Selamat datang di aplikasi Anda!',
              style: TextStyle(
                fontSize: 16,
                color: Colors.white70,
              ),
            ),
            SizedBox(height: 32),
            // Animasi loading
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}