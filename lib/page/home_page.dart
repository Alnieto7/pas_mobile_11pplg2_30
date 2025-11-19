import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_30/controller/home_controller.dart';
import 'package:pas_mobile_11pplg2_30/page/favorite_page.dart';
import 'package:pas_mobile_11pplg2_30/page/movie_page.dart';
import 'package:pas_mobile_11pplg2_30/page/profilePage.dart';


class HomePage extends StatelessWidget {
  HomePage({super.key});

  final controller = Get.find<HomeController>();

  final List<Widget> pages = [MoviePage(), FavoritePage(), ProfilePage()];

  final List<String> titles = [
    "Toko Produk",
    "Favorit Saya",
    "Profil Pengguna",
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xFF1976D2),
          title: Text(
            titles[controller.selectedIndex.value],
            style: const TextStyle(color: Colors.white),
          ),
          centerTitle: true,
          elevation: 1.0,
        ),
        body: IndexedStack(
          index: controller.selectedIndex.value,
          children: pages,
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: controller.selectedIndex.value,
          onTap: (index) => controller.changeIndex(index),
          backgroundColor: Color(0xFF1976D2),
          type: BottomNavigationBarType.fixed,

          selectedItemColor: Color.fromARGB(255, 255, 255, 255),
          unselectedItemColor: Color.fromARGB(255, 255, 255, 255),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.movie),
              label: "Movie",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border),
              label: "Favorit",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              label: "Profil",
            ),
          ],
        ),
      ),
    );
  }
}
