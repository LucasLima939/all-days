import 'package:flutter/material.dart';

/// Typography variants for consistent text styling throughout the app
enum TypographyVariant { title, subtitle, body, caption }

/// A custom typography text atom that provides consistent text styling
/// and behavior throughout the app.
class TypographyText extends StatelessWidget {
  /// The text content to display
  final String text;

  /// The typography variant to apply
  final TypographyVariant variant;

  /// Custom color for the text (overrides variant color)
  final Color? color;

  /// Text alignment
  final TextAlign? textAlign;

  /// Maximum number of lines (null for unlimited)
  final int? maxLines;

  /// Accessibility label for screen readers
  final String? accessibilityLabel;

  const TypographyText({
    super.key,
    required this.text,
    required this.variant,
    this.color,
    this.textAlign,
    this.maxLines,
    this.accessibilityLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: accessibilityLabel,
      child: Text(
        text,
        style: _getTextStyle(context),
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: maxLines != null ? TextOverflow.ellipsis : null,
      ),
    );
  }

  TextStyle _getTextStyle(BuildContext context) {
    final baseStyle = _getVariantStyle();

    if (color != null) {
      return baseStyle.copyWith(color: color);
    }

    return baseStyle;
  }

  TextStyle _getVariantStyle() {
    switch (variant) {
      case TypographyVariant.title:
        return const TextStyle(
          fontSize: 22.0,
          fontWeight: FontWeight.bold,
          height: 1.2,
          letterSpacing: -0.015,
        );
      case TypographyVariant.subtitle:
        return const TextStyle(
          fontSize: 18.0,
          fontWeight: FontWeight.bold,
          height: 1.2,
          letterSpacing: -0.015,
        );
      case TypographyVariant.body:
        return const TextStyle(
          fontSize: 16.0,
          fontWeight: FontWeight.normal,
          height: 1.4,
        );
      case TypographyVariant.caption:
        return const TextStyle(
          fontSize: 14.0,
          fontWeight: FontWeight.normal,
          height: 1.2,
          letterSpacing: 0.015,
        );
    }
  }
}
