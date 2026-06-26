import 'dart:async';
import 'package:delivery_app/view/screens/onboarding.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    Future.delayed(const Duration(seconds: 3), () {
      Get.off(const Onboarding());
    });
  }
}
