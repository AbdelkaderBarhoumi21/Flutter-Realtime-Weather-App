import 'package:app_weather/constants/text_styles.dart';
import 'package:app_weather/extentions/double.dart';
import 'package:flutter/material.dart';

import '../models/weather.dart';

class WeatherInfo extends StatelessWidget {
  final Weather weather;

  const WeatherInfo({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          WeatherInfoTile(
            title: "Temp",
            value: '${weather.main.temp}',
          ),
          WeatherInfoTile(
            title: "Wind",
            value: '${weather.wind.speed.kmh} km/h',
          ),
          WeatherInfoTile(
            title: "humidity",
            value: '${weather.main.humidity}',
          ),
        ],
      ),
    );
  }
}

class WeatherInfoTile extends StatelessWidget {
  final String title;
  final String value;
  const WeatherInfoTile({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          title,
          style: TextStyles.subtitleText,
        ),
        Text(
          value,
          style: TextStyles.h3,
        ),
      ],
    );
  }
}
