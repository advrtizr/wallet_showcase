import 'package:flutter/material.dart';

abstract class PageScroller {
  static Duration _duration = Duration(milliseconds: 300);
  static var _curve = Curves.easeIn;

  static void setPage(int index, PageController controller) {
    controller.animateToPage(index, duration: _duration, curve: _curve);
  }
}
