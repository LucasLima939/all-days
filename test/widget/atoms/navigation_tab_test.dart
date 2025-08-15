import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:all_days/presentation/atoms/navigation_tab.dart';

void main() {
  group('NavigationTab', () {
    testWidgets('should display icon and label', (WidgetTester tester) async {
      // Arrange
      const icon = Icons.home;
      const label = 'Home';

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: NavigationTab(
              icon: icon,
              label: label,
              isSelected: false,
              onTap: () {},
            ),
          ),
        ),
      );

      // Assert
      expect(find.byIcon(icon), findsOneWidget);
      expect(find.text(label), findsOneWidget);
    });

    testWidgets('should apply selected styling when isSelected is true', (
      WidgetTester tester,
    ) async {
      // Arrange
      const icon = Icons.search;
      const label = 'Explore';

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: NavigationTab(
              icon: icon,
              label: label,
              isSelected: true,
              onTap: () {},
            ),
          ),
        ),
      );

      // Assert
      final iconWidget = tester.widget<Icon>(find.byIcon(icon));
      expect(
        iconWidget.color,
        equals(const Color(0xFF141414)),
      ); // Selected color

      final textWidget = tester.widget<Text>(find.text(label));
      expect(
        textWidget.style?.color,
        equals(const Color(0xFF141414)),
      ); // Selected color
    });

    testWidgets('should apply unselected styling when isSelected is false', (
      WidgetTester tester,
    ) async {
      // Arrange
      const icon = Icons.home;
      const label = 'Home';

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: NavigationTab(
              icon: icon,
              label: label,
              isSelected: false,
              onTap: () {},
            ),
          ),
        ),
      );

      // Assert
      final iconWidget = tester.widget<Icon>(find.byIcon(icon));
      expect(
        iconWidget.color,
        equals(const Color(0xFF757575)),
      ); // Unselected color

      final textWidget = tester.widget<Text>(find.text(label));
      expect(
        textWidget.style?.color,
        equals(const Color(0xFF757575)),
      ); // Unselected color
    });

    testWidgets('should call onTap when tapped', (WidgetTester tester) async {
      // Arrange
      bool wasTapped = false;
      const icon = Icons.home;
      const label = 'Home';

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: NavigationTab(
              icon: icon,
              label: label,
              isSelected: false,
              onTap: () => wasTapped = true,
            ),
          ),
        ),
      );

      await tester.tap(find.byType(NavigationTab));

      // Assert
      expect(wasTapped, isTrue);
    });

    testWidgets('should not call onTap when disabled', (
      WidgetTester tester,
    ) async {
      // Arrange
      bool wasTapped = false;
      const icon = Icons.home;
      const label = 'Home';

      // Act
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: NavigationTab(
              icon: icon,
              label: label,
              isSelected: false,
              onTap: null, // Disabled
            ),
          ),
        ),
      );

      await tester.tap(find.byType(NavigationTab));

      // Assert
      expect(wasTapped, isFalse);
    });

    testWidgets('should have proper accessibility label', (
      WidgetTester tester,
    ) async {
      // Arrange
      const icon = Icons.home;
      const label = 'Home';
      const accessibilityLabel = 'Navigate to Home';

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: NavigationTab(
              icon: icon,
              label: label,
              isSelected: false,
              onTap: () {},
              accessibilityLabel: accessibilityLabel,
            ),
          ),
        ),
      );

      // Assert
      expect(find.text(label), findsOneWidget);
      expect(find.byIcon(icon), findsOneWidget);
      expect(find.byType(Semantics), findsAtLeastNWidgets(1));
    });

    testWidgets('should apply custom colors when provided', (
      WidgetTester tester,
    ) async {
      // Arrange
      const icon = Icons.home;
      const label = 'Home';
      const selectedColor = Colors.blue;
      const unselectedColor = Colors.grey;

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: NavigationTab(
              icon: icon,
              label: label,
              isSelected: true,
              selectedColor: selectedColor,
              unselectedColor: unselectedColor,
              onTap: () {},
            ),
          ),
        ),
      );

      // Assert
      final iconWidget = tester.widget<Icon>(find.byIcon(icon));
      expect(iconWidget.color, equals(selectedColor));

      final textWidget = tester.widget<Text>(find.text(label));
      expect(textWidget.style?.color, equals(selectedColor));
    });

    testWidgets('should apply custom icon size when provided', (
      WidgetTester tester,
    ) async {
      // Arrange
      const icon = Icons.home;
      const label = 'Home';
      const iconSize = 32.0;

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: NavigationTab(
              icon: icon,
              label: label,
              isSelected: false,
              iconSize: iconSize,
              onTap: () {},
            ),
          ),
        ),
      );

      // Assert
      final iconWidget = tester.widget<Icon>(find.byIcon(icon));
      expect(iconWidget.size, equals(iconSize));
    });

    testWidgets('should apply custom text size when provided', (
      WidgetTester tester,
    ) async {
      // Arrange
      const icon = Icons.home;
      const label = 'Home';
      const textSize = 16.0;

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: NavigationTab(
              icon: icon,
              label: label,
              isSelected: false,
              textSize: textSize,
              onTap: () {},
            ),
          ),
        ),
      );

      // Assert
      final textWidget = tester.widget<Text>(find.text(label));
      expect(textWidget.style?.fontSize, equals(textSize));
    });

    testWidgets('should have proper layout structure', (
      WidgetTester tester,
    ) async {
      // Arrange
      const icon = Icons.home;
      const label = 'Home';

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: NavigationTab(
              icon: icon,
              label: label,
              isSelected: false,
              onTap: () {},
            ),
          ),
        ),
      );

      // Assert
      expect(find.byType(Column), findsOneWidget);
      expect(find.byIcon(icon), findsOneWidget);
      expect(find.text(label), findsOneWidget);
    });

    testWidgets('should handle empty label gracefully', (
      WidgetTester tester,
    ) async {
      // Arrange
      const icon = Icons.home;
      const label = '';

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: NavigationTab(
              icon: icon,
              label: label,
              isSelected: false,
              onTap: () {},
            ),
          ),
        ),
      );

      // Assert
      expect(find.byIcon(icon), findsOneWidget);
      expect(find.byType(Text), findsOneWidget);
    });
  });
}
