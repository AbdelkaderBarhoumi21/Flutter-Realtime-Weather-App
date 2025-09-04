import 'package:app_weather/constants/text_styles.dart';
import 'package:app_weather/extentions/datetime.dart';
import 'package:app_weather/views/Hourly_forecast_view.dart';
import 'package:app_weather/views/gradient_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


import '../providers/current_weather_provider.dart';
import '../views/weather_info.dart';

class WeatherScreen extends ConsumerWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Accéder à la valeur du currentweather en utilisant le porvider
    final weatherDate = ref.watch(CureentWeatherProvider);
    return weatherDate.when(
      data: (weather) {
        return GradientContainer(
          children: [
            const SizedBox(
              width: double.infinity,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  weather.name,
                  style: TextStyles.h1,
                ),
                const SizedBox(height: 20),
                Text(
                  DateTime.now().datetime,
                  style: TextStyles.subtitleText,
                ),
                const SizedBox(height: 30),
                SizedBox(
                  height: 260,
                  child: Image.asset(
                      "assets/icons/${weather.weather[0].icon.replaceAll("n", 'd')}.png"),
                ),
                const SizedBox(height: 40),
                Text(
                  weather.weather[0].description,
                  style: TextStyles.h2,
                ),
              ],
            ),
            const SizedBox(height: 30),
            WeatherInfo(
              weather: weather,
            ),
            const SizedBox(height: 30),
            // views hourly forecast
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Today",
                  style: TextStyles.h2,
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text("View full forecast"),
                ),
              ],
            ),
            const SizedBox(height: 15),
            const HourlyForecastView(),
          ],
        );
      },
      error: (error, sackTrace) {
        return Center(
          child: Text(error.toString()),
        );
      },
      loading: () {
        return const Center(
          child: CircularProgressIndicator(),
        );
      },
    );
  }
}
