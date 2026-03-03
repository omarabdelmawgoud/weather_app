import 'package:flutter/material.dart';
import 'package:weather_app/Models/weather_model.dart';
import 'package:weather_app/widgets/currnet_weather.dart';
import 'package:weather_app/widgets/forcast_builder.dart';
import 'package:weather_app/widgets/get_weather_color.dart';

class WeatherInfoBody extends StatelessWidget {
  const WeatherInfoBody({
    super.key,
    required this.weather,
    required this.forcastModels,
  });
  final WeatherModel weather;
  final List<WeatherModel> forcastModels;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: gradientFromMaterialColor(getWeatherColor(weather.status)),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),

        child: Column(
          children: [
            CurrentWeather(weatherModel: weather),
            SizedBox(height: 15,),
            ForcastBuilder(forcastModels: forcastModels),
          ],
        ),
      ),
    );
  }
}

LinearGradient gradientFromMaterialColor(MaterialColor color) {
  return LinearGradient(
    colors: [color, color.shade300, color.shade50],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
