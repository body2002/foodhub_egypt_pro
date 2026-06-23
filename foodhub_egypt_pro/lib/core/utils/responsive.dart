import 'package:flutter/material.dart';

class Responsive {

  static double width(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  static double height(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  static bool isTablet(BuildContext context) {
    return width(context) > 600;
  }

  static double scaleText(BuildContext context, double size) {
    return size * (width(context) / 375);
  }

  static double scaleWidth(BuildContext context, double size) {
    return size * (width(context) / 375);
  }

  static double scaleHeight(BuildContext context, double size) {
    return size * (height(context) / 812);
  }
}