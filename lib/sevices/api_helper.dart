import 'package:app_weather/constants/constants.dart';
import 'package:app_weather/models/hourly_weather.dart';
import 'package:app_weather/models/weather.dart';
import 'package:app_weather/sevices/geolocator.dart';
import 'package:app_weather/utils/logging.dart';
import 'package:dio/dio.dart';

import '../models/weekly_weather.dart';

class ApiHelper {
  static const baseUrl = 'https://api.openweathermap.org/data/3.0';
  static const weeklyWeatherUrl =
      'https://api.open-meteo.com/v1/forecast?current=&daily=weather_code,temperature_2m_max,temperature_2m_min&timezone=auto';
  static double lat = 0.0;
  static double lon = 0.0;
  static final dio = Dio();
  // get latitude and longitude
  static Future<void> fetchLocations() async {
    final location = await getLocations();
    lat = location.latitude;
    lon = location.longitude;
  }

  //current weather
  static Future<Weather> getCurrentWeather() async {
    await fetchLocations();
    final url = _constructWeatherUrl();
    final response = await _fetcDate(url);
    return Weather.fromJson(response);
  }

  //hourly weather
  static Future<HourlyWeather> getHourlyForecast() async {
    await fetchLocations();
    final url = _constructForecastUrl();
    final response = await _fetcDate(url);
    return HourlyWeather.fromJson(response);
  }

  //* Weekly weather
  static Future<WeeklyWeather> getWeeklyForecast() async {
    await fetchLocations();
    final url = _constructWeeklyForecastUrl();
    final response = await _fetcDate(url);
    return WeeklyWeather.fromJson(response);
  }

  //* Weather by City Name
  static Future<Weather> getWeatherByCityName({
    required String cityName,
  }) async {
    final url = _constructWeatherByCityUrl(cityName);
    final response = await _fetcDate(url);
    return Weather.fromJson(response);
  }

//! Build urls
  static String _constructWeatherUrl() =>
      '$baseUrl/weather?lat=$lat&lon=$lon&units=metric&appid=${Constants.apiKey}';

  static String _constructForecastUrl() =>
      '$baseUrl/forecast?lat=$lat&lon=$lon&units=metric&appid=${Constants.apiKey}';

  static String _constructWeatherByCityUrl(String cityName) =>
      '$baseUrl/weather?q=$cityName&units=metric&appid=${Constants.apiKey}';

  static String _constructWeeklyForecastUrl() =>
      '$weeklyWeatherUrl&latitude=$lat&longitude=$lon';
  //fetch data for a url
  static Future<Map<String, dynamic>> _fetcDate(String url) async {
    try {
      final response = await dio.get(url);
      if (response == 200) {
        return response.data;
      } else {
        printWarning('Failed to load data:${response.statusCode}');
        throw Exception("Failed to load data");
      }
    } catch (e) {
      printWarning('Error fetching data from $url:$e');
      throw Exception("Error fetching data");
    }
  }
}
