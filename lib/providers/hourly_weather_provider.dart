import 'package:app_weather/models/hourly_weather.dart';
import 'package:app_weather/sevices/api_helper.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final HourlyWeatherProvider = FutureProvider.autoDispose<HourlyWeather>((ref) {
  return ApiHelper.getHourlyForecast();
});
