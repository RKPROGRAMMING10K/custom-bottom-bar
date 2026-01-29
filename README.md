
# custom_bottom_bar

> A beautiful, customizable, animated pill-shaped bottom navigation bar for Flutter. Supports icons, labels, smooth selection indicator, and full theming. Inspired by modern mobile dashboards.

## ✨ Features
- Rounded pill-shaped container
- Smooth animated selection indicator
- Icon + label support
- Active/inactive states
- Configurable colors, radius, height, animation
- Icon-only mode & label visibility
- 2–6 tabs
- Android, iOS, Web support

## 🚀 Installation

Add to your `pubspec.yaml`:

```yaml
dependencies:
	custom_bottom_bar: ^1.0.0
```

Import in your Dart code:

```dart
import 'package:custom_bottom_bar/custom_bottom_bar.dart';
```

## 🧑‍💻 Usage

```dart
Scaffold(
	bottomNavigationBar: CustomBottomBar(
		items: const [
			NavigationItem(icon: Icons.home, label: 'Home'),
			NavigationItem(icon: Icons.search, label: 'Search'),
			NavigationItem(icon: Icons.favorite, label: 'Favorites'),
			NavigationItem(icon: Icons.person, label: 'Profile'),
		],
		onTap: (index) {
			// Handle tab change
		},
		backgroundColor: Colors.white,
		activeIconColor: Colors.blue,
		inactiveIconColor: Colors.grey,
		activeTextColor: Colors.blue,
		inactiveTextColor: Colors.grey,
		borderRadius: 28,
		height: 64,
		animationCurve: Curves.easeOutExpo,
		animationDuration: Duration(milliseconds: 400),
		showLabels: true,
		iconOnly: false,
	),
)
```

## 🎨 Customization

| Property              | Type                | Default                | Description                       |
|-----------------------|---------------------|------------------------|-----------------------------------|
| items                 | List<NavigationItem>| —                      | Navigation tabs (2–6)             |
| onTap                 | ValueChanged<int>   | —                      | Tap callback                      |
| backgroundColor       | Color               | Theme                  | Bar background                    |
| activeIconColor       | Color               | Colors.white           | Selected icon color               |
| inactiveIconColor     | Color               | Colors.white70         | Unselected icon color             |
| activeTextColor       | Color               | Colors.white           | Selected label color              |
| inactiveTextColor     | Color               | Colors.white70         | Unselected label color            |
| borderRadius          | double              | 32.0                   | Bar border radius                 |
| height                | double              | 60.0                   | Bar height                        |
| animationCurve        | Curve               | Curves.easeOutCubic    | Animation curve                   |
| animationDuration     | Duration            | 350ms                  | Animation duration                |
| showLabels            | bool                | true                   | Show labels below icons           |
| iconOnly              | bool                | false                  | Hide labels (icon-only mode)      |
| initialIndex          | int                 | 0                      | Initial selected tab              |
| controller            | BottomBarController | —                      | Custom controller (optional)      |
| theme                 | BottomBarThemeData  | —                      | Theme override (optional)         |

## 📱 Screenshots

<!-- Placeholder for screenshots -->
<p align="center">
	<img src="https://via.placeholder.com/400x80?text=Custom+Bottom+Bar+Demo" width="400" />
</p>

## 🧩 Example

See [`/example`](example/lib/main.dart) for a full demo app.

## 📚 API Reference

All public classes and methods are documented with DartDoc comments.

## 🛡️ Quality
- Null-safe, Flutter stable
- Defensive coding & assertions
- Follows Flutter lints
- Widget tests included

## 📬 Issues & Contributions

Contributions and issues are welcome! Please open an issue or pull request on GitHub.
