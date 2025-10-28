# Weather App - Troubleshooting Guide

## Common Issues and Solutions

### 1. "No weather data available" Error

**Possible Causes:**
- API key not configured
- No internet connection
- Location permission denied
- API service down

**Solutions:**

#### A. Configure API Key
1. Get a free API key from [OpenWeatherMap](https://openweathermap.org/api)
2. Open `lib/services/weather_service.dart`
3. Replace the demo API key with your own:
   ```dart
   static const String _apiKey = 'your_actual_api_key_here';
   ```

#### B. Check Internet Connection
- Make sure you have an active internet connection
- Try opening a web browser to verify connectivity

#### C. Location Permissions
- **Android**: Go to Settings > Apps > Weather App > Permissions > Location
- **iOS**: Go to Settings > Privacy & Security > Location Services > Weather App

#### D. Test with Different Location
The app will fallback to London weather if location fails.

### 2. App Crashes on Startup

**Solutions:**
1. Run `flutter clean`
2. Run `flutter pub get`
3. Restart the app

### 3. Location Not Working

**Check:**
1. Location services are enabled on your device
2. App has location permissions
3. You're not in a location with poor GPS signal

### 4. API Errors

**Common Error Codes:**
- **401**: Invalid API key
- **404**: City not found
- **429**: Too many requests (rate limit exceeded)

**Solutions:**
1. Verify your API key is correct
2. Check if you've exceeded the free tier limits
3. Wait a few minutes and try again

### 5. Build Issues

**Solutions:**
```bash
# Clean and rebuild
flutter clean
flutter pub get
flutter run
```

### 6. Testing the App

**Quick Test:**
1. Make sure you have internet connection
2. Grant location permissions when prompted
3. The app should show weather for your location
4. If location fails, it should show London weather

### 7. Debug Mode

To see detailed error messages:
1. Run the app in debug mode
2. Check the console output for error details
3. Look for HTTP status codes and error messages

### 8. Alternative API Keys

If the demo API key doesn't work:
1. Sign up for your own free account at OpenWeatherMap
2. Get your personal API key
3. Replace the demo key in the code

## Still Having Issues?

1. **Check Console Output**: Look for error messages in the terminal
2. **Test API Key**: Try the API key in a web browser
3. **Verify Permissions**: Make sure location permissions are granted
4. **Internet Connection**: Ensure you have a stable internet connection
5. **Restart App**: Close and reopen the application

## Getting Your Own API Key

1. Visit [OpenWeatherMap](https://openweathermap.org/api)
2. Click "Sign Up" for a free account
3. Go to "API Keys" section
4. Copy your API key
5. Replace `YOUR_API_KEY_HERE` in the code with your key

The free tier includes:
- 1,000 calls per day
- Current weather data
- 5-day forecast (if needed)
