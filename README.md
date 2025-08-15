# All Days - White-Label Artwork Discovery App

A Flutter-based white-label application for daily artwork discovery and presentation, inspired by DailyArt. This app showcases a new artwork daily with rich context, artist information, and discovery features for exploring related artworks.

## 🎨 Project Overview

**All Days** is a white-label solution that allows partners to create their own branded artwork discovery applications. Each day, users are presented with a carefully curated artwork, complete with detailed context, artist biography, historical significance, and related works for exploration.

### Key Features

- **Daily Artwork Presentation**: Curated artwork showcase with high-quality images
- **Rich Context & Information**: Detailed descriptions, artist biographies, and historical context
- **Artwork Discovery**: Explore related artworks, similar styles, and artist collections
- **White-Label Ready**: Customizable branding and theming for different partners
- **Cross-Platform**: Native performance on iOS, Android, and Web
- **Offline Support**: Download artworks for offline viewing
- **Social Sharing**: Share favorite artworks with friends and social media
- **Favorites & Collections**: Save and organize favorite artworks
- **Search & Filter**: Advanced search capabilities with multiple filters

## 🛠 Technology Stack

- **Framework**: Flutter 3.29.2 (Stable)
- **Language**: Dart 3.7.2
- **Architecture**: Clean Architecture with TDD methodology
- **Design System**: Atomic Design principles
- **State Management**: Provider/Riverpod
- **Testing**: Unit, Widget, and Integration tests
- **Build Tools**: Flutter DevTools 2.42.3

## 📱 Supported Platforms

- ✅ iOS (iOS 12.0+)
- ✅ Android (API level 21+)
- ✅ Web (Chrome, Firefox, Safari, Edge)
- 🔄 macOS (Coming Soon)
- 🔄 Windows (Coming Soon)

## 🏗 Project Structure

```
lib/
├── core/                    # Core utilities and constants
│   ├── constants/          # App constants and configurations
│   ├── errors/             # Error handling and custom exceptions
│   ├── network/            # Network utilities and API clients
│   └── utils/              # Helper functions and utilities
├── data/                   # Data layer
│   ├── datasources/        # Remote and local data sources
│   ├── models/             # Data models and DTOs
│   └── repositories/       # Repository implementations
├── domain/                 # Business logic layer
│   ├── entities/           # Business entities
│   ├── repositories/       # Repository interfaces
│   └── usecases/           # Business use cases
├── presentation/           # UI layer
│   ├── atoms/              # Basic UI components (buttons, inputs)
│   ├── molecules/          # Component combinations (forms, cards)
│   ├── organisms/          # Complex UI components (lists, headers)
│   ├── screens/            # Complete screen implementations
│   └── widgets/            # Shared widgets
└── test/                   # Test files
    ├── unit/               # Unit tests
    ├── widget/             # Widget tests
    └── integration/        # Integration tests
```

## 🚀 Getting Started

### Prerequisites

- Flutter 3.29.2 or higher
- Dart 3.7.2 or higher
- Android Studio / VS Code
- iOS Simulator (for iOS development)
- Android Emulator (for Android development)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd all_days
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   # For iOS
   flutter run -d ios
   
   # For Android
   flutter run -d android
   
   # For Web
   flutter run -d chrome
   ```

### Development Setup

1. **Configure environment**
   ```bash
   # Copy environment template
   cp .env.example .env
   
   # Update with your API keys and configurations
   ```

2. **Run tests**
   ```bash
   # Run all tests
   flutter test
   
   # Run with coverage
   flutter test --coverage
   
   # Run specific test file
   flutter test test/unit/artwork_repository_test.dart
   ```

3. **Code analysis**
   ```bash
   # Run static analysis
   flutter analyze
   
   # Format code
   dart format lib/
   ```

## 🧪 Testing Strategy

This project follows **Test-Driven Development (TDD)** methodology:

### Test Types
- **Unit Tests**: Business logic and data layer
- **Widget Tests**: UI components and interactions
- **Integration Tests**: End-to-end user flows

### Coverage Requirements
- Minimum 80% code coverage
- All business logic must be tested
- All UI components must have widget tests
- Critical user flows must have integration tests

### Running Tests
```bash
# Run all tests
flutter test

# Run tests with coverage report
flutter test --coverage

# Run specific test category
flutter test test/unit/
flutter test test/widget/
flutter test test/integration/
```

## 🎨 Design System

The app follows **Atomic Design** principles:

### Atoms
- Buttons, inputs, icons, text styles
- Basic building blocks of the UI

### Molecules
- Search bars, form fields, artwork cards
- Simple combinations of atoms

### Organisms
- Artwork lists, navigation headers, forms
- Complex UI components

### Templates
- Screen layouts and wireframes
- Page structure definitions

### Screens
- Complete pages with real content
- Final user-facing interfaces

## 📦 Key Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  
  # State Management
  provider: ^6.1.1
  
  # Network & API
  http: ^1.1.0
  dio: ^5.3.2
  
  # Local Storage
  shared_preferences: ^2.2.2
  sqflite: ^2.3.0
  
  # UI & Animation
  cached_network_image: ^3.3.0
  shimmer: ^3.0.0
  
  # Utilities
  intl: ^0.18.1
  url_launcher: ^6.2.1

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^5.0.0
  mockito: ^5.4.2
  build_runner: ^2.4.7
```

## 🔧 Configuration

### Environment Variables
```bash
# API Configuration
API_BASE_URL=https://api.example.com
API_KEY=your_api_key_here

# Image Storage
IMAGE_BASE_URL=https://images.example.com

# Analytics
ANALYTICS_KEY=your_analytics_key

# Feature Flags
ENABLE_OFFLINE_MODE=true
ENABLE_SOCIAL_SHARING=true
```

### White-Label Configuration
```dart
// lib/core/constants/app_config.dart
class AppConfig {
  static const String appName = 'All Days';
  static const String appVersion = '1.0.0';
  static const String primaryColor = '#1E3A8A';
  static const String secondaryColor = '#3B82F6';
  
  // Partner-specific configurations
  static const String partnerName = 'Your Partner Name';
  static const String partnerLogo = 'assets/images/partner_logo.png';
  static const String partnerTheme = 'default';
}
```

## 📱 Features

### Core Features
- **Daily Artwork**: New curated artwork every day
- **Artwork Details**: Comprehensive information about each piece
- **Artist Profiles**: Detailed artist biographies and works
- **Discovery**: Explore related artworks and styles
- **Favorites**: Save and organize favorite artworks
- **Search**: Find artworks by artist, style, period, or keyword
- **Offline Mode**: Download artworks for offline viewing

### White-Label Features
- **Custom Branding**: Partner-specific logos and colors
- **Custom Theming**: Flexible design system
- **Partner Analytics**: Track usage and engagement
- **Content Management**: Partner-specific content curation
- **Multi-Tenant**: Support for multiple partner instances

## 🚀 Deployment

### Android
```bash
# Build APK
flutter build apk --release

# Build App Bundle
flutter build appbundle --release
```

### iOS
```bash
# Build for iOS
flutter build ios --release

# Archive and upload to App Store Connect
# Use Xcode for final deployment
```

### Web
```bash
# Build for web
flutter build web --release

# Deploy to hosting service
# (Firebase Hosting, Netlify, Vercel, etc.)
```

## 🤝 Contributing

1. **Fork the repository**
2. **Create a feature branch**
   ```bash
   git checkout -b feature/amazing-feature
   ```
3. **Follow TDD methodology**
   - Write failing tests first
   - Implement minimal code to pass
   - Refactor while keeping tests green
4. **Commit your changes**
   ```bash
   git commit -m 'Add amazing feature'
   ```
5. **Push to the branch**
   ```bash
   git push origin feature/amazing-feature
   ```
6. **Open a Pull Request**

### Code Standards
- Follow Dart style guide
- Use meaningful variable and function names
- Keep functions under 20 lines
- Write comprehensive tests
- Document public APIs
- Follow Atomic Design principles

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Inspired by [DailyArt](https://dailyart.com/)
- Built with [Flutter](https://flutter.dev/)
- Following [Atomic Design](https://bradfrost.com/blog/post/atomic-web-design/) principles
- Using [TDD](https://en.wikipedia.org/wiki/Test-driven_development) methodology

## 📞 Support

For support and questions:
- Create an issue in the repository
- Contact the development team
- Check the documentation in the `/docs` folder

---

**All Days** - Discover the world's greatest artworks, one day at a time. 🎨
