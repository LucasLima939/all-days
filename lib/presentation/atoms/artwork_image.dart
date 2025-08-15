import 'package:flutter/material.dart';

/// A custom artwork image atom that provides consistent styling and behavior
/// for displaying artwork images throughout the app.
class ArtworkImage extends StatelessWidget {
  /// The URL of the artwork image
  final String imageUrl;

  /// The aspect ratio of the image container (default: 16/9)
  final double aspectRatio;

  /// How the image should be fitted within its bounds (default: BoxFit.cover)
  final BoxFit fit;

  /// Border radius for the image container (default: 0.0)
  final double borderRadius;

  /// Placeholder widget to show when image fails to load
  final Widget? placeholder;

  /// Whether to show a loading indicator while image loads
  final bool showLoadingIndicator;

  /// Callback function when the image is tapped
  final VoidCallback? onTap;

  /// Accessibility label for screen readers
  final String? accessibilityLabel;

  const ArtworkImage({
    super.key,
    required this.imageUrl,
    this.aspectRatio = 16.0 / 9.0,
    this.fit = BoxFit.cover,
    this.borderRadius = 0.0,
    this.placeholder,
    this.showLoadingIndicator = false,
    this.onTap,
    this.accessibilityLabel,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(borderRadius),
          child: AspectRatio(
            aspectRatio: aspectRatio,
            child: Semantics(
              label: accessibilityLabel,
              image: true,
              child: _buildImageWidget(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImageWidget() {
    if (showLoadingIndicator) {
      return Stack(
        children: [
          _buildImage(),
          const Center(child: CircularProgressIndicator()),
        ],
      );
    }

    return _buildImage();
  }

  Widget _buildImage() {
    return Image.network(
      imageUrl,
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        return placeholder ?? const Icon(Icons.image, size: 48);
      },
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return placeholder ?? const Icon(Icons.image, size: 48);
      },

    );
  }
}
