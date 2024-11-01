import 'package:flutter/material.dart';

class ResponsiveHelper {
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 600;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 600 &&
      MediaQuery.of(context).size.width < 1200;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1200;

  static double getImageRadius(BuildContext context) {
    if (isMobile(context)) return MediaQuery.of(context).size.width * 0.35;
    if (isTablet(context)) return MediaQuery.of(context).size.width * 0.25;
    return MediaQuery.of(context).size.width * 0.15;
  }
}
