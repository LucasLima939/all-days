import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:all_days/presentation/atoms/typography_text.dart';

void main() {
  group('TypographyText', () {
    testWidgets('should display text with correct content', (
      WidgetTester tester,
    ) async {
      // Arrange
      const text = 'Sunrise Over the Seine';

      // Act
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: TypographyText(text: text, variant: TypographyVariant.title),
          ),
        ),
      );

      // Assert
      expect(find.text(text), findsOneWidget);
    });

    testWidgets('should apply title variant styling', (
      WidgetTester tester,
    ) async {
      // Arrange
      const text = 'Artwork Title';

      // Act
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: TypographyText(text: text, variant: TypographyVariant.title),
          ),
        ),
      );

      // Assert
      final textWidget = tester.widget<Text>(find.text(text));
      final textStyle = textWidget.style;
      expect(textStyle?.fontSize, equals(22.0));
      expect(textStyle?.fontWeight, equals(FontWeight.bold));
    });

    testWidgets('should apply subtitle variant styling', (
      WidgetTester tester,
    ) async {
      // Arrange
      const text = 'Movement';

      // Act
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: TypographyText(
              text: text,
              variant: TypographyVariant.subtitle,
            ),
          ),
        ),
      );

      // Assert
      final textWidget = tester.widget<Text>(find.text(text));
      final textStyle = textWidget.style;
      expect(textStyle?.fontSize, equals(18.0));
      expect(textStyle?.fontWeight, equals(FontWeight.bold));
    });

    testWidgets('should apply body variant styling', (
      WidgetTester tester,
    ) async {
      // Arrange
      const text = 'This is a description of the artwork.';

      // Act
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: TypographyText(text: text, variant: TypographyVariant.body),
          ),
        ),
      );

      // Assert
      final textWidget = tester.widget<Text>(find.text(text));
      final textStyle = textWidget.style;
      expect(textStyle?.fontSize, equals(16.0));
      expect(textStyle?.fontWeight, equals(FontWeight.normal));
    });

    testWidgets('should apply caption variant styling', (
      WidgetTester tester,
    ) async {
      // Arrange
      const text = '1872';

      // Act
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: TypographyText(
              text: text,
              variant: TypographyVariant.caption,
            ),
          ),
        ),
      );

      // Assert
      final textWidget = tester.widget<Text>(find.text(text));
      final textStyle = textWidget.style;
      expect(textStyle?.fontSize, equals(14.0));
      expect(textStyle?.fontWeight, equals(FontWeight.normal));
    });

    testWidgets('should apply custom color when provided', (
      WidgetTester tester,
    ) async {
      // Arrange
      const text = 'Custom colored text';
      const color = Colors.blue;

      // Act
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: TypographyText(
              text: text,
              variant: TypographyVariant.body,
              color: color,
            ),
          ),
        ),
      );

      // Assert
      final textWidget = tester.widget<Text>(find.text(text));
      expect(textWidget.style?.color, equals(color));
    });

    testWidgets('should apply custom text alignment when provided', (
      WidgetTester tester,
    ) async {
      // Arrange
      const text = 'Centered text';
      const textAlign = TextAlign.center;

      // Act
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: TypographyText(
              text: text,
              variant: TypographyVariant.body,
              textAlign: textAlign,
            ),
          ),
        ),
      );

      // Assert
      final textWidget = tester.widget<Text>(find.text(text));
      expect(textWidget.textAlign, equals(textAlign));
    });

    testWidgets('should apply custom max lines when provided', (
      WidgetTester tester,
    ) async {
      // Arrange
      const text = 'This is a very long text that should be limited to 2 lines';
      const maxLines = 2;

      // Act
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: TypographyText(
              text: text,
              variant: TypographyVariant.body,
              maxLines: maxLines,
            ),
          ),
        ),
      );

      // Assert
      final textWidget = tester.widget<Text>(find.text(text));
      expect(textWidget.maxLines, equals(maxLines));
    });

    testWidgets('should apply overflow ellipsis when max lines is exceeded', (
      WidgetTester tester,
    ) async {
      // Arrange
      const text =
          'This is a very long text that should be truncated with ellipsis';
      const maxLines = 1;

      // Act
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: TypographyText(
              text: text,
              variant: TypographyVariant.body,
              maxLines: maxLines,
            ),
          ),
        ),
      );

      // Assert
      final textWidget = tester.widget<Text>(find.text(text));
      expect(textWidget.overflow, equals(TextOverflow.ellipsis));
    });

    testWidgets('should have proper accessibility semantics', (
      WidgetTester tester,
    ) async {
      // Arrange
      const text = 'Accessible text';
      const accessibilityLabel = 'Artwork title';

      // Act
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: TypographyText(
              text: text,
              variant: TypographyVariant.title,
              accessibilityLabel: accessibilityLabel,
            ),
          ),
        ),
      );

      // Assert
      expect(find.text(text), findsOneWidget);
      expect(find.byType(Semantics), findsAtLeastNWidgets(1));
    });

    testWidgets('should handle empty text gracefully', (
      WidgetTester tester,
    ) async {
      // Arrange
      const text = '';

      // Act
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: TypographyText(text: text, variant: TypographyVariant.body),
          ),
        ),
      );

      // Assert
      expect(find.byType(Text), findsOneWidget);
      final textWidget = tester.widget<Text>(find.byType(Text));
      expect(textWidget.data, equals(''));
    });
  });
}
