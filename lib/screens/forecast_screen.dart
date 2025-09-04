import 'package:app_weather/constants/text_styles.dart';
import 'package:app_weather/extentions/datetime.dart';
import 'package:app_weather/views/Hourly_forecast_view.dart';
import 'package:app_weather/views/gradient_container.dart';
import 'package:app_weather/views/weekly_forecast_views.dart';
import 'package:flutter/material.dart';

class ForecastScreent extends StatelessWidget {
  const ForecastScreent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientContainer(
        children: [
          const Align(
            alignment: Alignment.center,
            child: Text(
              "FOrecast Report",
              style: TextStyles.h1,
            ),
          ),
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Today",
                style: TextStyles.h2,
              ),
              Text(
                DateTime.now().datetime,
                style: TextStyles.subtitleText,
              ),
            ],
          ),
          const SizedBox(height: 20),
          const HourlyForecastView(),
          const SizedBox(height: 20),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Next Forecast ',
                style: TextStyles.h1,
              ),
              Icon(
                Icons.calendar_month_outlined,
                color: Colors.white,
              )
            ],
          ),
          const SizedBox(height: 20),
          const WeeklyForecastviews(),
        ],
      ),
    );
  }
}
