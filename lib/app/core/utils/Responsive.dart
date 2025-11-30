// ignore_for_file: file_names

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class Responsive {
  static double width(double percentage) {
    return Get.width * (percentage / 100);
  }

  static double height(double percentage) {
    return Get.height * (percentage / 100);
  }

  static double fontSize(double size) {
    return size * Get.textScaleFactor;
  }

  static bool isMobile() {
    return Get.width < 600;
  }

  static bool isTablet() {
    return Get.width >= 600 && Get.width < 1024;
  }

  static bool isDesktop() {
    return Get.width >= 1024;
  }

  // Responsive value based on screen size
  static T responsiveValue<T>({required T mobile, T? tablet, T? desktop}) {
    if (isDesktop() && desktop != null) {
      return desktop;
    } else if (isTablet() && tablet != null) {
      return tablet;
    } else {
      return mobile;
    }
  }

  // Padding responsive
  static double padding() {
    return responsiveValue(mobile: 16.0, tablet: 24.0, desktop: 16.0);
  }

  // Get responsive columns for grid
  static int gridColumns() {
    return responsiveValue(mobile: 2, tablet: 3, desktop: 4);
  }
}

// Extension for easier usage
extension ResponsiveExtension on num {
  double get w => Responsive.width(toDouble());
  double get h => Responsive.height(toDouble());
  double get sp => Responsive.fontSize(toDouble());
}

class ResponsiveBuilder extends StatelessWidget {
  final Widget mobile;
  final Widget? tablete;
  final Widget? desktop;
  const ResponsiveBuilder({
    super.key,
    required this.mobile,
    this.tablete,
    this.desktop,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 1024) {
          return desktop ?? tablete ?? mobile;
        } else if (constraints.maxWidth >= 600) {
          return tablete ?? mobile;
        } else {
          return mobile;
        }
      },
    );
  }
}
