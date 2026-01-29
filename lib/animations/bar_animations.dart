import 'package:flutter/animation.dart';

/// Animation utilities for the custom bottom bar.
class BarAnimations {
  /// Returns a default curve for bar animations.
  static Curve get defaultCurve => Curves.easeOutCubic;

  /// Returns a default duration for bar animations.
  static Duration get defaultDuration => const Duration(milliseconds: 350);
}
