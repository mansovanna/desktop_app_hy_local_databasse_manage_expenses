// ignore_for_file: unused_element, annotate_overrides

import 'package:app_local/app/core/utils/DesktopApp.dart';
import 'package:app_local/app/core/utils/Responsive.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/screen_controller.dart';

class ScreenView extends GetView<ScreenController> {
  ScreenView({super.key});
  final controller = Get.put(ScreenController());
  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      mobile: _mobileBuilder(),
      tablete: _tableteBuilder(),
      desktop: DesktopApp(),
    );
  }

  Widget _mobileBuilder() {
    return Text("Mobile Phone");
  }

  Widget _tableteBuilder() {
    return Text("Tablete Phone");
  }

  Widget _desktopBuilder() {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: Row(
        children: [
          // Block SizeBox
          Obx(
            () => Container(
              width: controller.isMenuOpen.value ? 5.w : 15.w,
              height: 100.h,
              color: Colors.white,
              child: Column(
                children: [
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      backgroundColor: Colors.transparent,
                      foregroundColor: Colors.red,
                      overlayColor: Colors.amber,
                    ),

                    child: Row(children: [Icon(Icons.home), Text("Dashboard")]),
                  ),
                ],
              ),
            ),
          ),

          // Main content ----------------------------
          Expanded(
            child: SizedBox(
              height: double.infinity,
              width: double.infinity,
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey,
                          spreadRadius: 4,
                          blurRadius: 10,
                          offset: Offset(20, -5),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              IconButton(
                                onPressed: () {
                                  //------------
                                  controller.menuOpen();
                                },
                                icon: Obx(
                                  () => Transform.rotate(
                                    angle: controller.isMenuOpen.value
                                        ? -95
                                        : 0,
                                    child: Icon(Icons.arrow_left_outlined),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Text(
                                "Local Database",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey,
                                  fontSize: 20,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.green),
                              borderRadius: BorderRadius.circular(100),
                            ),
                            child: Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(
                                    left: 15,
                                    right: 10,
                                  ),
                                  child: Text(
                                    "Sovanna",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                CircleAvatar(
                                  radius: 20,
                                  backgroundImage: AssetImage(
                                    'assets/images/profile.png',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: SizedBox(
                      width: double.infinity,
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: List.generate(
                              200,
                              (index) => Text("Hello wolrd${index + 1}"),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
