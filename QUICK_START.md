# Quick Start Guide - All Days

## 🚀 Get Started in 5 Minutes

### 1. **Verify Environment**
```bash
# Check Flutter installation
flutter --version

# Verify all tools are ready
flutter doctor
```

### 2. **Install Dependencies**
```bash
# Get all packages
flutter pub get

# Verify no issues
flutter analyze
```

### 3. **Run the App**
```bash
# For iOS Simulator
flutter run -d ios

# For Android Emulator
flutter run -d android

# For Web Browser
flutter run -d chrome
```

## 🎯 First Development Tasks

### 1. **Set up Project Structure**
```bash
# Create core directories
mkdir -p lib/{core,data,domain}
mkdir -p lib/core/{constants,errors,network,utils}
mkdir -p lib/data/{datasources,models,repositories}
mkdir -p lib/domain/{entities,repositories,usecases}
mkdir -p test/{unit,widget,integration}
```

### 2. **Create First Entity (TDD Approach)**
```bash
# Create test file first
touch test/unit/domain/entities/artwork_test.dart
```

**Write the test:**
```dart
// test/unit/domain/entities/artwork_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:all_days/domain/entities/artwork.dart';

void main() {
  group('Artwork', () {
    test('should create artwork with required properties', () {
      // Arrange
      const id = '1';
      const title = 'Starry Night';
      const artist = 'Vincent van Gogh';
      const imageUrl = 'https://example.com/starry-night.jpg';
      
      // Act
      const artwork = Artwork(
        id: id,
        title: title,
        artist: artist,
        imageUrl: imageUrl,
      );
      
      // Assert
      expect(artwork.id, equals(id));
      expect(artwork.title, equals(title));
      expect(artwork.artist, equals(artist));
      expect(artwork.imageUrl, equals(imageUrl));
    });
  });
}
```

### 3. **Implement the Entity**
```bash
# Create the entity file
touch lib/domain/entities/artwork.dart
```

**Implement the entity:**
```dart
// lib/domain/entities/artwork.dart
class Artwork {
  final String id;
  final String title;
  final String artist;
  final String imageUrl;
  final String? description;
  final int? year;
  final String? medium;
  final String? location;

  const Artwork({
    required this.id,
    required this.title,
    required this.artist,
    required this.imageUrl,
    this.description,
    this.year,
    this.medium,
    this.location,
  });
}
```

### 4. **Run Tests**
```bash
# Run the specific test
flutter test test/unit/domain/entities/artwork_test.dart

# Run all tests
flutter test
```

## 🎨 Create First UI Component

### 1. **Create Artwork Card (Atomic Design - Molecule)**
```bash
# Create test file
touch test/widget/molecules/artwork_card_test.dart

# Create component file
touch lib/presentation/molecules/artwork_card.dart
```

### 2. **Write Widget Test**
```dart
// test/widget/molecules/artwork_card_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:all_days/presentation/molecules/artwork_card.dart';
import 'package:all_days/domain/entities/artwork.dart';

void main() {
  group('ArtworkCard', () {
    testWidgets('should display artwork information', (tester) async {
      // Arrange
      const artwork = Artwork(
        id: '1',
        title: 'Starry Night',
        artist: 'Vincent van Gogh',
        imageUrl: 'https://example.com/starry-night.jpg',
      );

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ArtworkCard(
              artwork: artwork,
              onTap: () {},
            ),
          ),
        ),
      );

      // Assert
      expect(find.text('Starry Night'), findsOneWidget);
      expect(find.text('Vincent van Gogh'), findsOneWidget);
    });
  });
}
```

### 3. **Implement the Widget**
```dart
// lib/presentation/molecules/artwork_card.dart
import 'package:flutter/material.dart';
import 'package:all_days/domain/entities/artwork.dart';

class ArtworkCard extends StatelessWidget {
  final Artwork artwork;
  final VoidCallback onTap;

  const ArtworkCard({
    super.key,
    required this.artwork,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Image.network(
                artwork.imageUrl,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    artwork.title,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    artwork.artist,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

## 🔧 Development Commands

### Testing
```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage

# Run specific test file
flutter test test/unit/domain/entities/artwork_test.dart

# Run tests in watch mode
flutter test --watch
```

### Code Quality
```bash
# Analyze code
flutter analyze

# Format code
dart format lib/

# Fix issues automatically
dart fix --apply
```

### Building
```bash
# Build for debug
flutter build apk --debug

# Build for release
flutter build apk --release

# Build for web
flutter build web
```

## 📚 Next Steps

1. **Follow TDD Cycle**: Always write tests first
2. **Use Atomic Design**: Start with atoms, build up to organisms
3. **Reference Examples**: Check `/examples/` folder for patterns
4. **Follow Guidelines**: Refer to `.cursorrules` for standards

## 🆘 Need Help?

- Check the **README.md** for comprehensive documentation
- Review **PROJECT_SETUP.md** for detailed project overview
- Browse **examples/** folder for implementation patterns
- Refer to **.cursorrules** for development guidelines

---

**Happy Coding! 🎨** 