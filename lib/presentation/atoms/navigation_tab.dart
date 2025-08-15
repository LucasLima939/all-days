import 'package:flutter/material.dart';

/// A custom navigation tab atom that provides consistent styling and behavior
/// for navigation tabs throughout the app.
class NavigationTab extends StatelessWidget {
  /// The icon to display
  final IconData icon;

  /// The label text to display
  final String label;

  /// Whether this tab is currently selected
  final bool isSelected;

  /// Callback function when the tab is tapped
  final VoidCallback? onTap;

  /// Custom color for selected state (default: #141414)
  final Color? selectedColor;

  /// Custom color for unselected state (default: #757575)
  final Color? unselectedColor;

  /// Size of the icon (default: 24.0)
  final double iconSize;

  /// Size of the text (default: 12.0)
  final double textSize;

  /// Accessibility label for screen readers
  final String? accessibilityLabel;

  const NavigationTab({
    super.key,
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.selectedColor,
    this.unselectedColor,
    this.iconSize = 24.0,
    this.textSize = 12.0,
    this.accessibilityLabel,
  });

  @override
  Widget build(BuildContext context) {
    final currentColor = _getCurrentColor();

    return InkWell(
      onTap: onTap,
      child: Semantics(
        label: accessibilityLabel ?? 'Navigate to $label',
        button: true,
        selected: isSelected,
        child: SizedBox(
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                SizedBox(
                  height: 32.0,
                  child: Center(
                    child: Icon(icon, size: iconSize, color: currentColor),
                  ),
                ),
                const SizedBox(height: 4.0),
              Text(
                label,
                style: TextStyle(
                  fontSize: textSize,
                  fontWeight: FontWeight.w500,
                  color: currentColor,
                  height: 1.0,
                  letterSpacing: 0.015,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getCurrentColor() {
    if (isSelected) {
      return selectedColor ?? const Color(0xFF141414);
    } else {
      return unselectedColor ?? const Color(0xFF757575);
    }
  }
}
