import 'package:app_weather/constants/api_colors.dart';
import 'package:app_weather/constants/text_styles.dart';
import 'package:app_weather/extentions/int.dart';
import 'package:app_weather/providers/hourly_weather_provider.dart';
import 'package:app_weather/utils/get_weather.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class HourlyForecastView extends ConsumerWidget {
  const HourlyForecastView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hourlyWeatherData = ref.watch(HourlyWeatherProvider);

    return hourlyWeatherData.when(
      data: (hourlyweather) {
        return SizedBox(
          height: 100,
          child: ListView.builder(
            itemCount: hourlyweather.cnt,
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              final weather = hourlyweather.list[index];
              return HourlyForecasttile(
                id: weather.weather[0].id,
                hour: weather.dt.time,
                temp: weather.main.temp.round(),
                isActive: index==0,
          
              );
            },
          ),
        );
      },
      error: (error, statcTrace) {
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

class name extends StatelessWidget {
  const name({super.key});

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}

class HourlyForecasttile extends StatelessWidget {
  final int id;
  final String hour;
  final int temp;
  final bool isActive;

  const HourlyForecasttile({
    super.key,
    required,
    required this.id,
    required this.hour,
    required this.temp,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        right: 16,
        top: 12,
        bottom: 12,
      ),
      child: Material(
        color: isActive ? AppColors.lightBlue : AppColors.accentBlue,
        borderRadius: BorderRadius.circular(15.0),
        elevation: isActive ? 8 : 0,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 10,
          ),
          child: Row(
            children: [
              Image.asset(
                getWeatherIcon(weatherCode: id),
                width: 50,
              ),
              const SizedBox(width: 10),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    hour,
                    style: const TextStyle(
                      color: AppColors.white,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '$temp',
                    style: TextStyles.h3,
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
