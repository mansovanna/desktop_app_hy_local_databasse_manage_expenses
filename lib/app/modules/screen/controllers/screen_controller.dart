// ignore_for_file: unnecessary_overrides

import 'package:get/get.dart';

class ScreenController extends GetxController {
  RxBool isMenuOpen = RxBool(false);

  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void menuOpen() => isMenuOpen.value = !isMenuOpen.value;
}
