import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:pas_mobile_11pplg2_30/binding/home_binding.dart';

import 'package:pas_mobile_11pplg2_30/binding/register_binding.dart';
import 'package:pas_mobile_11pplg2_30/binding/splash_binding.dart';
import 'package:pas_mobile_11pplg2_30/page/home_page.dart';
import 'package:pas_mobile_11pplg2_30/page/login_page.dart';
import 'package:pas_mobile_11pplg2_30/page/register_page.dart';
import 'package:pas_mobile_11pplg2_30/page/splash_screen_page.dart';
import 'package:pas_mobile_11pplg2_30/routes/routes.dart';


class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.splashscreenPage,
      page: () => SplashScreenPage(),
      binding: SplashScreenBinding(),
    ),
    GetPage(
      name: AppRoutes.loginPage,
      page: () => LoginPage(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.registerPage,
      page: () => RegisterPage(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: AppRoutes.homePage,
      page: () => HomePage(),
      binding: HomeBinding(),
    ),
  ];
}
