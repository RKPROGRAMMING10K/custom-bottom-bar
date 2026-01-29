import 'package:flutter/material.dart';

/// Theme data for the custom bottom bar.
class BottomBarThemeData {
  final Color backgroundColor;
  final Color activeIconColor;
  final Color inactiveIconColor;
  final Color activeTextColor;
  final Color inactiveTextColor;
  final Color activeTabBackgroundColor;
  final double borderRadius;
  final double height;
  final Curve animationCurve;
  final Duration animationDuration;

  const BottomBarThemeData({
    required this.backgroundColor,
    required this.activeIconColor,
    required this.inactiveIconColor,
    required this.activeTextColor,
    required this.inactiveTextColor,
    required this.activeTabBackgroundColor,
    required this.borderRadius,
    required this.height,
    required this.animationCurve,
    required this.animationDuration,
  });

  /// Returns a theme with default values, using the current context for colors.
  factory BottomBarThemeData.fallback(BuildContext context) {
    final theme = Theme.of(context);
    return BottomBarThemeData(
      backgroundColor: theme.colorScheme.surface,
      activeIconColor: Colors.white,
      inactiveIconColor: Colors.white70,
      activeTextColor: Colors.white,
      inactiveTextColor: Colors.white70,
      activeTabBackgroundColor: theme.primaryColor,
      borderRadius: 32.0,
      height: 60.0,
      animationCurve: Curves.easeOutCubic,
      animationDuration: const Duration(milliseconds: 350),
    );
  }

  /// Returns a copy with the given fields replaced.
  BottomBarThemeData copyWith({
    Color? backgroundColor,
    Color? activeIconColor,
    Color? inactiveIconColor,
    Color? activeTextColor,
    Color? inactiveTextColor,
    Color? activeTabBackgroundColor,
    double? borderRadius,
    double? height,
    Curve? animationCurve,
    Duration? animationDuration,
  }) {
    return BottomBarThemeData(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      activeIconColor: activeIconColor ?? this.activeIconColor,
      inactiveIconColor: inactiveIconColor ?? this.inactiveIconColor,
      activeTextColor: activeTextColor ?? this.activeTextColor,
      inactiveTextColor: inactiveTextColor ?? this.inactiveTextColor,
      activeTabBackgroundColor:
          activeTabBackgroundColor ?? this.activeTabBackgroundColor,
      borderRadius: borderRadius ?? this.borderRadius,
      height: height ?? this.height,
      animationCurve: animationCurve ?? this.animationCurve,
      animationDuration: animationDuration ?? this.animationDuration,
    );
  }
}
