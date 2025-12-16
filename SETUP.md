# SecureSight Setup Guide

## Quick Start

### 1. Install Flutter
Make sure you have Flutter SDK installed. Check with:
```bash
flutter --version
```

If not installed, visit: https://docs.flutter.dev/get-started/install

### 2. Install Dependencies
Navigate to the project directory and run:
```bash
flutter pub get
```

### 3. Check Setup
Verify your Flutter environment:
```bash
flutter doctor
```

### 4. Run the App

For Android:
```bash
flutter run
```

For a specific device:
```bash
flutter devices  # List available devices
flutter run -d <device-id>
```

### 5. Build the App

For Android APK:
```bash
flutter build apk
```

For Android App Bundle:
```bash
flutter build appbundle
```

## Testing the Application

### Automatic Alerts
1. Open the app
2. Tap "Start Scan" button
3. Wait 10-30 seconds for automatic mock alerts to appear
4. Alerts will pop up automatically when detected

### Manual Testing
1. Tap "Generate Test Alert" button on the dashboard
2. A random alert will be created immediately
3. Tap the alert notification to view details

### Exploring Features
- **Dashboard**: View system status and threat summary
- **Alert Details**: Tap any alert to see full information
- **History**: Tap the history icon (top right) to view all alerts
- **Sorting**: In history, use the sort icon to toggle between confidence and time sorting
- **Actions**: Long press or use the menu to report/dismiss alerts
- **Delete**: Swipe left on any alert in history to delete it

## Project Structure Overview

```
SecureSight/
├── lib/
│   ├── main.dart              # Entry point
│   ├── models/                # Data structures
│   ├── providers/             # State management
│   ├── screens/               # UI screens
│   ├── widgets/               # Reusable components
│   ├── services/              # Business logic
│   └── theme/                 # Styling
├── assets/
│   └── images/                # Image resources
├── pubspec.yaml               # Dependencies
└── README.md                  # Documentation
```

## Dependencies Used

- **provider**: State management
- **sqflite**: Local SQLite database
- **path_provider**: File system paths
- **intl**: Date/time formatting
- **json_annotation**: JSON serialization

## Database

The app uses SQLite for local storage. The database is automatically created on first launch with the following schema:

**alerts** table:
- id (TEXT PRIMARY KEY)
- threat_type (TEXT)
- confidence (REAL)
- timestamp (INTEGER)
- image_url (TEXT)
- user_action (TEXT)
- is_dismissed (INTEGER)

## Customization

### Adding Real Alert Sources
Replace the mock generator in `lib/services/mock_alert_generator.dart` with your actual alert source:

```dart
// In alert_provider.dart
void startListeningForAlerts() {
  // Replace with your real alert stream
  _alertSubscription = yourRealAlertStream.listen((alert) {
    addAlert(alert);
  });
}
```

### Modifying Theme
Edit `lib/theme/app_theme.dart` to customize colors and styling:

```dart
static ThemeData get lightTheme {
  return ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xYOURCOLOR), // Change this
      brightness: Brightness.light,
    ),
    // ... other theme properties
  );
}
```

### Adding New Threat Types
Edit `lib/models/threat_type.dart`:

```dart
enum ThreatType {
  fakeQR('Fake QR Code', '🔲'),
  suspiciousObject('Suspicious Object', '📦'),
  unknownDevice('Unknown Device', '📱'),
  yourNewThreat('Your Threat Name', '🔥'), // Add here
}
```

## Troubleshooting

### Build Errors
```bash
flutter clean
flutter pub get
flutter run
```

### Database Issues
Uninstall and reinstall the app to reset the database:
```bash
flutter clean
flutter run
```

### Hot Reload Not Working
Restart the app completely:
- Press 'R' in terminal to hot reload
- Press 'r' for full restart

## Next Steps

1. **Integration**: Connect to real smart specs hardware
2. **Backend**: Add cloud sync capability
3. **Analytics**: Implement threat pattern analysis
4. **Notifications**: Add push notifications for critical alerts
5. **Export**: Add PDF/CSV export functionality

## Support

For issues or questions:
1. Check the README.md for detailed feature documentation
2. Review the code comments in each file
3. Examine the mock alert generator for integration examples

## Performance Tips

- The app is optimized for offline operation
- SQLite queries are indexed for fast retrieval
- Provider state management ensures efficient rebuilds
- Material 3 provides smooth animations

Happy coding! 🚀
