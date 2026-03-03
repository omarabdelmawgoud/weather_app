import 'package:flutter/material.dart';
import '../Models/weather_model.dart';

class ForecastColumn extends StatelessWidget {
  final WeatherModel weatherModel;

  const ForecastColumn({super.key, required this.weatherModel});

  @override
  Widget build(BuildContext context) {
    return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // اليوم
          Text(
            "${weatherModel.date.day}/${weatherModel.date.month}",
            style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
      
          const SizedBox(height: 5),
      
          // حالة الطقس + أيقونة
          if (weatherModel.image != null)
            Image.network("https:${weatherModel.image!}", width: 40, height: 40),
          const SizedBox(height: 5),
          Text(weatherModel.status, style: const TextStyle(fontSize: 23)),
      
          const SizedBox(height: 5),
      
          // درجة الحرارة الصغرى والكبرى
          Text(
            "${weatherModel.minTemp.round()}° / ${weatherModel.maxTemp.round()}°",
            style: const TextStyle(fontSize: 23),
          ),
          Divider(
            thickness: 3,
            color: Colors.black,

          )
        ],
      );
  }
}
