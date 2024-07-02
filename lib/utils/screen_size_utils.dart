import 'package:flutter/material.dart';

class ScreenUtil {
  static final ScreenUtil _instance = ScreenUtil._internal();
  late BuildContext _context;

  ScreenUtil._internal();

  factory ScreenUtil() {
    return _instance;
  }

  void init(BuildContext context) {
    _context = context;
  }

  double get screenHeight => MediaQuery.of(_context).size.height;
  double get screenWidth => MediaQuery.of(_context).size.width;
  double get appBarHeight => screenHeight * 0.08;
  double get appBarfontSize => screenHeight * 0.04;
}
