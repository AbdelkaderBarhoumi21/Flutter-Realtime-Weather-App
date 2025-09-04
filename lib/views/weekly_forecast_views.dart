import 'package:app_weather/constants/api_colors.dart';
import 'package:app_weather/constants/text_styles.dart';
import 'package:app_weather/extentions/datetime.dart';
import 'package:app_weather/providers/weekly_wethaer_provider.dart';
import 'package:app_weather/utils/get_weather.dart';
import 'package:app_weather/widgets/subscript_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class WeeklyForecastviews extends ConsumerWidget {
  const WeeklyForecastviews({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weatherForecastDate = ref.watch(WeeklyWeatherProvider);
    return weatherForecastDate.when(
      data: (weeklyWeather) {
        return ListView.builder(
          itemCount: weeklyWeather.daily.weatherCode.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final dayOfweek =
                DateTime.parse(weeklyWeather.daily.time[index]).dayofweek;
            final date = weeklyWeather.daily.time[index];
            final temp = weeklyWeather.daily.temperature2mMax[index];
            final icon = weeklyWeather.daily.weatherCode[index];
            return WeeklyWeatherTile(
              date: date,
              day: dayOfweek,
              temp: temp,
              icon: getWeatherIcon2(icon),
            );
          },
        );
      },
      error: (error, stacktrace) {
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

class WeeklyWeatherTile extends StatelessWidget {
  final String day;
  final String date;
  final int temp;
  final String icon;

  const WeeklyWeatherTile({
    super.key,
    required this.day,
    required this.date,
    required this.temp,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 16.0,
        vertical: 20.0,
      ),
      margin: EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: AppColors.accentBlue,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              Text(
                day,
                style: TextStyles.h3,
              ),
              const SizedBox(height: 5),
              Text(
                date,
                style: TextStyles.subtitleText,
              )
            ],
          ),
          SuperscriptText(
            text: temp.toString(),
            superScript: "°C",
            color: AppColors.white,
            superScriptcolor: AppColors.grey,
          ),
          Image.asset(
            icon,
            width: 60,
          ),
        ],
      ),
    );
  }
}
