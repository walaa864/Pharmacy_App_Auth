import 'package:flutter/material.dart';

class CustomSizes {
  static double customH(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  static double customW(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }
}
