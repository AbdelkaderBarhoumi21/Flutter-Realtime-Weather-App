import 'package:app_weather/models/weather.dart';
import 'package:app_weather/sevices/api_helper.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final WeatherByCityNameProvider = FutureProvider.autoDispose
    .family<Weather, String>((ref, String cityName) async {
  return ApiHelper.getWeatherByCityName(cityName: cityName);
});
