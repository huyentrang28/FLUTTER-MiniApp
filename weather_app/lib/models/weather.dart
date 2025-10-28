class Weather {
  final String location;
  final double temperature;
  final double feelsLike;
  final int humidity;
  final double windSpeed;
  final String description;
  final String icon;
  final DateTime dateTime;

  Weather({
    required this.location,
    required this.temperature,
    required this.feelsLike,
    required this.humidity,
    required this.windSpeed,
    required this.description,
    required this.icon,
    required this.dateTime,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    try {
      // WeatherAPI.com JSON structure
      final location = json['location']?['name']?.toString() ?? 'Unknown';
      final current = json['current'];
      
      return Weather(
        location: location,
        temperature: (current?['temp_c'] ?? 0.0).toDouble(),
        feelsLike: (current?['feelslike_c'] ?? 0.0).toDouble(),
        humidity: current?['humidity'] ?? 0,
        windSpeed: (current?['wind_kph'] ?? 0.0).toDouble(),
        description: current?['condition']?['text']?.toString() ?? 'Unknown',
        icon: current?['condition']?['icon']?.toString() ?? '//cdn.weatherapi.com/weather/64x64/day/113.png',
        dateTime: DateTime.now(),
      );
    } catch (e) {
      // Return default weather data if parsing fails
      return Weather(
        location: 'Unknown',
        temperature: 0.0,
        feelsLike: 0.0,
        humidity: 0,
        windSpeed: 0.0,
        description: 'Unknown',
        icon: '//cdn.weatherapi.com/weather/64x64/day/113.png',
        dateTime: DateTime.now(),
      );
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'location': location,
      'temperature': temperature,
      'feelsLike': feelsLike,
      'humidity': humidity,
      'windSpeed': windSpeed,
      'description': description,
      'icon': icon,
      'dateTime': dateTime.toIso8601String(),
    };
  }
}
