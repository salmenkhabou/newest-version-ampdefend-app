# Script de build pour l'app AMPDefend
#!/bin/bash

echo "🚀 Building AMPDefend Flutter App..."

# Check if Flutter is installed
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter is not installed. Please install Flutter SDK first."
    echo "   Visit: https://docs.flutter.dev/get-started/install"
    exit 1
fi

# Get dependencies
echo "📦 Getting dependencies..."
flutter pub get

# Run code generation if needed
echo "🔧 Running code generation..."
flutter packages pub run build_runner build --delete-conflicting-outputs

# Analyze code
echo "🔍 Analyzing code..."
flutter analyze

# Run tests
echo "🧪 Running tests..."
flutter test

# Build for different platforms
echo "🏗️  Building for platforms..."

# Android APK
echo "📱 Building Android APK..."
flutter build apk --release

# Android App Bundle
echo "📱 Building Android App Bundle..."
flutter build appbundle --release

# iOS (if on macOS)
if [[ "$OSTYPE" == "darwin"* ]]; then
    echo "🍎 Building iOS..."
    flutter build ios --release --no-codesign
else
    echo "⚠️  Skipping iOS build (requires macOS)"
fi

# Web
echo "🌐 Building Web..."
flutter build web --release

echo "✅ Build complete!"
echo "📂 Build outputs:"
echo "   - Android APK: build/app/outputs/flutter-apk/app-release.apk"
echo "   - Android Bundle: build/app/outputs/bundle/release/app-release.aab"
if [[ "$OSTYPE" == "darwin"* ]]; then
    echo "   - iOS: build/ios/Release-iphoneos/Runner.app"
fi
echo "   - Web: build/web/"