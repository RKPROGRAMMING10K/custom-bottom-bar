import 'package:flutter/widgets.dart';

/// Model representing a navigation item for the custom bottom bar.
class NavigationItem {
  /// The icon to display for this tab (required).
  final IconData icon;

  /// The label text for this tab (optional).
  final String? label;

  /// Optional badge widget (e.g., for notifications).
  final Widget? badge;

  /// Creates a [NavigationItem].
  ///
  /// [icon] is required. [label] and [badge] are optional.
  const NavigationItem({required this.icon, this.label, this.badge});
}
