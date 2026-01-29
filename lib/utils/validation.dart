import '../models/navigation_item.dart';

/// Validates the navigation items list for the bottom bar.
void validateNavigationItems(List<NavigationItem> items) {
  assert(
    items.length >= 2 && items.length <= 6,
    'Navigation bar must have 2–6 items.',
  );
  for (final item in items) {
    assert(item.icon != null, 'Each navigation item must have an icon.');
  }
}
