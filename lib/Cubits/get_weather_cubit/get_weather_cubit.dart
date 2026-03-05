import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/Cubits/get_weather_cubit/get_weather_states.dart';
import 'package:weather_app/Models/weather_model.dart';
import 'package:weather_app/Services/weather_service.dart';

class GetWeatherCubit extends Cubit<WeatherState> {
  GetWeatherCubit() : super(WeatherInitialState());

  final Dio _dio = Dio();
  WeatherModel? weatherModel;
  List<WeatherModel>? forecastModels;

  Future<void> getWeather({required String country}) async {

    try {
      final service = WeatherService(_dio);

      // استدعاء الطقس الحالي و forecast في نفس الوقت
      final results = await Future.wait([
        service.getCurrnetWeather(country: country),
        service.getWeatherForcast(country: country),
      ]);

      weatherModel = results[0] as WeatherModel;
      forecastModels = results[1] as List<WeatherModel>;

      emit(WeatherLoadedState(
        weatherModel: weatherModel!,
        forecastModels: forecastModels!,
      ));
    } on DioException catch (e) {
      final String errorMessage =
          e.response?.data['error']['message'] ?? "Ops there was an error, try later";
      emit(WeatherFailureState(errorMessage: errorMessage));
    } catch (e) {
      emit(WeatherFailureState(errorMessage: "Ops there was an error, try later"));
    }
  }
}


class WeatherCubit extends Cubit<WeatherState>{
  WeatherCubit(): super(WeatherInitialState());

  

}