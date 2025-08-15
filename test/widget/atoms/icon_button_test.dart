import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:all_days/presentation/atoms/icon_button.dart';

void main() {
  group('CustomIconButton', () {
    testWidgets('should display icon with correct size', (
      WidgetTester tester,
    ) async {
      // Arrange
      const icon = Icons.arrow_back;

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(body: CustomIconButton(icon: icon, onPressed: () {})),
        ),
      );

      // Assert
      final iconFinder = find.byIcon(icon);
      expect(iconFinder, findsOneWidget);

      final iconWidget = tester.widget<Icon>(iconFinder);
      expect(iconWidget.size, equals(24.0));
    });

    testWidgets('should call onPressed when tapped', (
      WidgetTester tester,
    ) async {
      // Arrange
      bool wasPressed = false;
      const icon = Icons.share;

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomIconButton(
              icon: icon,
              onPressed: () => wasPressed = true,
            ),
          ),
        ),
      );

      await tester.tap(find.byIcon(icon));

      // Assert
      expect(wasPressed, isTrue);
    });

    testWidgets('should not call onPressed when disabled', (
      WidgetTester tester,
    ) async {
      // Arrange
      bool wasPressed = false;
      const icon = Icons.arrow_back;

      // Act
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: CustomIconButton(
              icon: icon,
              onPressed: null, // Disabled
            ),
          ),
        ),
      );

      await tester.tap(find.byIcon(icon));

      // Assert
      expect(wasPressed, isFalse);
    });

    testWidgets('should apply custom color when provided', (
      WidgetTester tester,
    ) async {
      // Arrange
      const icon = Icons.share;
      const color = Colors.blue;

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomIconButton(icon: icon, color: color, onPressed: () {}),
          ),
        ),
      );

      // Assert
      final iconWidget = tester.widget<Icon>(find.byIcon(icon));
      expect(iconWidget.color, equals(color));
    });

    testWidgets(
      'should apply default styling when no custom properties provided',
      (WidgetTester tester) async {
        // Arrange
        const icon = Icons.arrow_back;

        // Act
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: CustomIconButton(icon: icon, onPressed: () {}),
            ),
          ),
        );

        // Assert
        final iconWidget = tester.widget<Icon>(find.byIcon(icon));
        expect(iconWidget.size, equals(24.0)); // Default size
        expect(iconWidget.color, isNull); // Default color
      },
    );

    testWidgets('should have proper accessibility label', (
      WidgetTester tester,
    ) async {
      // Arrange
      const icon = Icons.share;
      const accessibilityLabel = 'Share artwork';

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomIconButton(
              icon: icon,
              accessibilityLabel: accessibilityLabel,
              onPressed: () {},
            ),
          ),
        ),
      );

      // Assert
      expect(find.bySemanticsLabel(accessibilityLabel), findsOneWidget);
    });
  });
}
