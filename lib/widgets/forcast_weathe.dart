import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/Cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather_app/Cubits/get_weather_cubit/get_weather_states.dart';
import 'package:weather_app/Models/weather_model.dart';
import 'package:weather_app/widgets/forcast_builder.dart';

class ForcastWeather extends StatelessWidget {
  const ForcastWeather({super.key, required this.models});
  final List<WeatherModel> models;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetWeatherCubit, WeatherState>(
      builder: (context, state) {
        if (state is WeatherLoadedState) {
          return ForcastBuilder(forcastModels: state.forecastModels);
        } else if (state is WeatherFailureState) {
          return Text(state.errorMessage);
        } else {
          return Text("Ops there was an error, try later");
        }
      },
    );
  }
}
