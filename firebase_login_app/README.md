# Firebase Login App

A Flutter application that demonstrates Firebase Authentication with email and password login/registration.

## Features

- **Firebase Authentication**: Email and password authentication
- **User Registration**: Create new accounts with email validation
- **User Login**: Sign in with existing credentials
- **User Information**: Display user details and account status
- **Real-time Auth State**: StreamBuilder for automatic navigation based on authentication state
- **Modern UI**: Clean, responsive design with Material 3

## Technical Requirements

- `firebase_core`: Firebase core functionality
- `firebase_auth`: Firebase Authentication
- `StreamBuilder`: For real-time authentication state management

## Setup Instructions

### 1. Firebase Configuration

Before running the app, you need to configure Firebase:

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Create a new project or select an existing one
3. Enable Authentication and set up Email/Password sign-in method
4. Add your Flutter app to the project
5. Download the configuration files:
   - For Android: `google-services.json` → `android/app/`
   - For iOS: `GoogleService-Info.plist` → `ios/Runner/`
   - For Web: Add configuration to `web/index.html`

### 2. Update Firebase Configuration

Replace the placeholder values in `lib/firebase_options.dart` with your actual Firebase configuration:

```dart
static const FirebaseOptions web = FirebaseOptions(
  apiKey: 'your-actual-web-api-key',
  appId: 'your-actual-web-app-id',
  messagingSenderId: 'your-actual-sender-id',
  projectId: 'your-actual-project-id',
  authDomain: 'your-actual-project-id.firebaseapp.com',
  storageBucket: 'your-actual-project-id.appspot.com',
);
```

### 3. Install Dependencies

```bash
flutter pub get
```

### 4. Run the App

```bash
flutter run
```

## Project Structure

```
lib/
├── main.dart                 # App entry point with StreamBuilder
├── firebase_options.dart     # Firebase configuration
├── services/
│   └── auth_service.dart     # Authentication service
└── screens/
    ├── login_screen.dart     # Login UI
    ├── register_screen.dart  # Registration UI
    └── user_info_screen.dart # User information display
```

## Key Components

### AuthService
- Handles Firebase Authentication operations
- Provides methods for sign in, register, and sign out
- Includes error handling for Firebase Auth exceptions

### StreamBuilder Implementation
The app uses StreamBuilder to automatically handle navigation based on authentication state:

```dart
StreamBuilder<User?>(
  stream: FirebaseAuth.instance.authStateChanges(),
  builder: (context, snapshot) {
    if (snapshot.hasData && snapshot.data != null) {
      return const UserInfoScreen();
    }
    return const LoginScreen();
  },
)
```

### Authentication Flow
1. App starts and checks authentication state
2. If user is signed in → User Info Screen
3. If user is not signed in → Login Screen
4. User can navigate between Login and Register screens
5. After successful authentication → User Info Screen
6. Sign out returns to Login Screen

## Features Implemented

✅ Firebase Core integration  
✅ Firebase Authentication  
✅ Email/Password authentication  
✅ User registration  
✅ User information display  
✅ StreamBuilder for auth state management  
✅ Error handling and validation  
✅ Modern Material 3 UI  
✅ Responsive design  

## Testing

1. Register a new account with email and password
2. Sign in with the created account
3. View user information and account details
4. Sign out and verify return to login screen
5. Test form validation and error handling

## Next Steps

To make this app production-ready, consider adding:
- Email verification
- Password reset functionality
- Social authentication (Google, Facebook)
- User profile management
- Offline support
- Unit and widget tests