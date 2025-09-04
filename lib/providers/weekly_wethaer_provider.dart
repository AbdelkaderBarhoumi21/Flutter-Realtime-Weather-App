import 'package:app_weather/sevices/api_helper.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final WeeklyWeatherProvider = FutureProvider.autoDispose((ref) {
  return ApiHelper.getWeeklyForecast();
});
