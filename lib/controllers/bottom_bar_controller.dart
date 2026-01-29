import 'package:flutter/foundation.dart';

/// Controller for managing the state of the custom bottom bar.
class BottomBarController extends ChangeNotifier {
  int _currentIndex;

  /// The current selected index.
  int get currentIndex => _currentIndex;

  /// Creates a [BottomBarController] with an optional initial index.
  BottomBarController({int initialIndex = 0}) : _currentIndex = initialIndex;

  /// Sets the current index and notifies listeners if changed.
  void setIndex(int newIndex) {
    if (newIndex != _currentIndex) {
      _currentIndex = newIndex;
      notifyListeners();
    }
  }
}
