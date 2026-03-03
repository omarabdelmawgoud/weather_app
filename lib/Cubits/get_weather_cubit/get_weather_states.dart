import 'package:weather_app/Models/weather_model.dart';

class WeatherState {}

class WeatherLoadedState extends WeatherState {
  final WeatherModel weatherModel;
  final List<WeatherModel> forecastModels;
  WeatherLoadedState({
    required this.forecastModels,
    required this.weatherModel,
  });
}

class WeatherFailureState extends WeatherState {
  final String errorMessage;

  WeatherFailureState({required this.errorMessage});
}
  

class WeatherInitialState extends WeatherState {}
