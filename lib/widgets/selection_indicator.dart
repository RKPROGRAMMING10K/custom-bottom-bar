import 'package:flutter/material.dart';
import '../theme/bottom_bar_theme.dart';

/// Animated pill-shaped selection indicator for the bottom bar.
class SelectionIndicator extends StatelessWidget {
  final int itemCount;
  final int selectedIndex;
  final BottomBarThemeData barTheme;

  const SelectionIndicator({
    super.key,
    required this.itemCount,
    required this.selectedIndex,
    required this.barTheme,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width - 32; // 16 margin each side
    final tabWidth = width / itemCount;
    return AnimatedPositioned(
      duration: barTheme.animationDuration,
      curve: barTheme.animationCurve,
      left: tabWidth * selectedIndex,
      top: 0,
      bottom: 0,
      child: Container(
        width: tabWidth,
        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
        decoration: BoxDecoration(
          color: barTheme.activeTabBackgroundColor,
          borderRadius: BorderRadius.circular(barTheme.borderRadius),
        ),
      ),
    );
  }
}
