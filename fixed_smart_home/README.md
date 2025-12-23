# Smart Home Flutter App

A beautiful Flutter smart home application with Firebase integration.

## Requirements

- Flutter 3.35.6 or higher
- Dart 3.9.2 or higher
- Firebase project configured

## Setup Instructions

### Step 1: Extract and Navigate
```bash
cd flutter_smart_home_app
```

### Step 2: Clean and Get Dependencies
```bash
flutter clean
flutter pub get
```

### Step 3: Run on Web
```bash
flutter run -d chrome
```

### Step 4: Run on Android
```bash
flutter run -d android
```

## Firebase Configuration

Your Firebase credentials are already configured:
- **Project ID:** smart-home-app-a0690
- **Web App ID:** 1:440485190252:web:b81984733777092bb21649
- **Android App ID:** 1:440485190252:android:6d28d0a0d6c53c2bb21649

## Features

- 🏠 Multi-room smart home control
- 💡 Device management (lights, AC, TV, fans, etc.)
- 🔐 Firebase Authentication (Sign up, Sign in, Password reset)
- 🌓 Dark/Light theme support
- 📊 Statistics and energy monitoring
- 🔄 Real-time device sync with Firebase Firestore

## Troubleshooting

### If you get Firebase errors:
1. Delete the `pubspec.lock` file
2. Run `flutter pub cache clean`
3. Run `flutter pub get`
4. Try running again

### If Android build fails:
1. Check that `google-services.json` is in `android/app/`
2. Run `cd android && ./gradlew clean && cd ..`
3. Try building again

## Project Structure

```
lib/
├── main.dart
└── src/
    ├── models/          # Data models
    ├── screens/         # App screens
    ├── services/        # Firebase services
    ├── theme/           # App theming
    ├── utils/           # Providers and utilities
    └── widgets/         # Reusable widgets
```

## Support

If you encounter any issues, make sure your Flutter and Dart versions match the requirements above.
