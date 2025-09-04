import 'package:app_weather/constants/api_colors.dart';
import 'package:app_weather/constants/text_styles.dart';
import 'package:app_weather/views/famous_cities_view.dart';
import 'package:app_weather/views/gradient_container.dart';
import 'package:app_weather/widgets/round_text_field.dart';
import 'package:flutter/material.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late final TextEditingController _controller;
  @override
  void initState() {
    _controller = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientContainer(
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Pick Location",
                style: TextStyles.h1,
              ),
              SizedBox(height: 30),
              Text(
                "Find the area or city that you want to know the detailed weather info at this time",
                style: TextStyles.subtitleText,
                textAlign: TextAlign.center,
              ),
            ],
          ),
          const SizedBox(height: 40),
          Row(
            children: [
              Expanded(
                child: RoundTextField(
                  controller: _controller,
                ),
              ),
              const SizedBox(width: 15),
              const Locationicon(),
            ],
          ),
          const SizedBox(height: 30),

          //famous city view
          const FamousCitiesview(),
        ],
      ),
    );
  }
}

class Locationicon extends StatelessWidget {
  const Locationicon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 55,
      width: 55,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppColors.accentBlue,
      ),
      child: const Icon(
        Icons.location_on_outlined,
        color: Colors.white,
      ),
    );
  }
}
