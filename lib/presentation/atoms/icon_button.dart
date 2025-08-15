import 'package:flutter/material.dart';

/// A custom icon button atom that provides consistent styling and behavior
/// for icon-based interactions throughout the app.
class CustomIconButton extends StatelessWidget {
  /// The icon to display
  final IconData icon;

  /// Callback function when the button is pressed
  final VoidCallback? onPressed;

  /// The size of the icon (default: 24.0)
  final double size;

  /// The color of the icon (default: null - uses theme color)
  final Color? color;

  /// Accessibility label for screen readers
  final String? accessibilityLabel;

  const CustomIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.size = 24.0,
    this.color,
    this.accessibilityLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(8.0),
        child: Container(
          width: 48.0,
          height: 48.0,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(8.0)),
          child: Center(
            child: Semantics(
              label: accessibilityLabel,
              button: true,
              child: Icon(icon, size: size, color: color),
            ),
          ),
        ),
      ),
    );
  }
}
