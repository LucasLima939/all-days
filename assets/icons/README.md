# Icons Directory

This directory contains custom icons used throughout the All Days app.

## Icon Guidelines

### Icon Types
- **App Icons**: Custom app-specific icons
- **Navigation Icons**: Tab bar and navigation icons
- **Feature Icons**: Icons for specific app features
- **Social Icons**: Social media and sharing icons

### Format Requirements
- **Format**: SVG (preferred) or PNG
- **Size**: Multiple sizes for different use cases
- **Style**: Consistent design language
- **Color**: Vector icons should be single color for theming

### Naming Convention
- Use lowercase with underscores: `icon_heart.svg`
- Include size suffix: `icon_share_24.png`
- Group by feature: `nav_home.svg`, `nav_search.svg`

## Icon Sizes

### Standard Sizes
- **16px**: Small UI elements
- **24px**: Standard icons (most common)
- **32px**: Medium icons
- **48px**: Large icons
- **64px**: Extra large icons

### Platform-Specific
- **iOS**: 1x, 2x, 3x sizes
- **Android**: mdpi, hdpi, xhdpi, xxhdpi, xxxhdpi
- **Web**: SVG for scalability

## Icon Sources

### Custom Icons
- Design custom icons using Figma, Sketch, or Adobe Illustrator
- Export as SVG for best quality and scalability
- Ensure consistent stroke width and style

### Icon Libraries
Consider using established icon libraries:
- **Material Icons**: Built into Flutter
- **Cupertino Icons**: iOS-style icons
- **Font Awesome**: Extensive icon library
- **Feather Icons**: Simple, clean icons

## Usage in App

Icons are used throughout the app:

```dart
// Custom icon
Image.asset('assets/icons/icon_heart.svg')

// Material icon
Icon(Icons.favorite)

// Cupertino icon
Icon(CupertinoIcons.heart)
```

## Icon Optimization

1. **SVG**: Use SVG format when possible for scalability
2. **PNG**: Optimize PNG files for size
3. **Consistency**: Maintain consistent style across all icons
4. **Accessibility**: Ensure icons have proper semantic meaning 