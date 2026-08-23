import 'package:flutter/animation.dart';

abstract class AppMotion {
  static const Duration shortDuration = Duration(milliseconds: 150);
  static const Duration mediumDuration = Duration(milliseconds: 250);

  static const Curve springCurve = Curves.easeOutCubic;
  static const Curve bounceCurve = Curves.easeOutBack;
}
