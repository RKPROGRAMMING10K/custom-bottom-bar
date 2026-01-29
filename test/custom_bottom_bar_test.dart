import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:custom_bottom_bar/custom_bottom_bar.dart';

void main() {
  testWidgets('CustomBottomBar renders tabs and responds to tap', (
    tester,
  ) async {
    int tappedIndex = -1;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          bottomNavigationBar: CustomBottomBar(
            items: const [
              NavigationItem(icon: Icons.home, label: 'Home'),
              NavigationItem(icon: Icons.search, label: 'Search'),
            ],
            onTap: (i) => tappedIndex = i,
          ),
        ),
      ),
    );
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Search'), findsOneWidget);
    await tester.tap(find.text('Search'));
    await tester.pumpAndSettle();
    expect(tappedIndex, 1);
  });
}
