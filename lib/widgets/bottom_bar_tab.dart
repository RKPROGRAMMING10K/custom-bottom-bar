import 'package:flutter/material.dart';
import '../models/navigation_item.dart';
import '../theme/bottom_bar_theme.dart';

/// Widget for a single tab in the custom bottom bar.
class BottomBarTab extends StatelessWidget {
  final NavigationItem item;
  final bool selected;
  final bool showLabel;
  final BottomBarThemeData barTheme;
  final VoidCallback onTap;

  const BottomBarTab({
    super.key,
    required this.item,
    required this.selected,
    required this.showLabel,
    required this.barTheme,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final iconColor = selected
        ? barTheme.activeIconColor
        : barTheme.inactiveIconColor;
    final textColor = selected
        ? barTheme.activeTextColor
        : barTheme.inactiveTextColor;
    return InkWell(
      borderRadius: BorderRadius.circular(barTheme.borderRadius),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 4.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              alignment: Alignment.topRight,
              children: [
                Icon(item.icon, color: iconColor, size: 28),
                if (item.badge != null)
                  Positioned(right: 0, top: 0, child: item.badge!),
              ],
            ),
            if (showLabel && item.label != null)
              Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Text(
                  item.label!,
                  style: TextStyle(
                    color: textColor,
                    fontSize: 12,
                    fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
