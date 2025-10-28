# Weather App

A Flutter weather application that fetches and displays live weather data based on the user's geolocation.

## Features

- **Real-time Weather Data**: Fetches current weather conditions
- **Geolocation Support**: Automatically detects user's location
- **Beautiful UI**: Modern gradient design with weather icons
- **Weather Details**: Temperature, humidity, wind speed, and more
- **Cross-platform**: Works on Android, iOS, and Web

## Technical Requirements Met

- ✅ **geolocator**: For getting user's current location
- ✅ **http**: For making API requests to weather service
- ✅ **FutureBuilder**: For handling asynchronous weather data loading
- ✅ **JSON parsing**: Custom Weather model with fromJson/toJson methods

## Setup Instructions

### 1. Get OpenWeatherMap API Key

1. Go to [OpenWeatherMap](https://openweathermap.org/api)
2. Sign up for a free account
3. Get your API key from the dashboard

### 2. Configure API Key

1. Open `lib/services/weather_service.dart`
2. Replace `YOUR_API_KEY_HERE` with your actual API key:

```dart
static const String _apiKey = 'your_actual_api_key_here';
```

### 3. Run the App

```bash
# Get dependencies
flutter pub get

# Run on your preferred platform
flutter run
```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   └── weather.dart         # Weather data model
├── services/
│   ├── location_service.dart # Geolocation handling
│   └── weather_service.dart  # Weather API integration
└── screens/
    └── weather_screen.dart   # Main weather UI
```

## Permissions

The app requires location permissions:

### Android
- `ACCESS_FINE_LOCATION`
- `ACCESS_COARSE_LOCATION`
- `INTERNET`

### iOS
- `NSLocationWhenInUseUsageDescription`
- `NSLocationAlwaysAndWhenInUseUsageDescription`

## API Integration

The app uses OpenWeatherMap API with the following endpoints:
- Current weather by coordinates: `https://api.openweathermap.org/data/2.5/weather?lat={lat}&lon={lon}&appid={API_KEY}&units=metric`
- Current weather by city: `https://api.openweathermap.org/data/2.5/weather?q={city}&appid={API_KEY}&units=metric`

## Features Implemented

1. **Geolocation**: Automatically detects user location
2. **Weather API**: Fetches real-time weather data
3. **FutureBuilder**: Handles loading states and error handling
4. **JSON Parsing**: Custom Weather model for data handling
5. **Beautiful UI**: Gradient background with weather icons
6. **Error Handling**: Graceful fallbacks and retry functionality
7. **Cross-platform**: Works on all Flutter-supported platforms

## Usage

1. Launch the app
2. Grant location permissions when prompted
3. The app will automatically fetch weather for your location
4. Use the refresh button to update weather data
5. If location is unavailable, it falls back to London weather

## Dependencies

- `geolocator: ^10.1.0` - Location services
- `http: ^1.1.0` - HTTP requests
- `flutter` - Flutter SDK
- `cupertino_icons: ^1.0.8` - iOS-style icons