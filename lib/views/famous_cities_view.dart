import 'package:app_weather/models/famous_cities.dart';
import 'package:app_weather/screens/weather_details_screen.dart';
import 'package:app_weather/widgets/famous_city_tile.dart';
import 'package:flutter/material.dart';

class FamousCitiesview extends StatelessWidget {
  const FamousCitiesview({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: famousCities.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 20,
        crossAxisSpacing: 20,
      ),
      itemBuilder: (context, index) {
        final city = famousCities[index];
        return InkWell(
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => WeatherDeatilScreen(CityName: city.name),
              ),
            );
          },
          child: FamousCityTile(
            index: index,
            city: city.name,
          ),
        );
      },
    );
  }
}
