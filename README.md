# SecureSight - Smart Threat Detection Mobile App

SecureSight is a Flutter-based mobile application designed to serve as a decision-making interface for a smart-specs based threat detection system. The app receives JSON threat alerts, visualizes them with high contrast, stores history locally using SQLite, and provides comprehensive user action controls.

## Features

### Dashboard (Home Screen)
- System status indicator showing ACTIVE/INACTIVE state
- Device status cards displaying:
  - Camera connection status
  - AI Engine operational state
  - Offline mode status
- Threat summary showing:
  - Number of threats detected today
  - Time of last detected threat
- Primary action button to Start/Stop scanning

### Real-Time Alert System
- Automatic alert reception and JSON parsing
- Alert categorization:
  - Fake QR Code
  - Suspicious Object
  - Unknown Device
- Auto-popup notifications for new threats
- Confidence score display
- Risk level classification with color coding

### Threat Alert Display
- Large, bold threat type identification
- Confidence percentage badge
- Risk level indicators:
  - 🔴 High Risk (>80% confidence)
  - 🟠 Medium Risk (50-80% confidence)
  - 🟢 Low Risk (<50% confidence)
- Timestamp for each alert
- Captured thumbnail support

### Alert Management
- Confidence-based ranking
- Chronological threat history
- Alert detail view with full information
- User action controls:
  - View alert details
  - Copy alert data to clipboard
  - Report alert as critical
  - Dismiss alert

### Local Storage
- SQLite database for offline-first operation
- Persistent alert history
- User action tracking
- Query capabilities by date and confidence

## Technical Stack

- **Framework**: Flutter 3.x with Material 3 design
- **State Management**: Provider
- **Local Database**: SQLite via sqflite package
- **Date Formatting**: intl package
- **Architecture**: Clean, modular structure with separation of concerns

## Project Structure

```
lib/
├── main.dart                      # App entry point
├── models/                        # Data models
│   ├── alert_model.dart          # Alert data structure
│   ├── threat_type.dart          # Threat type enum
│   └── risk_level.dart           # Risk level enum
├── providers/                     # State management
│   ├── alert_provider.dart       # Alert state & operations
│   └── scan_provider.dart        # Scan state management
├── screens/                       # UI screens
│   ├── dashboard_screen.dart     # Main dashboard
│   ├── alert_detail_screen.dart  # Alert details view
│   └── threat_history_screen.dart # Alert history list
├── widgets/                       # Reusable components
│   ├── status_card.dart          # Status display card
│   ├── alert_card.dart           # Alert list item
│   ├── risk_badge.dart           # Risk level badge
│   └── alert_action_sheet.dart   # Action bottom sheet
├── services/                      # Business logic
│   ├── database_helper.dart      # SQLite operations
│   └── mock_alert_generator.dart # Test alert generation
└── theme/                         # App styling
    └── app_theme.dart            # Material 3 theme
```

## Getting Started

### Prerequisites
- Flutter SDK (>=3.0.0)
- Android Studio / VS Code with Flutter extensions
- Android device or emulator for testing

### Installation

1. Install dependencies:
```bash
flutter pub get
```

2. Run the app:
```bash
flutter run
```

### Testing the App

1. Launch the app - you'll see the Dashboard
2. Press "Start Scan" to begin monitoring
3. The app will automatically generate mock alerts every 10-30 seconds
4. Or press "Generate Test Alert" to immediately create a test alert
5. Tap on any alert to view details
6. Use the action menu to report or dismiss alerts
7. View all alerts in the Threat History screen

## Key Features Explained

### Mock Alert Generator
The app includes a built-in mock alert generator for testing and demonstration:
- Generates random alerts with varying threat types
- Randomized confidence scores (30-100%)
- Automatic alert stream when scanning is active
- Manual test alert generation available

### Database Schema
Alerts are stored with the following structure:
- `id`: Unique identifier
- `threat_type`: Type of threat detected
- `confidence`: Confidence score (0-100)
- `timestamp`: Detection time
- `image_url`: Optional image reference
- `user_action`: Action taken by user
- `is_dismissed`: Dismissal status

### Risk Level Calculation
Risk levels are automatically calculated based on confidence:
- **High Risk**: Confidence > 80%
- **Medium Risk**: Confidence 50-80%
- **Low Risk**: Confidence < 50%

### Offline-First Design
- All data stored locally in SQLite
- No internet connection required
- Fast performance with local queries
- Data persistence across app restarts

## Design Philosophy

- **Minimal Text**: Focus on visual indicators
- **High Contrast**: Easy visibility in various conditions
- **Security-Focused**: Clear threat communication
- **Fast Alert Visibility**: Immediate threat recognition
- **Offline-First**: Works without network connectivity

## JSON Alert Format

The app accepts alerts in this JSON format:

```json
{
  "id": "unique_alert_id",
  "threat_type": "fakeQR",
  "confidence": 92.5,
  "timestamp": "2025-12-16T10:30:00Z",
  "image_url": "optional_image_path"
}
```

Supported threat_type values:
- `fakeQR` - Fake QR Code
- `suspiciousObject` - Suspicious Object
- `unknownDevice` - Unknown Device

## Future Enhancements

- Real-time integration with smart specs hardware
- Cloud synchronization option
- Advanced threat analytics
- Customizable alert thresholds
- Export functionality for reports
- Multi-language support

## License

This project is part of the SecureSight threat detection system.
