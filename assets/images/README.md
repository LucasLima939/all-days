# Images Directory

This directory contains images used throughout the All Days app.

## Directory Structure

```
assets/images/
├── app/              # App-specific images (logos, icons, UI elements)
├── placeholders/     # Placeholder images for loading states
├── backgrounds/      # Background images and patterns
└── artwork/          # Sample artwork images (for development/testing)
```

## Image Guidelines

### App Images
- **Logos**: Partner logos and app branding
- **Icons**: Custom app icons and UI elements
- **UI Elements**: Buttons, backgrounds, and decorative elements

### Artwork Images
- **Format**: High-quality JPEG or PNG files
- **Resolution**: Minimum 1920x1080 for artwork display
- **Optimization**: Compress images for web/mobile performance
- **Metadata**: Include artwork information in filename or metadata

### Naming Convention
- Use lowercase with underscores: `artwork_van_gogh_starry_night.jpg`
- Include artist name and artwork title
- Add resolution suffix if needed: `logo_partner_2x.png`

## Sample Artwork

For development and testing, you can include sample artwork images. Ensure you have proper rights or use royalty-free images from sources like:

- [Unsplash](https://unsplash.com/s/photos/art)
- [Pexels](https://www.pexels.com/search/art/)
- [Pixabay](https://pixabay.com/images/search/art/)

## Image Optimization

Before adding images to the app:

1. **Resize**: Optimize for target display sizes
2. **Compress**: Reduce file size while maintaining quality
3. **Format**: Use appropriate format (JPEG for photos, PNG for graphics)
4. **Metadata**: Remove unnecessary metadata to reduce file size

## Usage in App

Images are referenced in the app using asset paths:

```dart
Image.asset('assets/images/app/logo.png')
Image.asset('assets/images/artwork/van_gogh_starry_night.jpg')
``` 