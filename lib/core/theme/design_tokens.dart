import 'package:flutter/material.dart';

/// Original FOCUSFREE design tokens. No third-party brand assets are used.
abstract final class FfColors {
  static const Color deepEmerald = Color(0xFF064E3B);
  static const Color emerald = Color(0xFF0F766E);
  static const Color forest = Color(0xFF0F2E22);
  static const Color forestSurface = Color(0xFF16382B);
  static const Color black = Color(0xFF000000);
  static const Color mint = Color(0xFF34D399);
  static const Color lightBackground = Color(0xFFF3FAF6);
  static const Color lightSurface = Color(0xFFFFFFFF);
}

abstract final class FfSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
}

abstract final class FfRadius {
  static const double sm = 12;
  static const double md = 20;
  static const double lg = 28;
}

abstract final class FfMotion {
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 250);
  static const Curve curve = Curves.easeOutCubic;
}
