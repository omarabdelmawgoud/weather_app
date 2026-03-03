import 'package:flutter/material.dart';
import 'package:weather_app/Models/weather_model.dart';
import 'package:weather_app/widgets/forcast_column.dart';

class ForcastBuilder extends StatelessWidget {
  const ForcastBuilder({super.key, required this.forcastModels});
  final List<WeatherModel> forcastModels;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: forcastModels
            .map((eweatherModel) => ForecastColumn(weatherModel: eweatherModel))
            .toList(),
      ),
    );
  }
}
