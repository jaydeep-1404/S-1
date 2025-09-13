import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../enums/common_enums.dart';
import 'local_storage_service.dart';
import 'location_service.dart';

class WeatherService {
  static final String _apiKey = dotenv.env['OPENWEATHER_API_KEY'] ?? '';
  static final String _baseUrl = dotenv.env['OPENWEATHER_BASE_URL'] ?? '';

  /// Fetch temperature (with caching every 3 hours)
  static Future<double?> getTemperature() async {
    try {
      final cached = WeatherStorage.loadWeather();
      if (cached != null) {
        final DateTime lastTime = cached["time"];
        final difference = DateTime.now().difference(lastTime);

        if (difference.inHours < 3) {
          print("🌡 Using cached temperature: ${cached["temperature"]} °C");
          return cached["temperature"];
        }
      }

      LocationModel location = await LocationService.getLocationData();

      final response = await Dio().get(
        _baseUrl,
        queryParameters: {
          'lat': location.latitude,
          'lon': location.longitude,
          'appid': _apiKey,
          'units': 'metric',
        },
      );

      if (response.statusCode == 200) {
        final data = response.data;
        final double temp = (data['main']['temp'] as num).toDouble();

        await WeatherStorage.saveWeather(temp);

        print("✅ New weather fetched: $temp °C");
        return temp;
      } else {
        print('❌ Failed to fetch weather: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('⚠️ Error fetching weather: $e');
      return null;
    }
  }
}


class WeatherStorage {
  static final _prefs = PrefUtils();

  static Future<void> saveWeather(double temperature) async {
    await _prefs.setDouble(PrefKeys.lastTemperature, temperature);
    await _prefs.setString(PrefKeys.lastUpdatedTime, DateTime.now().toIso8601String());
  }

  static Map<String, dynamic>? loadWeather() {
    final temp = _prefs.getDouble(PrefKeys.lastTemperature);
    final time = _prefs.getString(PrefKeys.lastUpdatedTime);

    if (temp == null || time == null) return null;

    return {
      "temperature": temp,
      "time": DateTime.tryParse(time),
    };
  }
}

class WeatherEmojiHelper {
  static String getWeatherEmoji(double temp) {
    if (temp >= 40) return "🔥";
    if (temp >= 30) return "☀️";
    if (temp >= 20) return "🌤";
    if (temp >= 10) return "🌥";
    if (temp >= 0) return "❄️";
    return "🥶";
  }
}
