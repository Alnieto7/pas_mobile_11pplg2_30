import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_30/controller/splash_controller.dart';


class SplashScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SplashscreenController>(() => SplashscreenController());
  }
}
