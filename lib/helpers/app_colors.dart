import 'package:flutter/material.dart';

abstract class AppColors {
  static const Color primary = Color(0xFF449EDE);
  static const Color txtBlack = Color(0xFF323536);
  static const Color lightGrey = Color(0xFFE1E7EF);
  static const Color grayScale = Color(0xFF757575);
}

MaterialColor appThemeColor = MaterialColor(0xFF855BFC, appThemeMap);
Map<int, Color> appThemeMap = {
  50: Color.fromRGBO(68, 158, 222, .1),
  100: Color.fromRGBO(68, 158, 222, .2),
  200: Color.fromRGBO(68, 158, 222, .3),
  300: Color.fromRGBO(68, 158, 222, .4),
  400: Color.fromRGBO(68, 158, 222, .5),
  500: Color.fromRGBO(68, 158, 222, .6),
  600: Color.fromRGBO(68, 158, 222, .7),
  700: Color.fromRGBO(68, 158, 222, .8),
  800: Color.fromRGBO(68, 158, 222, .9),
  900: Color.fromRGBO(68, 158, 222, 1),
};
