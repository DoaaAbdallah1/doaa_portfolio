import 'package:flutter/material.dart';

extension Responsive on BuildContext {
  double get width => MediaQuery.sizeOf(this).width;
  bool get isMobile => width < 600;
  bool get isDesktop => width > 1024;
  double get gutter => isDesktop
      ? 80
      : isMobile
          ? 20
          : 40;
  double sp(double s) =>
      s *
      (isDesktop
          ? 1
          : isMobile
              ? .62
              : .8);
}
