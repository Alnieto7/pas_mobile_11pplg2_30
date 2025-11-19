import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_30/controller/home_controller.dart';
import 'package:pas_mobile_11pplg2_30/controller/login_controller.dart';
import 'package:pas_mobile_11pplg2_30/controller/movie_controller.dart';
import 'package:pas_mobile_11pplg2_30/controller/profile_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginController>(() => LoginController());
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<MovieController>(() => MovieController());
    Get.lazyPut<ProfileController>(() => ProfileController());
  }
}
