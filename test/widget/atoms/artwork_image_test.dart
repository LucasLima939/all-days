import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:all_days/presentation/atoms/artwork_image.dart';

void main() {
  group('ArtworkImage', () {
    testWidgets('should display image with correct URL', (
      WidgetTester tester,
    ) async {
      // Arrange
      const imageUrl = 'https://example.com/artwork.jpg';

      // Act
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: ArtworkImage(imageUrl: imageUrl)),
        ),
      );

      // Assert
      final imageFinder = find.byType(Image);
      expect(imageFinder, findsOneWidget);

      final imageWidget = tester.widget<Image>(imageFinder);
      expect(imageWidget.image, isA<NetworkImage>());
    });

    testWidgets('should display placeholder when image fails to load', (
      WidgetTester tester,
    ) async {
      // Arrange
      const imageUrl = 'https://invalid-url-that-will-fail.com/artwork.jpg';

      // Act
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ArtworkImage(
              imageUrl: imageUrl,
              placeholder: Icon(Icons.image),
            ),
          ),
        ),
      );

      // Wait for the image to fail loading
      await tester.pumpAndSettle();

      // Assert
      expect(find.byIcon(Icons.image), findsOneWidget);
    });

    testWidgets('should display loading indicator while image loads', (
      WidgetTester tester,
    ) async {
      // Arrange
      const imageUrl = 'https://example.com/artwork.jpg';

      // Act
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ArtworkImage(imageUrl: imageUrl, showLoadingIndicator: true),
          ),
        ),
      );

      // Assert
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('should apply custom fit when provided', (
      WidgetTester tester,
    ) async {
      // Arrange
      const imageUrl = 'https://example.com/artwork.jpg';
      const fit = BoxFit.contain;

      // Act
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: ArtworkImage(imageUrl: imageUrl, fit: fit)),
        ),
      );

      // Assert
      final imageWidget = tester.widget<Image>(find.byType(Image));
      expect(imageWidget.fit, equals(fit));
    });

    testWidgets('should have proper accessibility label', (
      WidgetTester tester,
    ) async {
      // Arrange
      const imageUrl = 'https://example.com/artwork.jpg';
      const accessibilityLabel = 'Sunrise Over the Seine by Claude Monet';

      // Act
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ArtworkImage(
              imageUrl: imageUrl,
              accessibilityLabel: accessibilityLabel,
            ),
          ),
        ),
      );

      // Assert
      expect(find.bySemanticsLabel(accessibilityLabel), findsOneWidget);
    });

    testWidgets('should apply custom border radius when provided', (
      WidgetTester tester,
    ) async {
      // Arrange
      const imageUrl = 'https://example.com/artwork.jpg';
      const borderRadius = 12.0;

      // Act
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ArtworkImage(imageUrl: imageUrl, borderRadius: borderRadius),
          ),
        ),
      );

      // Assert
      final decoratedBoxFinder = find.byType(DecoratedBox);
      expect(decoratedBoxFinder, findsOneWidget);

      final decoratedBoxWidget = tester.widget<DecoratedBox>(
        decoratedBoxFinder,
      );
      final decoration = decoratedBoxWidget.decoration as BoxDecoration;
      expect(
        decoration.borderRadius,
        equals(BorderRadius.circular(borderRadius)),
      );
    });

    testWidgets('should handle tap events when onTap is provided', (
      WidgetTester tester,
    ) async {
      // Arrange
      const imageUrl = 'https://example.com/artwork.jpg';
      bool wasTapped = false;

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ArtworkImage(
              imageUrl: imageUrl,
              onTap: () => wasTapped = true,
            ),
          ),
        ),
      );

      await tester.tap(find.byType(ArtworkImage));

      // Assert
      expect(wasTapped, isTrue);
    });

    testWidgets('should not handle tap events when onTap is null', (
      WidgetTester tester,
    ) async {
      // Arrange
      const imageUrl = 'https://example.com/artwork.jpg';

      // Act
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: ArtworkImage(imageUrl: imageUrl)),
        ),
      );

      // Assert - should not throw error when tapped
      await tester.tap(find.byType(ArtworkImage));
      expect(tester.takeException(), isNull);
    });
  });
}
