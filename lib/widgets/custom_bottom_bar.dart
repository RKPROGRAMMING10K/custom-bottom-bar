import 'package:flutter/material.dart';
import '../models/navigation_item.dart';
import '../controllers/bottom_bar_controller.dart';
import '../theme/bottom_bar_theme.dart';
import '../widgets/bottom_bar_tab.dart';
import '../widgets/selection_indicator.dart';
import '../utils/validation.dart';

/// A customizable, animated, pill-shaped bottom navigation bar.
class CustomBottomBar extends StatefulWidget {
  /// List of navigation items (2–6 required).
  final List<NavigationItem> items;

  /// Controller for managing the selected index.
  final BottomBarController? controller;

  /// Callback when a tab is tapped.
  final ValueChanged<int>? onTap;

  /// Bar background color.
  final Color? backgroundColor;

  /// Active icon color.
  final Color? activeIconColor;

  /// Inactive icon color.
  final Color? inactiveIconColor;

  /// Active text color.
  final Color? activeTextColor;

  /// Inactive text color.
  final Color? inactiveTextColor;

  /// Bar border radius.
  final double? borderRadius;

  /// Bar height.
  final double? height;

  /// Animation curve.
  final Curve? animationCurve;

  /// Animation duration.
  final Duration? animationDuration;

  /// Show labels below icons.
  final bool showLabels;

  /// Icon-only mode (hides labels).
  final bool iconOnly;

  /// Initial selected index.
  final int initialIndex;

  /// Custom theme override.
  final BottomBarThemeData? theme;

  const CustomBottomBar({
    super.key,
    required this.items,
    this.controller,
    this.onTap,
    this.backgroundColor,
    this.activeIconColor,
    this.inactiveIconColor,
    this.activeTextColor,
    this.inactiveTextColor,
    this.borderRadius,
    this.height,
    this.animationCurve,
    this.animationDuration,
    this.showLabels = true,
    this.iconOnly = false,
    this.initialIndex = 0,
    this.theme,
  }) : assert(
         items.length >= 2 && items.length <= 6,
         'Items count must be 2–6.',
       );

  @override
  State<CustomBottomBar> createState() => _CustomBottomBarState();
}

class _CustomBottomBarState extends State<CustomBottomBar> {
  late final BottomBarController _controller;
  BottomBarThemeData? _theme;

  @override
  void initState() {
    super.initState();
    _controller =
        widget.controller ??
        BottomBarController(initialIndex: widget.initialIndex);
    validateNavigationItems(widget.items);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _theme = widget.theme ?? BottomBarThemeData.fallback(context);
  }

  @override
  Widget build(BuildContext context) {
    final barTheme = _theme!.copyWith(
      backgroundColor: widget.backgroundColor,
      activeIconColor: widget.activeIconColor,
      inactiveIconColor: widget.inactiveIconColor,
      activeTextColor: widget.activeTextColor,
      inactiveTextColor: widget.inactiveTextColor,
      borderRadius: widget.borderRadius,
      height: widget.height,
      animationCurve: widget.animationCurve,
      animationDuration: widget.animationDuration,
    );
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Container(
          height: barTheme.height,
          margin: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: barTheme.backgroundColor,
            borderRadius: BorderRadius.circular(barTheme.borderRadius),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Stack(
            alignment: Alignment.centerLeft,
            children: [
              SelectionIndicator(
                itemCount: widget.items.length,
                selectedIndex: _controller.currentIndex,
                barTheme: barTheme,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(widget.items.length, (i) {
                  final item = widget.items[i];
                  final selected = i == _controller.currentIndex;
                  return Expanded(
                    child: BottomBarTab(
                      item: item,
                      selected: selected,
                      showLabel: widget.showLabels && !widget.iconOnly,
                      barTheme: barTheme,
                      onTap: () {
                        _controller.setIndex(i);
                        widget.onTap?.call(i);
                      },
                    ),
                  );
                }),
              ),
            ],
          ),
        );
      },
    );
  }
}
