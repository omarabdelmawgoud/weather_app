import 'package:flutter/material.dart';
import 'package:weather_app/Models/weather_model.dart';

class CurrentWeather extends StatelessWidget {
  const CurrentWeather({super.key, required this.weatherModel});
  final WeatherModel weatherModel;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          weatherModel.cityName,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
        ),
        Text(
          'updated at ${weatherModel.date.hour}:${weatherModel.date.minute}',
          style: TextStyle(fontSize: 24),
        ),
        const SizedBox(height: 32),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.network("https:${weatherModel.image!}"),
            Text(
              "${weatherModel.temp.round()}",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
            ),
            Column(
              children: [
                Text(
                  'Maxtemp: ${weatherModel.maxTemp.round()}',
                  style: TextStyle(fontSize: 16),
                ),
                Text(
                  'Mintemp: ${weatherModel.minTemp.round()}',
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 32),
        Text(
          weatherModel.status,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
        ),
      ],
    );
  }
}