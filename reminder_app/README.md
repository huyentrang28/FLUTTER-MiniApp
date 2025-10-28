# Reminder App

A Flutter application for scheduling and managing local notifications/reminders.

## Features

- ✅ Schedule reminders with custom titles and descriptions
- ✅ Date and time picker for precise scheduling
- ✅ Local notifications that work even when the app is closed
- ✅ View all scheduled reminders
- ✅ Delete individual reminders or clear all
- ✅ Beautiful Material Design UI
- ✅ Cross-platform support (Android & iOS

## Screenshots

The app includes:
- **Main Screen**: List of all scheduled reminders
- **Add Reminder Screen**: Form to create new reminders with date/time picker
- **Empty State**: Friendly message when no reminders exist

## Technical Requirements

- **flutter_local_notifications**: For scheduling local notifications
- **intl**: For date/time formatting
- **shared_preferences**: For storing reminder data locally
- **DateTimePicker**: Built-in Flutter date/time pickers

## Getting Started

1. Make sure you have Flutter installed
2. Clone or download this project
3. Run `flutter pub get` to install dependencies
4. Run `flutter run` to start the app

## Permissions

The app automatically requests notification permissions on first launch.

### Android
- `POST_NOTIFICATIONS` - Required for Android 13+
- `RECEIVE_BOOT_COMPLETED` - For notifications after device restart
- `VIBRATE` - For notification vibration
- `WAKE_LOCK` - For background notification delivery

### iOS
- Alert notifications
- Badge notifications  
- Sound notifications

## Usage

1. **Add a Reminder**: Tap the + button to create a new reminder
2. **Set Title**: Enter a title for your reminder (required)
3. **Add Description**: Optionally add a description
4. **Choose Date**: Select the date for your reminder
5. **Choose Time**: Select the time for your reminder
6. **Schedule**: Tap "Schedule Reminder" to save

## Features

- **Smart Validation**: Prevents scheduling reminders in the past
- **Visual Indicators**: Overdue reminders are highlighted in red
- **Easy Management**: Swipe or use menu to delete reminders
- **Bulk Actions**: Clear all reminders at once
- **Persistent Storage**: Reminders survive app restarts

## Architecture

- **NotificationService**: Handles all notification scheduling and management
- **Reminder Model**: Data structure for reminder objects
- **Screens**: Clean separation of UI components
- **SharedPreferences**: Local storage for reminder persistence

## Dependencies

```yaml
dependencies:
  flutter_local_notifications: ^17.2.3
  intl: ^0.19.0
  shared_preferences: ^2.3.2
```

## Future Enhancements

- Recurring reminders
- Reminder categories
- Custom notification sounds
- Widget for quick reminder creation
- Export/import reminders