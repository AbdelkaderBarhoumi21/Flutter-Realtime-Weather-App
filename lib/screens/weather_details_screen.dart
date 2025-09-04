import 'package:app_weather/constants/text_styles.dart';
import 'package:app_weather/extentions/datetime.dart';
import 'package:app_weather/extentions/strings.dart';
import 'package:app_weather/providers/get_weather_by_city_provider.dart';
import 'package:app_weather/views/gradient_container.dart';
import 'package:app_weather/views/weather_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class WeatherDeatilScreen extends ConsumerWidget {
  final String CityName;
  const WeatherDeatilScreen({super.key, required this.CityName});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weatherData = ref.watch(WeatherByCityNameProvider(CityName));
    return Scaffold(
      body: weatherData.when(
        data: (weather) {
          return GradientContainer(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(
                    height: 30,
                    width: double.infinity,
                  ),
                  // Country name text
                  Text(
                    weather.name,
                    style: TextStyles.h1,
                  ),

                  const SizedBox(height: 20),

                  // Today's date
                  Text(
                    DateTime.now().datetime,
                    style: TextStyles.subtitleText,
                  ),

                  const SizedBox(height: 50),

                  // Weather icon big
                  SizedBox(
                    height: 300,
                    child: Image.asset(
                      'assets/icons/${weather.weather[0].icon.replaceAll('n', 'd')}.png',
                      fit: BoxFit.contain,
                    ),
                  ),

                  const SizedBox(height: 50),

                  // Weather description
                  Text(
                    weather.weather[0].description.capitalize,
                    style: TextStyles.h2,
                  ),
                ],
              ),
              const SizedBox(height: 40),
              //weather info in a new
              WeatherInfo(weather: weather),
              const SizedBox(
                height: 15,
              ),
            ],
          );
        },
        error: (error, stacKTrace) {
          return const Center(
            child: Text(
              'An error has occurred',
            ),
          );
        },
        loading: () {
          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      ),
    );
  }
}
