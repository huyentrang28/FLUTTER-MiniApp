# Weather App Setup Guide

## Quick Start

### 1. Get Your API Key
1. Visit [OpenWeatherMap](https://openweathermap.org/api)
2. Sign up for a free account
3. Go to your API keys section
4. Copy your API key

### 2. Configure the App
1. Open `lib/services/weather_service.dart`
2. Find this line:
   ```dart
   static const String _apiKey = 'YOUR_API_KEY_HERE';
   ```
3. Replace `YOUR_API_KEY_HERE` with your actual API key:
   ```dart
   static const String _apiKey = 'your_actual_api_key_here';
   ```

### 3. Run the App
```bash
# Get dependencies
flutter pub get

# Run the app
flutter run
```

## Features

✅ **Real-time Weather**: Fetches current weather conditions  
✅ **Geolocation**: Automatically detects your location  
✅ **Beautiful UI**: Modern gradient design with weather icons  
✅ **Weather Details**: Temperature, humidity, wind speed  
✅ **Cross-platform**: Works on Android, iOS, and Web  
✅ **Error Handling**: Graceful fallbacks and retry functionality  

## Technical Implementation

- **geolocator**: For location services
- **http**: For API requests
- **FutureBuilder**: For async data handling
- **JSON parsing**: Custom Weather model
- **Permissions**: Location access for Android/iOS

## Troubleshooting

### Location Not Working
- Make sure location permissions are granted
- Check if location services are enabled on your device
- The app will fallback to London weather if location fails

### API Errors
- Verify your API key is correct
- Check your internet connection
- Ensure you haven't exceeded API rate limits

### Build Issues
- Run `flutter clean` and `flutter pub get`
- Make sure you have the latest Flutter SDK
- Check that all dependencies are properly installed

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

## Next Steps

1. **Customize UI**: Modify colors, fonts, and layout in `weather_screen.dart`
2. **Add Features**: Implement 5-day forecast, weather alerts, etc.
3. **Improve UX**: Add search functionality, favorite locations
4. **Deploy**: Build and publish to app stores

## Support

If you encounter any issues:
1. Check the console output for error messages
2. Verify your API key is working
3. Ensure location permissions are granted
4. Test with a different location or device
