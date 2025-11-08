import 'package:flutter/material.dart';

class AppDiamensions {
  static EdgeInsetsGeometry screenpadding =
      const EdgeInsets.fromLTRB(15, 15, 15, 0);

  static double height(BuildContext context, double i) {
    double height = MediaQuery.of(context).size.height / i;
    return height;
  }

  static double width(BuildContext context, double i) {
    double width = MediaQuery.of(context).size.width / i;
    return width;
  }
}
