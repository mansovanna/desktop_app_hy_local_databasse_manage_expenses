import 'package:app_local/app/core/utils/Responsive.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      mobile: _mobileBuilder(),
      tablete: _tableteBuilder(),
      desktop: _desktopBuilder(),
    );
  }

  Widget _mobileBuilder() {
    return Text("Mobile Phone");
  }

  Widget _tableteBuilder() {
    return Text("Tablete Phone");
  }

  Widget _desktopBuilder() {
    return Text('Desk Top App Home Page');
  }
}
