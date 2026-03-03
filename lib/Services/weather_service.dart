import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:weather_app/Models/weather_model.dart';

class WeatherService {
  final Dio dio;
  final String baseUrl = 'https://api.weatherapi.com/v1';
  final String apiKey = 'cf5190f7187245459c9133431252010';
  WeatherService(this.dio);

  Future<WeatherModel> getCurrnetWeather({required String country}) async {
    try {
      Response response = await dio.get(
        "$baseUrl/forecast.json?key=$apiKey&q=$country&days=1",
      );
      WeatherModel weatherModel = WeatherModel.fromJson(response.data);
      log(weatherModel.cityName);

      return weatherModel;
    } on DioException catch (e) {
      final String errorMessage =
          e.response?.data['error']['message'] ??
          "Ops there was an error, try later";
      throw Exception(errorMessage);
    } catch (e) {
      log(e.toString());
      throw Exception("Ops there was an error, try later");
    }
  }

  Future<List <WeatherModel>> getWeatherForcast({required String country,}) async {
    try{Response response = await dio.get(
      "$baseUrl/forecast.json?key=$apiKey&q=$country&days=3",
    );
    List<WeatherModel> forcastWeatherModels =WeatherModel.getForecastFromJson(response.data);
    return forcastWeatherModels;
    } on DioException catch (e) {
    final String errorMessage =
        e.response?.data['error']['message'] ??
        "Ops there was an error, try later";
    throw Exception(errorMessage);
  } catch (e) {
    log(e.toString());
    throw Exception("Ops there was an error, try later");
  }
  }
}
