import 'package:flutter/cupertino.dart';

class ScreenSize {
  static late double hight;
  static late double width;

  static void init(BuildContext context) {
    hight = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;
  }

}