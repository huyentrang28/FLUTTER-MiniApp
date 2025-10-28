# Note App

A Flutter application for managing notes with real-time updates using Provider state management.

## Features

- ✅ **Create, Edit, and Delete Notes** - Full CRUD operations for notes
- ✅ **Real-time Updates** - Live updates using Provider and ChangeNotifier
- ✅ **Search Functionality** - Search through notes by title or content
- ✅ **Responsive UI** - Modern Material Design 3 interface
- ✅ **Dark/Light Theme** - Automatic theme switching based on system preference
- ✅ **Unsaved Changes Detection** - Warns users about unsaved changes
- ✅ **Character Counter** - Shows character count for note content
- ✅ **Date Formatting** - Smart date display (Today, Yesterday, etc.)

## Technical Requirements Met

- ✅ **Provider State Management** - Uses Provider package for app-wide state
- ✅ **ChangeNotifier** - NotesProvider extends ChangeNotifier for reactive updates
- ✅ **TextField** - Used for note title and content input
- ✅ **FloatingActionButton** - For creating new notes and saving changes
- ✅ **Real-time Updates** - All changes are reflected immediately across the app

## Project Structure

```
lib/
├── main.dart                 # App entry point with Provider setup
├── models/
│   └── note.dart            # Note data model
├── providers/
│   └── notes_provider.dart  # State management with ChangeNotifier
└── screens/
    ├── home_screen.dart     # Main screen with notes list
    └── note_detail_screen.dart # Add/Edit note screen
```

## Key Components

### Note Model
- Unique ID generation
- Title and content fields
- Created and updated timestamps
- JSON serialization support

### NotesProvider (ChangeNotifier)
- Add, update, delete notes
- Search functionality
- Sort by creation/update date
- Real-time notifications to UI

### Home Screen
- Notes list with search
- FloatingActionButton for new notes
- Context menu for edit/delete
- Empty state handling

### Note Detail Screen
- TextField for title and content
- Unsaved changes detection
- Character counter
- Save functionality

## Getting Started

1. **Prerequisites**
   - Flutter SDK (3.9.2 or higher)
   - Dart SDK

2. **Installation**
   ```bash
   cd note_app
   flutter pub get
   ```

3. **Run the App**
   ```bash
   flutter run
   ```

## Dependencies

- `provider: ^6.1.2` - State management
- `flutter` - UI framework
- `cupertino_icons` - Icon set

## State Management Flow

1. **Provider Setup** - NotesProvider is provided at app level
2. **Consumer Widgets** - UI components listen to provider changes
3. **ChangeNotifier** - Provider notifies listeners on state changes
4. **Real-time Updates** - UI automatically rebuilds when state changes

## Features in Detail

### Search Functionality
- Real-time search as you type
- Searches both title and content
- Case-insensitive matching

### Note Management
- Create new notes with title and content
- Edit existing notes
- Delete notes with confirmation
- Clear all notes option

### UI/UX Features
- Material Design 3 theming
- Responsive layout
- Loading states
- Error handling
- Confirmation dialogs

## Testing

Run the test suite:
```bash
flutter test
```

Run static analysis:
```bash
flutter analyze
```

## Future Enhancements

- [ ] Note categories/tags
- [ ] Rich text formatting
- [ ] Note sharing
- [ ] Cloud synchronization
- [ ] Note archiving
- [ ] Export functionality
- [ ] Note templates
- [ ] Voice notes
- [ ] Image attachments

## License

This project is created for educational purposes demonstrating Flutter state management with Provider.