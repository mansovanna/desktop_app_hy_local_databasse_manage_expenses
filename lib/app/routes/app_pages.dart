// ignore_for_file: constant_identifier_names

import 'package:get/get.dart';

import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/screen/bindings/screen_binding.dart';

import '../modules/screen/views/screen_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SCREEN;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.SCREEN,
      page: () => ScreenView(),
      binding: ScreenBinding(),
      children: [
        GetPage(
          name: _Paths.SCREEN,
          page: () => ScreenView(),
          binding: ScreenBinding(),
        ),
      ],
    ),
  ];
}
